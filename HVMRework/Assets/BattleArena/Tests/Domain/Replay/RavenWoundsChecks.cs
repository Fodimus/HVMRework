using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class RavenWoundsChecks
{
    const uint SplitSeed=8197;
    static readonly int[] Targets={1,2,6,14};

    sealed class Contact
    {
        internal long Tick;
        internal float Damage, EnergyAfterHit, Burn;
        internal bool Critical;
    }

    sealed class Duel
    {
        internal readonly BattleSession Sim;
        internal readonly BattleFighter Raven;
        internal readonly IReadOnlyList<BattleFighter> Victims;
        internal readonly Dictionary<int,Contact> Hits=new Dictionary<int,Contact>();
        internal int Burns, FlockHits, BasicHits;

        internal Duel(FighterCatalog catalog,int level=61,int rank=12,int version=21,bool right=false,
            uint seed=SplitSeed,int heroLevel=100,bool killFirst=false,bool charmFirst=false,bool cast=true)
        {
            var offense=new ArenaParty { Members=new[]{new ArenaMember { UnitId=4,Rank=rank,Level=heroLevel,Stars=3,
                Skills=new[]{new ArenaSkillLevel{SkillId=40,Level=1},new ArenaSkillLevel{SkillId=45,Level=level}} }} };
            var defense=new ArenaParty { Members=Targets.Select(id=>new ArenaMember {UnitId=id,Level=100,Rank=1,Stars=3}).ToArray()};
            Sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?defense:offense,right?offense:defense,seed,60,20,version);
            Raven=(right?Sim.Enemies:Sim.Heroes)[0]; Victims=right?Sim.Heroes:Sim.Enemies;
            Raven.PositionX=right?80:-80; Raven.PositionY=0; Raven.UltimateTimer=0; Raven.Energy=Raven.MaxEnergy;
            for (int i=0;i<Victims.Count;i++)
            {
                var target=Victims[i];
                target.PositionX=right?-50:50; target.PositionY=i*12; target.StunRemaining=45;
                target.Energy=i==0?25:i==2?900:500;
            }
            if (killFirst) Victims[0].Health=1;
            if (charmFirst) Victims[0].CharmRemaining=10;
            Sim.EventRaised+=e=>{
                if (e.Actor!=Raven) return;
                if (e.SkillId==45)
                {
                    Require(e.Kind==BattleEventKind.Energy && e.Amount<0 && e.Target.IsAlive && e.Target.CombatEnemySide!=Raven.CombatEnemySide,
                        "Energy Wounds must only debit a living enemy.");
                    Require(Hits.TryGetValue(e.Target.UnitId,out var hit) && hit.Tick==Sim.ArenaBattle.CurrentTick && hit.Burn==0,
                        "Energy burn has no unique preceding hit.");
                    hit.Burn=-e.Amount;
                    Equal(hit.Burn,Math.Min(200,hit.EnergyAfterHit),"Actual burn amount");
                    Equal(e.Target.Energy,hit.EnergyAfterHit-hit.Burn,"Energy after burn");
                    Burns++;
                }
                if (e.Kind!=BattleEventKind.Damage || e.Amount<=0) return;
                if (e.SkillId!=40)
                {
                    if (e.SkillId==42) FlockHits++;
                    if (e.SkillId==41) BasicHits++;
                    return;
                }
                Require(Hits.TryAdd(e.Target.UnitId,new Contact{Tick=Sim.ArenaBattle.CurrentTick,Damage=e.Amount,
                    Critical=e.IsCritical,EnergyAfterHit=e.Target.Energy}),"Single impact per target");
            };
            if (cast) Require(Sim.ArenaBattle.QueueArenaUltimate(1,right?1:0,4),"Schedule normal Raven ultimate.");
        }

        internal void Advance(bool stepped=false)
        {
            if (stepped) for (int tick=1;tick<=32;tick++) Sim.ArenaBattle.AdvanceArenaTo(tick);
            else Sim.ArenaBattle.AdvanceArenaTo(32);
        }

        internal void ValidatePower(int trained)
        {
            float magic=Raven.GetAttribute("MAGIC_STRENGTH");
            float extra=trained==0?0:500+15*(trained-1)+magic;
            Equal(global::BattleArena.Combat.RavenPartComponent.RavenWoundsPower(Raven),extra,"Published support growth");
            foreach (var victim in Victims)
            {
                if (!Hits.TryGetValue(victim.UnitId,out var hit)) continue;
                float defense=Math.Max(0,victim.Resistance-Raven.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
                float amount=(float)Math.Round((119+.8f*magic+extra)*(hit.Critical?1.5f:1f)*100/(100+defense));
                Equal(hit.Damage,amount,"Same magical mitigation, critical and rounding");
            }
        }
    }

    static void Require(bool condition,string label)
    {
        if (!condition) throw new InvalidDataException("Raven Wounds: "+label);
    }
    static void Equal(float actual,float expected,string label)
    {
        if (float.IsNaN(actual) || Math.Abs(actual-expected)>.002f)
            throw new InvalidDataException($"Raven Wounds: {label}, observed {actual:R}, expected {expected:R}.");
    }

    // Shared with SkillCoverage: registration requires a real increase in HP lost and a
    // real independent energy debit in a regular player-triggered multi-target ultimate.
    internal static bool Measure(FighterCatalog catalog)
    {
        var on=new Duel(catalog); var off=new Duel(catalog,level:0);
        on.Advance(); off.Advance(); on.ValidatePower(61); off.ValidatePower(0);
        Require(on.Hits.Count==4 && off.Hits.Count==4 && on.Burns==2 && off.Burns==0,"Four incoming contacts and two burns.");
        Require(on.Hits[1].Burn>0 && on.Hits[1].Burn<200 && on.Hits[2].Burn==0 &&
            on.Hits[6].Burn==200 && on.Hits[14].Burn==0,"Seed 8197, separate capped/full burns and failed rolls.");
        return on.Hits.All(h=>off.Hits[h.Key].Tick==h.Value.Tick &&
            off.Hits[h.Key].Critical==h.Value.Critical && off.Hits[h.Key].Damage<h.Value.Damage);
    }

    internal static void Run(FighterCatalog catalog,string logPath)
    {
        Require(Measure(catalog),"Higher observed damage at the same impact.");
        var rows=new List<string> {"rules\tseed\tseat\tsupport_level\ttarget\ttick\tcritical\tdamage\tenergy_after_hit\tburn\tenergy_after_burn"};
        var types=new HashSet<bool>();
        foreach (bool right in new[]{false,true})
        foreach (uint seed in new[]{SplitSeed,1u,123456789u})
        foreach (var point in new[]{(version:20,level:61),(version:21,level:0),(version:21,level:61),(version:21,level:62)})
        {
            var duel=new Duel(catalog,point.level,version:point.version,right:right,seed:seed);
            duel.Advance(); duel.ValidatePower(point.version<21?0:point.level);
            Require(duel.Hits.Count==4,"Four opponents receive the ultimate.");
            if (point.version<21 || point.level==0) Require(duel.Burns==0,"No historical or untrained burn.");
            var replay=new Duel(catalog,point.level,version:point.version,right:right,seed:seed);
            replay.Advance(true);
            Require(replay.Sim.ArenaBattle.ArenaStateHash()==duel.Sim.ArenaBattle.ArenaStateHash(),"Tick-by-tick replay hash.");
            foreach (var id in Targets)
            {
                var h=duel.Hits[id];
                types.Add(h.Critical);
                rows.Add(string.Join("\t",point.version,seed,right?1:0,point.level,id,h.Tick,h.Critical?1:0,h.Damage,
                    h.EnergyAfterHit,h.Burn,h.EnergyAfterHit-h.Burn));
            }
        }
        Require(types.Count==2,"Both critical and ordinary contacts.");
        foreach (var gate in new (int Rank,int Hero,int Learned)[]{(11,100,61),(12,100,60),(12,60,60)})
        {
            var locked=new Duel(catalog,gate.Learned,gate.Rank,heroLevel:gate.Hero);
            locked.Advance(); locked.ValidatePower(0);
            Require(locked.Hits.Count==4 && locked.Burns==0,"Rank / trained level / hero level gate.");
        }
        foreach (bool charm in new[]{false,true})
        {
            var filtered=new Duel(catalog,killFirst:!charm,charmFirst:charm);
            filtered.Advance();
            Require(charm?!filtered.Hits.ContainsKey(1):filtered.Hits[1].Damage==1 && filtered.Hits[1].Burn==0,
                "Exclude friendly and lethal contacts.");
            Require(filtered.Hits[2].Burn==200 && filtered.Hits[6].Burn==0 && filtered.Hits[14].Burn==200,
                "A friendly or lethal target consumed a roll intended for the next eligible target.");
        }
        var flock=new Duel(catalog,cast:false);
        flock.Raven.Energy=0;
        flock.Sim.ArenaBattle.AdvanceArenaTo(630);
        Require(flock.FlockHits>0 && flock.BasicHits>0 && flock.Hits.Count==0 && flock.Burns==0,
            "The flock and normal attack cannot trigger #45.");
        CheckImmuneCampaign(catalog);
        if (!string.IsNullOrEmpty(logPath)) File.WriteAllLines(logPath,rows);
        Console.WriteLine("Raven #45: opposed targets, both seats, nonlethal energy, shared critical and mitigation, immune campaign, gates and v20 controls passed.");
    }

    static void CheckImmuneCampaign(FighterCatalog catalog)
    {
        var stage=new CampaignStage {Id=20001,TimeoutSeconds=60,Waves=new[]{new CampaignWave {
            TrialImmuneDamageType=2,Enemies=new[]{new CampaignEnemy{UnitId=101,Level=100,Stars=5,Slot=1,HealthMultiplier=20,DamageMultiplier=1}}
        }}};
        var sim=new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{4},_=>100,heroRankById:_=>12,
            heroSkillLevelById:(_,id)=>id==45?61:id==40?1:0,encounterSeed:SplitSeed);
        var raven=sim.Heroes[0]; var target=sim.Enemies[0];
        raven.PositionX=-60; raven.PositionY=0; target.PositionX=60; target.PositionY=0;
        raven.Energy=raven.MaxEnergy; raven.UltimateTimer=0; target.StunRemaining=50; target.Energy=500;
        int immune=0;
        sim.EventRaised+=e=>{
            if(e.SkillId==40 && e.Kind==BattleEventKind.Absorb) immune++;
            if(e.SkillId==45 || e.SkillId==40 && e.Kind==BattleEventKind.Damage)
                throw new InvalidDataException("Immune campaign target lost HP or energy.");
        };
        float hp=target.Health;
        Require(sim.TryUseUltimate(4),"Campaign cast into magic immunity.");
        sim.Tick(1f);
        Require(immune==1 && target.Health==hp && target.Energy==500,"Magic immunity did not preserve both resources.");
    }
}
