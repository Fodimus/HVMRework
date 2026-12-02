using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class UltimateBypassChecks
{
    static readonly int[] Owners = {616,649,653,686,692,697,699,719,720};

    // Independent transcription of the two growth columns and stat coefficients.
    // Base-value coefficients apply only to that channel. n counts upgrades since level 1.
    static (float normal, float bypass) Expected(int owner,int n,float attack,float magic)
    {
        switch (owner)
        {
            case 616: return (0,10+300*n+attack);
            case 649: return (10+350*n,100+300*n);
            case 653: return (10+370*n,270*n);
            case 686: return (1+600*n,100+500*n+3*attack);
            case 692: return (10+490*n,10+450*n+1.3f*magic);
            case 697: return (100+600*n,100+500*n+5*magic);
            case 699: return (1000+500*n,1000+350*n+1.5f*magic);
            case 719: return (550*n+10*attack,100+450*n);
            case 720: return (700*n+12*attack,300+650*n);
            default: throw new ArgumentException("Unknown modifier owner.");
        }
    }

    static void Check(bool ok,string message)
    {
        if(!ok) throw new InvalidOperationException("Ultimate defense bypass: "+message);
    }

    static void Near(float actual,float expected,string message) =>
        Check(Math.Abs(actual-expected)<.03f,$"{message}; got {actual}, expected {expected}");

    static BattleSession Create(FighterCatalog catalog,int owner,bool mirror,int version,int trained=61,
        int rank=12,int level=80,uint seed=3647,bool dodge=false)
    {
        ArenaMember Member(int id) => new ArenaMember {UnitId=id,Level=level,Rank=rank,Stars=3};
        var actor=Member(owner);
        if(trained>=0) actor.Skills=new[]{new ArenaSkillLevel{SkillId=owner*10+5,Level=trained}};
        var party=new ArenaParty{Members=new[]{actor,Member(8)}};
        var others=new ArenaParty{Members=new[]{Member(1),Member(45),Member(4)}};
        if(dodge) others.Companion=new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41);
        var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirror?others:party,mirror?party:others,seed,90,100,version);
        var allies=mirror?battle.Enemies:battle.Heroes;
        var foes=mirror?battle.Heroes:battle.Enemies;
        int facing=mirror?-1:1;
        foreach(var fighter in allies.Concat(foes))
        {
            fighter.GlobalTimer=fighter.AttackTimer=fighter.StunRemaining=200;
            fighter.PositionY=0;
        }
        allies[0].StunRemaining=0;
        allies[0].Energy=1000;
        allies[0].PositionX=-30*facing;
        allies[1].PositionX=-70*facing;
        for(int i=0;i<foes.Count;i++) foes[i].PositionX=(20+i*8)*facing;
        return battle;
    }

    static int CheckCast(FighterCatalog catalog,int owner,bool mirror,int version,int trained,int rank=12,int level=80)
    {
        var battle=Create(catalog,owner,mirror,version,trained,rank,level);
        var actor=(mirror?battle.Enemies:battle.Heroes)[0];
        var foes=mirror?battle.Heroes:battle.Enemies;
        int number=owner*10, seen=0; bool locked=version<26 || rank<12 || level<61 || trained==0 || trained>0&&trained<61;
        Check(actor.TryGetAbility(number,out var parent),"missing parent "+number);
        foreach(var target in foes) if(owner==692 && target.Slot>1) target.Health=target.MaxHealth*.4f;
        battle.EventRaised+=e=>
        {
            if(e.Actor!=actor || e.Kind!=BattleEventKind.Damage || e.SkillId!=number || e.IsPeriodic || e.Amount<=0)return;
            Check(foes.Contains(e.Target),"friendly contact "+number);
            var d=e.UltimateModifier;
            Check((d==null)==locked,"routing at "+number+" version "+version+" learned "+trained);
            float hpBefore=e.Target.Health+e.Amount;
            bool active=owner!=692 || hpBefore<e.Target.MaxHealth*.5f;
            if(owner==699) active=e.Target.UnitId==45;
            int n=(trained<0?61:trained)-1;
            var (ordinary,bypass)=locked?(0f,0f):Expected(owner,n,actor.GetAttribute("PHYSICAL_DAMAGE"),actor.GetAttribute("MAGIC_STRENGTH"));
            if(!active) bypass=0;
            float parentPower=parent.Number("base_value")+parent.Number("plus_mul")*actor.GetAttribute(parent.Skill.Fields.Text("plus_attr"));
            bool physical=parent.Skill.Fields.Number("damage_type")==1;
            float defense=Math.Max(0,physical?e.Target.Armor-actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"):
                e.Target.Resistance-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
            float crit=e.IsCritical?1.5f:1f, wave=physical?actor.PhysicalDamageMultiplier:1f;
            float defended=(parentPower+ordinary)*crit*wave*100/(100+defense);
            float bypassed=bypass*crit*wave;
            if(d!=null)
            {
                Check(d.ModifierSkillId==number+5&&d.BypassEligible==active,"role or HP gate at "+number);
                Near(d.ParentPower,parentPower,"parent power");Near(d.OrdinaryBonus,ordinary,"ordinary bonus");
                Near(d.BypassBonus,bypass,"bypass bonus");Near(d.EffectiveDefense,defense,"defense");
                Near(d.OrdinaryAfterDefense,defended,"defended channel");Near(d.BypassAfterDefense,bypassed,"bypass channel");
            }
            float rounded=Math.Max(1,(float)Math.Round(defended+bypassed));
            Near(e.Amount,hpBefore-Math.Max(0,hpBefore-rounded),"actual HP loss at "+number);
            seen++;
        };
        // 6970 and 6990 have a published initial cooldown of one second.
        Check(battle.ArenaBattle.QueueArenaUltimate(33,mirror?1:0,owner),"manual input "+number);
        battle.ArenaBattle.AdvanceArenaTo(340);
        Check(seen>0,"no ordinary contacts "+number);
        return 1;
    }

    static void Guards(FighterCatalog catalog)
    {
        foreach(int owner in new[]{692,699,616,649,653})
        {
            var b=Create(catalog,owner,false,26);
            var h=b.Heroes[0];var t=b.Enemies[0];var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            BattleEvent Hit(BattleFighter victim)
            {
                for(int roll=0;roll<50;roll++)
                {
                    log.Clear();
                    float before=victim.Health;
                    b.ChecksPart.ApplyInjuryContactForCheck(h,victim,false);
                    if(!log.Any(e=>e.Kind==BattleEventKind.Miss))
                        return log.Single(e=>e.Actor==h && e.Target==victim && e.Kind==BattleEventKind.Damage && e.SkillId==owner*10);
                    Check(victim.Health==before && !log.Any(e=>e.UltimateModifier!=null),"miss affected shield test");
                }
                throw new InvalidOperationException("No landed guard control for "+owner);
            }
            var ally=Hit(b.Heroes[1]);
            Check(ally.UltimateModifier==null,"ally must have no modifier");
            if(owner==692)
            {
                foreach(float part in new[]{.5001f,.5f,.4999f})
                {
                    t.Health=t.MaxHealth*part;
                    var hit=Hit(t);
                    Check(hit.UltimateModifier.BypassEligible==(part<.5f)&&
                        (hit.UltimateModifier.BypassBonus>0)==(part<.5f)&&hit.UltimateModifier.OrdinaryBonus>0,"strict precontact 50% threshold");
                }
            }
            if(owner==699)
            {
                foreach(var f in b.Enemies)
                {
                    var hit=Hit(f);
                    Check(hit.UltimateModifier.BypassEligible==(f.UnitId==45)&&hit.UltimateModifier.OrdinaryBonus>0,
                        "healer role applied to another target");
                }
            }
            bool physical=owner==616||owner==649;
            float initial=t.Health=t.MaxHealth;
            t.PhysicalShield=1000000;
            var shield=Hit(t);
            if(physical)
            {
                var absorbed=log.Single(e=>e.Kind==BattleEventKind.Absorb && e.SkillId==owner*10);
                Check(shield.Amount==0 && t.Health==initial && ReferenceEquals(shield.UltimateModifier,absorbed.UltimateModifier) &&
                    absorbed.Amount==Math.Round(absorbed.UltimateModifier.OrdinaryAfterDefense+absorbed.UltimateModifier.BypassAfterDefense),
                    "full physical shield or duplicate HP debit");
                t.PhysicalShield=17;
                var partial=Hit(t);
                Near(partial.Amount+17,(float)Math.Round(partial.UltimateModifier.OrdinaryAfterDefense+partial.UltimateModifier.BypassAfterDefense),
                    "partially absorbed physical contact");
            }
            else Check(shield.Amount>0 && t.PhysicalShield==1000000,"physical shield blocked a magic contact");
            t.PhysicalShield=0;t.Health=7;
            var lethal=Hit(t);
            Check(lethal.Amount==7&&!t.IsAlive&&log.Count(e=>e.Kind==BattleEventKind.Death&&e.Target==t)==1,"single lethal HP debit");
        }
        bool miss=false,critical=false,ordinary=false;
        for(uint seed=1;seed<=70 && !(miss&&critical&&ordinary);seed++)
        {
            var b=Create(catalog,649,false,26,seed:unchecked(seed*2654435761u),dodge:true);
            var h=b.Heroes[0];var t=b.Enemies[0];float hp=t.Health;
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;b.ChecksPart.ApplyInjuryContactForCheck(h,t,false);
            if(log.Any(e=>e.Kind==BattleEventKind.Miss))
            {
                miss=true;Check(t.Health==hp && !log.Any(e=>e.UltimateModifier!=null),"miss granted damage");
            }
            else
            {
                var hit=log.Single(e=>e.Actor==h && e.Target==t && e.Kind==BattleEventKind.Damage);
                float factor=hit.IsCritical?1.5f:1;
                Near(hit.UltimateModifier.BypassAfterDefense,hit.UltimateModifier.BypassBonus*factor,"shared critical event");
                critical|=hit.IsCritical;ordinary|=!hit.IsCritical;
            }
        }
        Check(miss&&critical&&ordinary,"missing physical miss, normal or critical outcome");
    }

    static void Immunity(FighterCatalog catalog)
    {
        var campaign=CampaignCatalog.Load();
        foreach(int owner in new[]{649,653})
        {
            int school=owner==649?1:2;
            var wave=new CampaignWave {Id=1,TrialImmuneDamageType=school,Enemies=new[]{
                new CampaignEnemy{UnitId=1,Slot=1,Stars=2,Level=70,HealthMultiplier=100,DamageMultiplier=1}}};
            var stage=new CampaignStage{Id=901,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{wave}};
            var b=new BattleSession(catalog,campaign,stage,new[]{owner},_=>70,_=>Array.Empty<int>(),_=>12,
                (_,sid)=>sid==owner*10+5?61:-1,_=>3);
            var h=b.Heroes[0];var t=b.Enemies[0];float hp=t.Health;
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            b.ChecksPart.ApplyInjuryContactForCheck(h,t,false);
            Check(t.Health==hp && log.Any(e=>e.Kind==BattleEventKind.Absorb)&&!log.Any(e=>e.Kind==BattleEventKind.Damage||e.UltimateModifier!=null),
                "bypassed parent-school immunity");
            wave.TrialImmuneDamageType=3-school;log.Clear();b.ChecksPart.ApplyInjuryContactForCheck(h,t,false);
            Check(t.Health<hp&&log.Single(e=>e.Kind==BattleEventKind.Damage).UltimateModifier.BypassBonus>0,"other school blocked contact");
        }
    }

    static void EnchantressVolley(FighterCatalog catalog,int version,int learned)
    {
        ArenaParty Party() => new ArenaParty { Members=new[]{697,1,45}.Select(id=>new ArenaMember{
            UnitId=id,Level=80,Rank=12,Stars=3,Skills=id==697?new[]{new ArenaSkillLevel{SkillId=6975,Level=learned}}:null}).ToArray() };
        var b=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(),Party(),3647,90,100,version);
        foreach(var f in b.Heroes.Concat(b.Enemies))
        {
            f.PositionY=0;
            f.PositionX=(f.IsEnemy?1:-1)*(20+8*f.Slot);
            f.StunRemaining=f.UnitId==697?0:200;
            f.GlobalTimer=f.AttackTimer=200;
            foreach(var a in f.AutomaticAbilities)a.CooldownRemaining=200;
        }
        var log=new List<(long tick,BattleEvent evt)>();
        b.EventRaised+=e=>{if(e.SkillId==6970)log.Add((b.ArenaBattle.CurrentTick,e));};
        int[] delays={33,43,53,63,73};
        foreach(int start in new[]{33,183})
        {
            b.Heroes[0].Energy=b.Enemies[0].Energy=1000;
            Check(b.ArenaBattle.QueueArenaUltimate(start,0,697)&&b.ArenaBattle.QueueArenaUltimate(start+10,1,697),"overlapping manual volleys");
            b.ArenaBattle.AdvanceArenaTo(start+91);
        }
        bool sawOrdinary=false,sawLegacyEvenOrdinary=false;
        foreach(var actor in new[]{b.Heroes[0],b.Enemies[0]})
        {
            var casts=log.Where(p=>p.evt.Kind==BattleEventKind.Ultimate&&p.evt.Actor==actor).ToList();
            Check(casts.Count==2,"two fresh activations per owner");
            foreach(var cast in casts)
            {
                var hits=log.Where(p=>p.evt.Kind==BattleEventKind.Damage&&p.evt.Actor==actor&&
                    p.tick>=cast.tick && p.tick<=cast.tick+73).ToArray();
                Check(hits.Length==5,"exactly five committed shot contacts per series");
                for(int i=0;i<hits.Length;i++)
                {
                    var e=hits[i].evt;
                    Check(hits[i].tick==cast.tick+delays[i],"6970 timing for marker "+(i+1));
                    Check(e.Amount>0 && e.Actor.IsEnemy!=e.Target.IsEnemy,"opposing living target");
                    Check((e.UltimateModifier!=null)==(version>=26 && learned>=61),"6970 critical pattern is independent of slot five");
                    Check(e.VolleyShotNumber==(version>=26?i+1:0),"shot ordinal must reset per generation and owner");
                    bool even=(i+1)%2==0;
                    if(version>=26&&even)Check(e.IsCritical,"every second shot must be critical on every activation");
                    sawOrdinary|=!even&&!e.IsCritical;
                    sawLegacyEvenOrdinary|=even&&!e.IsCritical;
                    if(version<26) Check(e.Target==cast.evt.Target && e.UltimateModifier==null,"legacy single committed target");
                    if(version==26 && learned==61 && actor==b.Heroes[0] && cast.tick==33)
                        Console.WriteLine($"VOLLEY_CAST tick={hits[i].tick} shot={i+1} target={e.Target.UnitId} critical={e.IsCritical} hp={e.Amount}");
                }
            }
        }
        Check(sawOrdinary && (version>=26 || sawLegacyEvenOrdinary),"both historical chance and ordinary odd contacts");
    }

    static void EnchantressTargets(FighterCatalog catalog)
    {
        foreach(bool mirror in new[]{false,true})
        {
            var b=Create(catalog,697,mirror,26);
            var h=(mirror?b.Enemies:b.Heroes)[0];var t=mirror?b.Heroes:b.Enemies;
            int sign=mirror?-1:1;
            h.PositionX=0;
            t[0].PositionX=20*sign;t[0].Health=1;
            t[1].PositionX=-90*sign;t[2].PositionX=802*sign;
            var log=new List<BattleEvent>();b.EventRaised+=log.Add;
            Check(b.ArenaBattle.QueueArenaUltimate(33,mirror?1:0,697),"focused volley");
            b.ArenaBattle.AdvanceArenaTo(76); // mark 1 kills the only in-range enemy. Mark 2 finds no enemy ahead.
            Check(!t[0].IsAlive && log.Count(e=>e.Kind==BattleEventKind.Damage && e.SkillId==6970)==1,
                "dead, rear-facing and out-of-range targets");
            t[1].PositionX=800*sign;
            b.ArenaBattle.AdvanceArenaTo(109);
            var hits=log.Where(e=>e.SkillId==6970&&e.Kind==BattleEventKind.Damage).ToArray();
            Check(hits.Select(e=>e.VolleyShotNumber).SequenceEqual(new[]{1,3,4,5})&&
                hits[0].Target==t[0] && hits.Skip(1).All(e=>e.Target==t[1]) && hits[2].IsCritical,
                "new target at range boundary and stable phase after an empty marker");

            // The committed first target moves behind the caster before release.
            b=Create(catalog,697,mirror,26);
            h=(mirror?b.Enemies:b.Heroes)[0];t=mirror?b.Heroes:b.Enemies;
            h.PositionX=0;t[0].PositionX=20*sign;t[1].PositionX=-40*sign;t[2].PositionX=802*sign;
            log.Clear();b.EventRaised+=log.Add;
            Check(b.ArenaBattle.QueueArenaUltimate(33,mirror?1:0,697),"target locked at real cast");
            b.ArenaBattle.AdvanceArenaTo(40);
            Check(log.Single(e=>e.Kind==BattleEventKind.Ultimate&&e.SkillId==6970).Target==t[0],"initial target");
            t[0].PositionX=-20*sign;t[1].PositionX=40*sign;
            b.ArenaBattle.AdvanceArenaTo(66);
            var first=log.Single(e=>e.Kind==BattleEventKind.Damage&&e.SkillId==6970);
            Check(first.VolleyShotNumber==1 && first.Target==t[1],"invalidated lock retargets before first actual contact");
        }
    }

    internal static int Run(FighterCatalog catalog)
    {
        int cases=0;
        foreach(int owner in Owners) foreach(bool mirror in new[]{false,true})
        {
            foreach(int v in new[]{24,25,26}) cases+=CheckCast(catalog,owner,mirror,v,61);
            cases+=CheckCast(catalog,owner,mirror,26,62);
            cases+=CheckCast(catalog,owner,mirror,26,0);
            cases+=CheckCast(catalog,owner,mirror,26,60);
            cases+=CheckCast(catalog,owner,mirror,26,61,11);
            cases+=CheckCast(catalog,owner,mirror,26,60,12,60);
            cases+=CheckCast(catalog,owner,mirror,26,-1);
        }
        Guards(catalog);
        Immunity(catalog);
        EnchantressVolley(catalog,25,61);
        EnchantressVolley(catalog,26,61);
        EnchantressVolley(catalog,26,0);
        EnchantressTargets(catalog);
        return cases;
    }
}
