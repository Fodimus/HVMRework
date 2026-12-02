using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class InterruptStrikeChecks
{
    // Expected values transcribed independently from skills/skill_slots and the
    // corresponding atk2/atk3 marks. Durations are from buff_def 3 and 35.
    sealed class Row
    {
        internal readonly int Id, Rank, InitialLevel, School, Radius, Mark, Buff, Base, Growth;
        internal readonly float Factor;
        internal readonly bool OnTarget, Half, GrowingProbe;
        internal Row(int id,int rank,int initial,int school,int radius,int mark,int buff,int baseline,int growth,
            float factor,bool onTarget,bool half,bool growingProbe)
        {
            Id=id;Rank=rank;InitialLevel=initial;School=school;Radius=radius;Mark=mark;Buff=buff;
            Base=baseline;Growth=growth;Factor=factor;OnTarget=onTarget;Half=half;GrowingProbe=growingProbe;
        }
        internal float Seconds=>Buff==3?.8f:.3f;
        internal int Owner=>Id/10;
    }

    static readonly Row[] Rows={
        new Row(5062,2,1,2,150,21,35,200,20,.45f,true,false,false),
        new Row(5382,2,1,1,150,16,3,20,15,1,false,true,true),
        new Row(5432,2,1,2,500,30,3,20,30,1,false,true,false),
        new Row(5762,2,1,1,200,18,35,10,10,1,true,true,true),
        new Row(5913,4,21,2,200,20,35,12,15,1,false,false,false),
        new Row(6063,4,21,1,150,15,35,6,30,0,false,false,false)
    };

    static void Check(bool ok,string message)
    {
        if(!ok)throw new InvalidOperationException("Interrupt strikes: "+message);
    }

    static ArenaMember Member(int id,int level,int rank=1)=>new ArenaMember{UnitId=id,Rank=rank,Stars=2,Level=level};
    static ArenaParty Party(params ArenaMember[] members)=>new ArenaParty{Members=members};

    static ArenaMember Owner(Row row,int level,int rank)
    {
        var member=Member(row.Owner,65,rank);
        member.Skills=new[]{new ArenaSkillLevel{SkillId=row.Id,Level=level}};
        return member;
    }

    static void PrepareActor(BattleFighter actor,Row row)
    {
        actor.PositionX=actor.PositionY=actor.GlobalTimer=0;
        actor.AttackTimer=90;
        foreach(var ability in actor.AutomaticAbilities)
            ability.CooldownRemaining=ability.SkillId==row.Id?0:90;
    }

    static void Freeze(BattleFighter target,float x,float y=0)
    {
        target.PositionX=x;target.PositionY=y;
        target.CastTime=target.GlobalTimer=target.AttackTimer=90;
    }

    static void Registration(FighterCatalog catalog,Row row)
    {
        bool Has(int version,int rank,int level)
        {
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(Owner(row,level,rank)),Party(Member(1,1)),5,rulesVersion:version);
            return fight.Heroes[0].AutomaticAbilities.Any(a=>a.SkillId==row.Id);
        }
        Check(Has(27,row.Rank,row.InitialLevel) && !Has(26,row.Rank,65) &&
            !Has(27,row.Rank-1,65) && !Has(27,row.Rank,row.InitialLevel-1),"version/rank/training "+row.Id);
    }

    static void Geometry(FighterCatalog catalog,Row row,bool right,int level)
    {
        int probe=row.GrowingProbe?level:1;
        int facing=right?-1:1;
        var party=Party(Owner(row,level,row.Rank));
        var opponents=Party(Member(1,probe),Member(2,probe+1),Member(3,1),Member(4,1));
        var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?opponents:party,right?party:opponents,631,
            healthMultiplier:100,rulesVersion:27);
        var actor=right?fight.Enemies[0]:fight.Heroes[0];
        var targets=right?fight.Heroes:fight.Enemies;
        PrepareActor(actor,row);
        for(int i=0;i<targets.Count;i++)Freeze(targets[i],(i==0?60:1200+i)*facing);
        var events=new List<(long tick,BattleEvent e)>();
        fight.EventRaised+=e=>{if(e.Actor==actor && e.SkillId==row.Id)events.Add((fight.ArenaBattle.CurrentTick,e));};
        fight.ArenaBattle.AdvanceArenaTo(1);
        Check(events.Count==1 && events[0].e.Kind==BattleEventKind.Attack && events[0].e.Target==targets[0],"target "+row.Id);
        var baseline=targets.Select(t=>t.Health).ToArray();
        var generation=targets.Select(t=>t.CastGeneration).ToArray();
        float origin=row.OnTarget?60:0;
        // The second fighter is exactly on the edge along Y and above the probe.
        Freeze(targets[1],origin*facing,row.Radius);
        Freeze(targets[2],(origin-20)*facing);
        Freeze(targets[3],origin*facing,row.Radius+1);
        fight.ArenaBattle.AdvanceArenaTo(row.Mark);
        Check(events.Count==1,"contact before authored mark "+row.Id);
        fight.ArenaBattle.AdvanceArenaTo(1+row.Mark);
        int expectedContacts=row.Half?2:3;
        var hits=events.Where(p=>p.e.Kind==BattleEventKind.Damage).ToArray();
        var stuns=events.Where(p=>p.e.Kind==BattleEventKind.Stun).ToArray();
        Check(hits.Length==expectedContacts && stuns.Length==expectedContacts-1,"shape/probe "+row.Id);
        float power=row.Base+row.Growth*(level-1)+row.Factor*actor.GetAttribute(row.School==1?"PHYSICAL_DAMAGE":"MAGIC_STRENGTH");
        for(int i=0;i<targets.Count;i++)
        {
            var t=targets[i];bool hit=i<2 || i==2&&!row.Half;bool stun=hit && t.Level<=probe;
            var actual=hits.Where(p=>p.e.Target==t).ToArray();
            Check(actual.Length==(hit?1:0),"wrong area target "+row.Id+"/"+i);
            float loss=0;
            if(hit)
            {
                float defense=row.School==1?t.Armor-actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"):
                    t.Resistance-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
                loss=(float)Math.Round(power*(actual[0].e.IsCritical?1.5f:1)*100/(100+Math.Max(0,defense)));
                Check(actual[0].tick==row.Mark+1 && actual[0].e.Amount==loss,"damage amount "+row.Id+"/"+i);
            }
            Check(baseline[i]-t.Health==loss && t.CastGeneration==generation[i]+(stun?1:0) &&
                (t.CastTime==0)==stun,"wound/cancellation "+row.Id+"/"+i);
            if(stun)
            {
                var effect=stuns.Single(p=>p.e.Target==t);
                Check(effect.tick==row.Mark+1 && effect.e.Amount==row.Seconds && t.StunRemaining==row.Seconds &&
                    events.FindIndex(p=>p.e.Kind==BattleEventKind.Damage&&p.e.Target==t)<
                    events.FindIndex(p=>p.e.Kind==BattleEventKind.Stun&&p.e.Target==t),"stun duration/order "+row.Id);
            }
        }
    }

    static void Immunity(FighterCatalog catalog,Row row)
    {
        var stage=new CampaignStage{Id=1,TimeoutSeconds=90,Waves=new[]{new CampaignWave{Id=1,
            TrialImmuneDamageType=row.School,Enemies=new[]{new CampaignEnemy{UnitId=1,Level=1,Stars=2,Slot=1,
                HealthMultiplier=1000,DamageMultiplier=1}}}}};
        var fight=new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{row.Owner},_=>65,null,_=>row.Rank,
            (_,skill)=>skill==row.Id?23:0);
        var actor=fight.Heroes[0];var target=fight.Enemies[0];
        PrepareActor(actor,row);Freeze(target,60);
        float hp=target.Health;int gen=target.CastGeneration;
        var events=new List<BattleEventKind>();
        fight.EventRaised+=e=>{if(e.Actor==actor&&e.SkillId==row.Id)events.Add(e.Kind);};
        for(int i=0;i<row.Mark+1;i++)fight.Tick(1f/30);
        Check(events.SequenceEqual(new[]{BattleEventKind.Attack,BattleEventKind.Absorb}) && target.Health==hp &&
            target.StunRemaining==0 && target.CastGeneration==gen && target.CastTime>0,"immunity "+row.Id);
    }

    static void Evaded(FighterCatalog catalog,Row row)
    {
        var other=Party(Member(1,1));
        other.Companion=new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41);
        for(uint i=1;i<=64;i++)
        {
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(Owner(row,23,row.Rank)),other,unchecked(i*2654435761u),
                healthMultiplier:100,rulesVersion:27);
            var actor=fight.Heroes[0];var target=fight.Enemies[0];PrepareActor(actor,row);Freeze(target,60);
            float hp=target.Health;int gen=target.CastGeneration;
            var events=new List<BattleEventKind>();
            fight.EventRaised+=e=>{if(e.Actor==actor&&e.SkillId==row.Id)events.Add(e.Kind);};
            fight.ArenaBattle.AdvanceArenaTo(row.Mark+1);
            if(!events.Contains(BattleEventKind.Miss))continue;
            Check(events.SequenceEqual(new[]{BattleEventKind.Attack,BattleEventKind.Miss}) && hp==target.Health &&
                target.CastTime>0 && target.CastGeneration==gen && target.StunRemaining==0,"evaded strike interrupted "+row.Id);
            return;
        }
        Check(false,"failed to exercise real miss for "+row.Id);
    }

    static void InterruptedArrow(FighterCatalog catalog,bool right,int arrowStart)
    {
        var row=Rows.Single(r=>r.Id==5382);
        var attacker=Party(Owner(row,23,row.Rank));var archer=Party(Member(2,23));
        var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?archer:attacker,right?attacker:archer,16,
            healthMultiplier:100,rulesVersion:27);
        var actor=right?fight.Enemies[0]:fight.Heroes[0];var arrow=right?fight.Heroes[0]:fight.Enemies[0];
        PrepareActor(actor,row);Freeze(arrow,(right?-1:1)*120);arrow.CastTime=0;
        var events=new List<(long tick,BattleEvent e)>();
        fight.EventRaised+=e=>events.Add((fight.ArenaBattle.CurrentTick,e));
        fight.ArenaBattle.AdvanceArenaTo(arrowStart-1);
        arrow.AttackTimer=arrow.GlobalTimer=0;
        fight.ArenaBattle.AdvanceArenaTo(arrowStart);
        Check(events.Any(p=>p.tick==arrowStart&&p.e.Actor==arrow&&p.e.Kind==BattleEventKind.Attack&&p.e.SkillId==21),
            "Arrow did not start her real attack");
        // Prevent a fresh basic after recovery; leave the original generation and scheduled release intact.
        arrow.AttackTimer=90;
        fight.ArenaBattle.AdvanceArenaTo(40);
        var stun=events.Single(p=>p.e.Kind==BattleEventKind.Stun && p.e.SkillId==5382 && p.e.Target==arrow);
        var launches=events.Where(p=>p.e.Actor==arrow && p.e.Kind==BattleEventKind.ProjectileLaunched).ToArray();
        var hits=events.Where(p=>p.e.Actor==arrow && p.e.Kind==BattleEventKind.Damage && p.e.SkillId==21).ToArray();
        bool released=arrowStart+12<=stun.tick;
        Check(stun.tick==17 && launches.Length==(released?1:0) && hits.Length==(released?1:0) &&
            (!released || launches[0].tick==arrowStart+12 && hits[0].e.Projectile==launches[0].e.Projectile &&
            hits[0].tick>stun.tick),"arena cast cancellation or projectile survival, start "+arrowStart);
    }

    internal static void Run(FighterCatalog catalog)
    {
        foreach(var row in Rows)
        {
            Registration(catalog,row);
            foreach(bool right in new[]{false,true})foreach(int level in new[]{23,24})Geometry(catalog,row,right,level);
            Immunity(catalog,row);
            if(row.School==1)Evaded(catalog,row);
        }
        foreach(bool right in new[]{false,true})foreach(int start in new[]{3,5,10})InterruptedArrow(catalog,right,start);
        Console.WriteLine("Прерывающие удары: 6 автоматических действий, 24 зеркальных проверки площади, 6 иммунитетов, 3 физических промаха и 6 проверок отмены атаки Стрелы.");
    }
}
