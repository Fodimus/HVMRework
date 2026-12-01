using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Combat
{
    // Only compiled into this isolated verification assembly. Use the ordinary
    // contact pipeline for guards which the public targeting API intentionally bypasses.
    public sealed partial class BattleSession
    {
        public void ApplyInjuryContactForCheck(BattleFighter actor, BattleFighter target, bool heal)
        {
            ApplyImpact(new Impact {actor=actor,target=target,skill=actor.ManualSkill},target,heal);
        }
    }
}

static class UltimateInjuryChecks
{
    static FighterCatalog catalog;
    static int cases;
    static readonly (int owner, int buff, int seconds, float baseSupply, float perLevel, float directBase, float directGrowth, string attr, float scale)[] Data=
    {
        (9,305,4,-800,-15,0,0,"MAGIC_STRENGTH",0),(543,394,2,-40,-10,0,0,"MAGIC_STRENGTH",0),
        (609,640,4,-20,-30,0,270,"MAGIC_STRENGTH",0),(611,642,4,-20,-40,0,240,"PHYSICAL_DAMAGE",0),
        (642,698,5,-30,-120,350,280,"PHYSICAL_DAMAGE",1),(660,726,5,-30,-260,10,360,"PHYSICAL_DAMAGE",0),
        (666,736,4,-50,-270,50,380,"MAGIC_STRENGTH",1),(673,751,5,-30,-200,100,200,"MAGIC_STRENGTH",1),
        (689,763,6,-30,-290,10,370,"PHYSICAL_DAMAGE",1.1f),(721,854,8,-100,-450,0,600,"MAGIC_STRENGTH",8)
    };
    static void Check(bool ok, string message) { if(!ok) throw new Exception(message); }
    static void Near(float actual,float expected,string message){ Check(Math.Abs(actual-expected)<.1,$"{message}, expected {expected}, measured {actual}"); }
    static BattleSession Arena(int owner,int trained,bool right,int version,int rank=12,int heroLevel=70,uint seed=247, bool dodge=false)
    {
        ArenaMember Member(int id)=>new ArenaMember {UnitId=id,Level=heroLevel,Stars=3,Rank=rank};
        var caster=Member(owner);
        if(trained>=0) caster.Skills=new[]{new ArenaSkillLevel {SkillId=owner*10+5,Level=trained}};
        var team=new ArenaParty{Members=new[]{caster,Member(45)}};
        var opposition=new ArenaParty{Members=new[]{Member(1),Member(2),Member(4)}};
        if(dodge)opposition.Companion=new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41);
        var f=BattleSession.CreateArena(catalog,right?opposition:team,right?team:opposition,seed,90,3000,rulesVersion:version);
        var friends=right?f.Enemies:f.Heroes;var foes=right?f.Heroes:f.Enemies;int sign=right?-1:1;
        foreach(var u in friends.Concat(foes)) {u.GlobalTimer=u.AttackTimer=200;u.StunRemaining=200;u.PositionY=0;}
        friends[0].PositionX=-35*sign;friends[0].Energy=1000;friends[0].StunRemaining=0;
        friends[1].PositionX=-10*sign;friends[1].Health-=50000;
        for(int i=0;i<foes.Count;i++) {foes[i].PositionX=(32+i*21)*sign;foes[i].PositionY=i*5;}
        return f;
    }

    static void RunContact(int i,bool right,int version,int level,int rank=12,int heroLevel=70)
    {
        var d=Data[i];int owner=d.owner, parent=owner*10, modifier=parent+5;
        var f=Arena(owner,level,right,version,rank,heroLevel);
        var src=(right?f.Enemies:f.Heroes)[0];var foes=right?f.Heroes:f.Enemies;
        src.TryGetAbility(parent,out var basic);
        bool active=version>=25&&rank>=12&&heroLevel>=61&&(level<0||(level>=61&&level<=heroLevel));
        int l=level<0?61:level;
        var hits=new Dictionary<BattleFighter,List<long>>();var ticks=new Dictionary<BattleFighter,List<long>>();
        float added=active?d.directBase+d.directGrowth*(l-1)+d.scale*src.GetAttribute(d.attr):0;
        float tickLoss=-(d.baseSupply+d.perLevel*(l-1));
        f.EventRaised+=e=>{
            if(e.Actor!=src || e.Target==null)return;
            if(e.Kind==BattleEventKind.Damage&&!e.IsPeriodic&&e.SkillId==parent && e.Amount>0){
                Check(foes.Contains(e.Target),"wrong contact side");if(!hits.TryGetValue(e.Target,out var h))hits[e.Target]=h=new List<long>();h.Add(f.CurrentTick);
                int type=(int)basic.Skill.Fields.Number("damage_type");
                float raw=basic.Number("base_value")+basic.Number("plus_mul")*src.GetAttribute(basic.Skill.Fields.Text("plus_attr"))+added;
                float defence=(type==2?e.Target.Resistance:e.Target.Armor)-src.GetAttribute(type==2?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION");
                float expected=Mathf.Max(1,Mathf.Round(raw*(e.IsCritical?1.5f:1)*100/(100+Math.Max(0,defence))));
                float pre=e.Target.Health+e.Amount; Near(e.Amount,pre-Math.Max(0,pre-expected),$"primary {owner}, v{version}, level {l}");
            }
            if(e.Kind==BattleEventKind.PeriodicDamage &&e.SkillId==modifier){
                Check(active && foes.Contains(e.Target)&&hits.ContainsKey(e.Target)&&e.IsPeriodic,"unexpected periodic "+owner);
                if(!ticks.TryGetValue(e.Target,out var t))ticks[e.Target]=t=new List<long>();t.Add(f.CurrentTick);
                float pre=e.Target.Health+e.Amount; Near(e.Amount,pre-Math.Max(0,pre-tickLoss),$"periodic {modifier} level {l}");
            }
        };
        Check(f.QueueArenaUltimate(1,right?1:0,owner),"queue "+owner); f.AdvanceArenaTo(450);
        Check(hits.Count>0,"no parent contacts "+owner);
        if(active) foreach(var pair in hits){
            var applications=pair.Value; var expected=new List<long>();
            long next=-1,end=-1;
            foreach(long hit in applications){
                if(hit>end){if(next>=0)for(;next<=end;next+=30)expected.Add(next);next=hit+30;}
                else while(next<hit){expected.Add(next);next+=30;}
                end=hit+d.seconds*30;
            }
            for(;next<=end;next+=30)expected.Add(next);
            Check(ticks.TryGetValue(pair.Key,out var t)&&t.SequenceEqual(expected),$"cadence/refresh {owner}/{pair.Key.UnitId} want [{string.Join(",",expected)}] got [{(t==null?"":string.Join(",",t))}]");
        } else Check(ticks.Count==0,"old version or locked slot ticked");
        cases++;
    }
    static void Guards()
    {
        // Identical heal branches resolve on an injured ally independent of the learned slot.
        float? originalHealing=null; foreach(int learned in new[]{0,61}){
            var f=Arena(673,learned,false,25);var actor=f.Heroes[0];var ally=f.Heroes[1];float pre=ally.Health;int dots=0,heals=0;
            f.EventRaised+=e=>{if(e.SkillId==6735)dots++;if(e.Kind==BattleEventKind.Heal&&e.SkillId==6730)heals++;};
            f.ApplyInjuryContactForCheck(actor,ally,true); float healed=ally.Health-pre; f.AdvanceArenaTo(60);Check(dots==0&&heals==1&&ally.Health>pre,"friendly heal/cleanse guard");
            actor.TryGetAbility(6730,out var ability);
            if (originalHealing.HasValue) Near(healed,originalHealing.Value,"ally unaffected"); else originalHealing=healed;
        }
        cases++;
        foreach(var mode in new[]{"full_shield","partial_shield","fatal","wrong_skill"}){
            var f=Arena(611,61,false,25);var hero=f.Heroes[0];var foe=f.Enemies[0];int dots=0,absorbs=0;
            if(mode=="full_shield")foe.PhysicalShield=500000;
            if(mode=="partial_shield")foe.PhysicalShield=1;
            if(mode=="fatal")foe.Health=1;
            f.EventRaised+=e=>{if(e.Kind==BattleEventKind.PeriodicDamage&&e.SkillId==6115)dots++;if(e.Kind==BattleEventKind.Absorb)absorbs++;};
            f.ApplyInjuryContactForCheck(mode=="wrong_skill"?f.Heroes[1]:hero,foe,false);f.AdvanceArenaTo(140);
            Check((dots>0)==(mode=="partial_shield"),mode+" target survived or full absorption");
            if(mode.EndsWith("shield"))Check(absorbs>0,mode+" absorbed HP");cases++;
        }
        bool miss=false;
        for(uint seed=1;seed<80&&!miss;seed++){
            var f=Arena(611,61,false,25,seed:unchecked(seed*2654435761u),dodge:true);var h=f.Heroes[0];var t=f.Enemies[0];int ticks=0;
            f.EventRaised+=e=>{if(e.SkillId==6110&&e.Kind==BattleEventKind.Miss)miss=true;if(e.SkillId==6115&&e.Kind==BattleEventKind.PeriodicDamage)ticks++;};
            f.ApplyInjuryContactForCheck(h,t,false);f.AdvanceArenaTo(31);if(miss)Check(ticks==0,"miss triggered injury");
        } Check(miss,"missing physical miss control");cases++;
    }
    public static int Run(FighterCatalog source)
    {
        catalog=source; cases=0;
        for(int i=0;i<Data.Length;i++)foreach(bool right in new[]{false,true})
        {
            foreach(int v in new[]{23,24,25})RunContact(i,right,v,61);
            RunContact(i,right,25,62); RunContact(i,right,25,0); RunContact(i,right,25,60);
            RunContact(i,right,25,61,11); RunContact(i,right,25,60,12,60);RunContact(i,right,25,-1);
        }
        Guards(); Trials(); return cases;
    }
    static void Trials()
    {
        var cc=CampaignCatalog.Load();
        foreach(int owner in new[]{609,611})foreach(bool blockEarly in new[]{false,true}){
            int type=owner==609?2:1;
            var wave=new CampaignWave {Id=1,TrialImmuneDamageType=blockEarly?type:3-type,Enemies=new[]{
                new CampaignEnemy{ UnitId=1,Stars=3,Level=70,Slot=1,HealthMultiplier=1000,DamageMultiplier=1},
                new CampaignEnemy{ UnitId=2,Stars=3,Level=70,Slot=2,HealthMultiplier=1000,DamageMultiplier=1}}};
            var stage=new CampaignStage{Id=901,TimeoutSeconds=60,Waves=new[]{wave}};
            var f=new BattleSession(catalog,cc,stage,new[]{owner},_=>70,_=>Array.Empty<int>(),_=>12,(_,s)=>s==owner*10+5?61:-1,_=>3);
            var h=f.Heroes[0];var t=f.Enemies[0];int direct=0,dots=0,blocked=0;float hp=t.Health;
            foreach(var u in f.Heroes.Concat(f.Enemies)){u.GlobalTimer=u.AttackTimer=200;u.StunRemaining=200;}
            f.EventRaised+=e=>{if(e.Actor!=h||e.Target!=t)return;if(e.Kind==BattleEventKind.Damage&&!e.IsPeriodic&&e.Amount>0)direct++;if(e.Kind==BattleEventKind.PeriodicDamage)dots++;if(e.Kind==BattleEventKind.Absorb)blocked++;};
            f.ApplyInjuryContactForCheck(h,t,false);
            if(!blockEarly)wave.TrialImmuneDamageType=type;
            for(int s=0;s<34;s++)f.Tick(1f/30);
            Check(blocked>0 && ((blockEarly&&direct==0&&hp==t.Health)||(!blockEarly&&direct==1&&hp>t.Health))&&dots==0,"trial immunity type "+type+" early "+blockEarly);
            if(!blockEarly){wave.TrialImmuneDamageType=0;for(int s=0;s<30;s++)f.Tick(1f/30);Check(dots==1,"periodic after protection expires");}
            cases++;
        }
    }
}
