#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatSingleLinkCheck
    {
        // Published initial power, growth per learned level and coefficient. Frame offsets
        // are independently transcribed from the matching atk2/atk3 contact markers at 30 Hz.
        static readonly (int unit,int skill,int rank,float power,float growth,float mul,int[] offsets)[] Cases={
            (5,52,2,40,4.4f,.4f,new[]{12,24,42,51}), (21,212,2,140,14.3f,.6f,new[]{23}),
            (33,333,4,11,11,1,new[]{31}), (537,5373,4,25,30,1,new[]{17}),
            (619,6193,4,10,35,1,new[]{18}), (691,6913,4,10,60,1,new[]{20,23,26}),
            (5033,50333,4,11,11,1,new[]{31}), (100001,1000012,2,120,12,.45f,new[]{8}),
            (100005,1000052,2,120,15,.6f,new[]{29})
        };
        static void Check(bool ok,string message)
        {
            if (!ok) throw new InvalidOperationException("Single-link spells: "+message);
        }

        public static void Run() => Run(FighterCatalog.Load());

        public static void Run(FighterCatalog catalog)
        {
            foreach(var c in Cases)
            {
                Check(catalog.TryGetFighter(c.unit,out var definition) && catalog.TryGetSkill(c.skill,out _),"source "+c.skill);
                catalog.TryGetSkill(c.skill,out var skill);
                for(int version=0;version<=21;version++)
                {
                    Check(!BattleAbility.SupportsAutomatic(skill,version),"legacy registration "+c.skill+" v"+version);
                    if(c.unit==5033) continue;
                    var old=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(c.unit,c.rank,c.skill,23),Party(1),133, rulesVersion:version);
                    Check(old.Heroes[0].AutomaticAbilities.All(a=>a.SkillId!=c.skill),"legacy loadout "+c.skill);
                }
                Check(BattleAbility.SupportsAutomatic(skill,22),"v22 registration "+c.skill);
                if(c.unit==5033)
                {
                    // Type 2 cannot enter the PvP roster. Evaluate its real rank-four
                    // assignment independently; there is no such spawn on a published campaign floor.
                    var actor=new BattleFighter(catalog,definition,1,23,1,true,false,0,1,1,null,new CampaignRankStats(),
                        _=>false,fighterRank:4,skillLevelById:(_,id)=>id==c.skill?23:-1,rulesVersion:22);
                    Check(actor.AutomaticAbilities.Any(a=>a.SkillId==50333 && Math.Abs(a.Number("base_value")-253)<.001f),
                        "Monster Oracle has the same rank-four stun spell at 23");
                    continue;
                }
                Check(!global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(c.unit,c.rank-1,c.skill,23),Party(1),133).Heroes[0]
                    .AutomaticAbilities.Any(a=>a.SkillId==c.skill),"low rank "+c.skill);
                if(c.rank==4)
                    Check(!global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(c.unit,c.rank,c.skill,20),Party(1),133).Heroes[0]
                        .AutomaticAbilities.Any(a=>a.SkillId==c.skill),"below learned minimum "+c.skill);
                foreach(bool mirrored in new[]{false,true})
                {
                    var own=Party(c.unit,c.rank,c.skill,23,1,2);
                    var other=Party(1,1,0,0,45,2);
                    uint seed=c.skill==6913 && mirrored ? 133u : 1u;
                    var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirrored?other:own,mirrored?own:other,seed,healthMultiplier:30,rulesVersion:22);
                    var allies=mirrored?fight.Enemies:fight.Heroes;
                    var enemies=mirrored?fight.Heroes:fight.Enemies;
                    var actor=allies[0];
                    int sign=mirrored?-1:1;
                    foreach(var unit in fight.Heroes.Concat(fight.Enemies)) unit.GlobalTimer=unit.CastTime=120;
                    for(int i=0;i<3;i++)
                    {
                        allies[i].PositionX=sign*(-10*i); allies[i].PositionY=0;
                        enemies[i].PositionX=sign*(i==2?350:65+40*i); enemies[i].PositionY=0;
                        allies[i].Health*=.7f;
                    }
                    // Lowest absolute HP differs from lowest fraction: the third ally
                    // has fewer HP, the second has a smaller percentage.
                    allies[1].Health=allies[1].MaxHealth*.4f;
                    allies[2].Health=allies[1].Health*.94f;
                    actor.CastTime=actor.GlobalTimer=0; actor.AttackTimer=120;
                    foreach(var a in actor.AutomaticAbilities) a.CooldownRemaining=a.SkillId==c.skill?0:120;
                    var events=new List<(long tick,BattleEvent e)>();
                    fight.EventRaised+=e=>{if(e.Actor==actor && e.SkillId==c.skill) events.Add((fight.ArenaBattle.CurrentTick,e));};
                    fight.ArenaBattle.AdvanceArenaTo(75);
                    var cast=events.Single(e=>e.e.Kind==BattleEventKind.Attack);
                    bool heal=c.skill==6913 || c.skill==1000052;
                    var contacts=events.Where(x=>x.e.Kind==(heal?BattleEventKind.Heal:BattleEventKind.Damage)).ToArray();
                    var ticks=c.skill==6193?new[]{18,18}:c.offsets;
                    Check(contacts.Select(x=>(int)(x.tick-cast.tick)).SequenceEqual(ticks),"contact marks "+c.skill);
                    foreach(var contact in contacts)
                    {
                        var target=contact.e.Target;
                        float raw=c.power+c.growth*22+c.mul*actor.GetAttribute(c.skill==52?"PHYSICAL_DAMAGE":"MAGIC_STRENGTH");
                        float expected=heal?DomainMath.Round(raw):DomainMath.Round(raw*(contact.e.IsCritical?1.5f:1)*100/
                            (100+Math.Max(0,target.GetAttribute("MAGIC_RESISTANCE")-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"))));
                        Check(Math.Abs(contact.e.Amount-expected)<.01f,"settled HP "+c.skill+" got "+contact.e.Amount+" expected "+expected);
                        if(c.skill==6913) Check(allies.Contains(target),"healing crossed teams");
                        else if(c.skill==1000052) Check(target==allies[2],"lowest absolute health");
                        else if(c.skill==5373) Check(target==enemies[1],"random enemy doctor");
                        else if(c.skill==6193) Check(target==enemies[0] || target==enemies[1],"splash radius");
                        else Check(target==enemies[0],"unexpected bounce "+c.skill);
                    }
                    if(c.skill==333) Check(events.Any(x=>x.e.Kind==BattleEventKind.Stun && x.e.Amount==3),"three-second stun");
                    if(c.skill==1000012) Check(events.Any(x=>x.e.Kind==BattleEventKind.Knockback && x.e.Amount==60),"60-unit displacement");
                    if(c.skill==6193) Check(contacts.Select(x=>x.e.Target).Distinct().Count()==2,"one contact per unit in radius");
                    if(c.skill==6913)
                    {
                        // Three independent reservoir samples of [691,1,2]. Seed 1
                        // visits three different allies; seed 133 legitimately selects
                        // the caster three times. Compare every chosen ally in order.
                        var expected=mirrored?new[]{691,691,691}:new[]{2,691,1};
                        var observed=contacts.Select(x=>x.e.Target.UnitId).ToArray();
                        Check(observed.SequenceEqual(expected),"Amelia seed "+seed+" recipients "+
                            string.Join(",",observed)+" expected "+string.Join(",",expected));
                    }
                }
            }
        }

        static ArenaParty Party(int actor,int rank=1,int skill=0,int level=0,params int[] allies)
        {
            var members=new List<ArenaMember> {new ArenaMember{UnitId=actor,Level=23,Rank=rank,Stars=1,
                Skills=skill==0?Array.Empty<ArenaSkillLevel>():new[]{new ArenaSkillLevel{SkillId=skill,Level=level}}}};
            members.AddRange(allies.Select(id=>new ArenaMember{UnitId=id,Level=23,Rank=1,Stars=1}));
            return new ArenaParty{Members=members.ToArray()};
        }
    }
}
#endif
