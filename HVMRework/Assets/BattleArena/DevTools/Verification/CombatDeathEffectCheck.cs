#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatDeathEffectCheck
    {
        static FighterCatalog catalog;
        static readonly int[] LastActs = {5015,5275,6244,6394,6114,6254,6974,6404,6424,6524};
        static ArenaMember Member(int id,int level=91,int rank=12) =>
            new ArenaMember {UnitId=id,Rank=rank,Level=level,Stars=3};
        static ArenaParty Team(params int[] units) => new ArenaParty {Members=units.Select(i=>Member(i)).ToArray()};
        static BattleSession Arena(ArenaParty a,ArenaParty b,int v=8) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,a,b,111,90,8,v);
        static void Check(bool result,string note)
        {
            if (!result) throw new InvalidOperationException("Death effects: "+note);
        }

        public static void Run()
        {
            catalog=FighterCatalog.Load();
            foreach (bool mirror in new[]{false,true})
            {
                foreach(int skill in LastActs) VerifyLastAct(skill,mirror);
                VerifyObservers(mirror);
            }
            VerifyCascade();
            VerifyTitan();
            VerifyArchive();
        }

        static void Strike(BattleSession battle,BattleFighter striker,BattleFighter target,bool lethal=true)
        {
            foreach (var unit in battle.Heroes.Concat(battle.Enemies))
            {
                unit.CastTime=100;
                unit.PositionX=unit.IsEnemy ? 150 : -150;
                unit.PositionY=0;
            }
            striker.PositionX=0;target.PositionX=striker.IsEnemy ? -5 : 5;
            striker.CastTime=striker.GlobalTimer=striker.AttackTimer=0;
            foreach (var a in striker.AutomaticAbilities) a.CooldownRemaining=100;
            float before=lethal ? target.Health=1 : target.Health;
            for(int i=0;i<150 && target.Health==before;i++)
            {
                if (battle.ArenaBattle.IsArena) battle.ArenaBattle.AdvanceArenaTo(battle.ArenaBattle.CurrentTick+1);
                else battle.Tick(1f/BattleSession.ArenaTicksPerSecond);
            }
            Check(lethal ? !target.IsAlive : target.IsAlive && target.Health<before,
                $"normal strike {striker.UnitId}->{target.UnitId}, HP={target.Health}");
        }

        static void VerifyLastAct(int id,bool mirror)
        {
            var own=Team(id/10,1,8);var others=Team(4,2,45);
            var battle=mirror?Arena(others,own):Arena(own,others);
            var allies=mirror?battle.Enemies:battle.Heroes;
            var foes=mirror?battle.Heroes:battle.Enemies;
            var owner=allies[0];var killer=foes[0];
            Check(owner.DeathEffect?.Ability.SkillId==id && !owner.AutomaticAbilities.Any(a=>a.SkillId==id),"route "+id);
            if(id==6424) Strike(battle,owner,foes[1],false);
            float stat=owner.GetAttribute(id==6394?"HEAL":id==6114||id==6254||id==6424?"PHYSICAL_DAMAGE":"MAGIC_STRENGTH");
            int n=owner.DeathEffect.Ability.Level-1;
            float power=id switch {
                5015=>5000+20*n,5275=>100+100*n+stat,6244=>10+150*n,6394=>10+300*n+.2f*stat,
                6114=>20+100*n+stat,6254=>10+150*n+stat,6974=>100+400*n+1.5f*stat,6404=>3+400*n,
                6424=>30+350*n+stat,6524=>10+500*n+stat,_=>throw new InvalidOperationException()};
            bool healing=id==5015||id==5275||id==6244||id==6394;
            foreach(var ally in allies.Skip(1)) ally.Health=1;
            if(id==6524) killer.Health=Mathf.Round(killer.MaxHealth*.29f)+
                Mathf.Round(power*100/(100+Math.Max(0,killer.Resistance-owner.GetAttribute("IGNORE_MAGIC_RESISTANCE"))));
            var log=new List<BattleEvent>();
            battle.EventRaised+=log.Add;
            Strike(battle,killer,owner);
            var events=log.Where(e=>e.SkillId==id && e.Kind==(healing?BattleEventKind.Heal:BattleEventKind.Damage)).ToList();
            var expected=healing?allies.Skip(1).ToArray():id==6404?new[]{killer}:id==6424?new[]{foes[1]}:foes.ToArray();
            Check(events.Select(e=>e.Target).Distinct().SequenceEqual(expected) && events.All(e=>e.Actor==owner),"targets "+id);
            foreach(var target in expected)
            {
                float value=power;
                if(id==6424) value*=100/(100+Math.Max(0,target.Armor-owner.GetAttribute("PHYSICAL_ARMOR_PENETRATION")));
                if(id==6524) value*=100/(100+Math.Max(0,target.Resistance-owner.GetAttribute("IGNORE_MAGIC_RESISTANCE")));
                value=Mathf.Round(value);
                if(healing) value=Mathf.Min(target.MaxHealth-1,value);
                Check(events.First(e=>e.Target==target).Amount==value,$"amount {id}: expected {value}, actual {events.First(e=>e.Target==target).Amount}");
            }
            Check(!owner.IsAlive && log.Count(e=>e.Kind==BattleEventKind.Death && e.Target==owner)==1,"single death "+id);
            if(id==6524) Check(!killer.IsAlive && events.Count(e=>e.Target==killer)==2,"30% finisher");
            if(!mirror) Debug.Log($"DEATH_EFFECT_NUMBER skill={id} level={n+1} amount={events[0].Amount} targets={expected.Length}");
        }

        static void VerifyObservers(bool mirror)
        {
            var own=Team(655,693,1,2,45);var others=Team(4,8,10,34,39);
            var b=mirror?Arena(others,own):Arena(own,others);
            var a=mirror?b.Enemies:b.Heroes;var f=mirror?b.Heroes:b.Enemies;
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            a[0].Health=1;a[0].Energy=75;
            Strike(b,f[0],a[4]);
            var heal=log.Single(e=>e.Kind==BattleEventKind.Heal && e.SkillId==6934 && e.Target==a[0]);
            var energy=log.Single(e=>e.Kind==BattleEventKind.Energy && e.SkillId==6934 && e.Target==a[0]);
            Check(heal.Amount==Mathf.Round(10+40*40+a[1].Magic) && energy.Amount==500 && a[0].Energy==575,"ally heal and energy");
            Strike(b,a[2],f[4]);
            Check(log.Count(e=>e.SkillId==6934 && e.Kind==BattleEventKind.Heal)==4,"ignore enemy hero death");
            Strike(b,a[2],f[3]);Strike(b,a[2],f[2]);Strike(b,a[2],f[1]);Strike(b,f[0],a[3]);
            var counters=log.Where(e=>e.Kind==BattleEventKind.Damage && e.SkillId==6554).ToArray();
            Check(counters.Length==5 && a[0].DeathEffect.Used==5 && counters.All(e=>e.Target.IsEnemy!=a[0].IsEnemy &&
                e.Amount==10010),"five random death strikes");
        }

        static void VerifyCascade()
        {
            var b=Arena(Team(611,1),Team(625,4));
            b.Enemies[0].Health=1;
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            Strike(b,b.Enemies[1],b.Heroes[0]);
            Check(log.Count(e=>e.Kind==BattleEventKind.Death)==2 &&
                log.Count(e=>e.Kind==BattleEventKind.Damage && e.Actor==b.Enemies[0] && e.SkillId==6254)==1,
                "secondary death must run exactly once");
        }

        static void VerifyTitan()
        {
            CampaignEnemy Enemy(int id,int slot) => new CampaignEnemy {UnitId=id,Slot=slot,Stars=1,Level=21,
                HealthMultiplier=1,DamageMultiplier=1, FixedStats=new EnemyStatOverride {
                    Health=100000,Attack=20,Magic=1000,Armor=10,Resistance=10,AbilityLevel=21}};
            var stage=new CampaignStage {Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{
                new CampaignWave{Enemies=new[]{Enemy(6033,1),Enemy(6028,2),Enemy(1,3)}}}};
            var b=new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{4},_=>90);
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            b.Enemies[0].Health=50000;
            Strike(b,b.Heroes[0],b.Enemies[2]);
            Check(!log.Any(e=>e.SkillId==60332),"titan observer must ignore hero death");
            Strike(b,b.Heroes[0],b.Enemies[1]);
            float expected=Mathf.Round(8250*(1+.022f)); // Own 60333 at level 21 adds 2.2% incoming healing.
            Check(log.Any(e=>e.Kind==BattleEventKind.Heal && e.SkillId==60332 && e.Target==b.Enemies[0] && e.Amount==expected),
                "titan death 200+20×400+1000×.05, then incoming healing");
        }

        static void VerifyArchive()
        {
            var left=Team(611,624,652,655,693);var right=Team(625,697,642,640,501);
            // Captured with the unmodified v7 simulation and these exact parties on Unity Mono.
            string[] originalAtStart={
                "050472405c16ddaff093e06bcc29344f6fc28256f3c8dbeb96a8457a3ce4d995",
                "8d231eaf0af0de01109569f6e1acefea26fdd5763fa53e02cd9c51a87465f6e0",
                "55d8a0e76f120c14d5fdfd234cceadfce59adc9e533269acb6c4010506577cdc"};
            string[] originalAt480={
                "20936cdb7489c1fe6a2378f4b5da861f8f14d3d0179812b2230a39f247c0464e",
                "0a83b5c66b0eef13fce3e4dfe270502f3efa576a5eb123ac67830fe129655c66",
                "f1ed6db82ecdb503d28cb85b53b45c1a59759a451ed5112ab9241219873310ca"};
            for(int v=0;v<=7;v++)
            {
                var b=Arena(left,right,v);
                int group=v<3?0:v<6?1:2;
                Check(b.Heroes.Concat(b.Enemies).All(f=>f.DeathEffect==null) &&
                    b.ArenaBattle.ArenaStateHash()==originalAtStart[group],"archive "+v);
                b.ArenaBattle.AdvanceArenaTo(480);
                if(Type.GetType("Mono.Runtime")!=null) Check(b.ArenaBattle.ArenaStateHash()==originalAt480[group],"archive after impacts "+v);
            }
            var hero=Member(611,41,6);
            Check(Arena(new ArenaParty{Members=new[]{hero}},right).Heroes[0].DeathEffect==null,"locked rank");
            hero.Rank=7;hero.Skills=new[]{new ArenaSkillLevel{SkillId=6114,Level=40}};
            Check(Arena(new ArenaParty{Members=new[]{hero}},right).Heroes[0].DeathEffect==null,"sub-minimum level");
        }
    }
}
#endif
