#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatStunningStrikesCheck
    {
        static void Need(bool ok,string message)
        {
            if(!ok) throw new InvalidOperationException("Stunning strikes: "+message);
        }
        static ArenaMember Hero(int id,int level,int rank=1) =>
            new ArenaMember {UnitId=id, Level=level, Rank=rank, Stars=1};
        static ArenaParty Party(params ArenaMember[] members) => new ArenaParty {Members=members};

        public static string Run() => Run(FighterCatalog.Load());

        public static string Run(FighterCatalog catalog)
        {
            var traces=new List<string>();
            foreach(int skill in new[]{502,563})
            {
                int rank=skill==502 ? 2 : 4;
                bool Available(int version,int heroLevel,int heroRank,int skillLevel)
                {
                    var hero=Hero(skill/10,heroLevel,heroRank);
                    hero.Skills=new[]{new ArenaSkillLevel{SkillId=skill,Level=skillLevel}};
                    return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(hero),Party(Hero(1,23)),156,
                        rulesVersion:version).Heroes[0].AutomaticAbilities.Any(s=>s.SkillId==skill);
                }
                Need(Available(24,41,rank,23) && !Available(23,41,rank,23) &&
                    !Available(24,41,rank-1,23) && !Available(24,41,rank,0),"registration "+skill);
                if(skill==563) Need(!Available(24,41,rank,20),"below trained level 21");
                foreach(bool mirrored in new[]{false,true})
                    foreach(bool highFront in new[]{false,true})
                        traces.Add(Observe(catalog,skill,mirrored,highFront));
            }
            CheckContactEdges(catalog);
            return string.Join(" | ",traces);
        }

        static void CheckContactEdges(FighterCatalog catalog)
        {
            foreach(string test in new[]{"shield","lethal","existing","interrupted"})
            {
                var owner=Hero(56,41,4);
                owner.Skills=new[]{new ArenaSkillLevel{SkillId=563,Level=23}};
                var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(owner),Party(Hero(1,1),Hero(2,1)),631,
                    healthMultiplier:100,rulesVersion:24);
                var actor=fight.Heroes[0]; var target=fight.Enemies[0];
                actor.PositionX=actor.PositionY=actor.GlobalTimer=0;
                actor.AttackTimer=90;
                foreach(var ability in actor.AutomaticAbilities) ability.CooldownRemaining=ability.SkillId==563?0:90;
                target.PositionX=65; target.PositionY=0;
                target.CastTime=90;
                fight.Enemies[1].PositionX=900; fight.Enemies[1].CastTime=90;
                if(test=="shield") {target.PhysicalShield=25000; target.ShieldRemaining=10;}
                if(test=="lethal") target.Health=1;
                if(test=="existing") target.StunRemaining=3;
                float hp=target.Health;
                var events=new List<BattleEventKind>();
                fight.EventRaised+=e=>{if(e.SkillId==563 && e.Target==target)events.Add(e.Kind);};
                fight.ArenaBattle.AdvanceArenaTo(1);
                if(test=="interrupted") {actor.CastGeneration++;actor.CastTime=0;}
                fight.ArenaBattle.AdvanceArenaTo(19);
                if(test=="shield") Need(target.Health==hp && events.Contains(BattleEventKind.Absorb) &&
                    target.StunRemaining==1 && target.Displacement!=null,"shield absorbs HP loss only");
                if(test=="lethal") Need(!target.IsAlive && events.Contains(BattleEventKind.Death) && !events.Contains(BattleEventKind.Stun) &&
                    target.Displacement==null,"no status on the dead");
                if(test=="existing") Need(target.StunRemaining>2 && target.StunRemaining<2.5f && target.Displacement!=null,
                    "an existing stun was added to or shortened");
                if(test=="interrupted") Need(!events.Contains(BattleEventKind.Damage) && target.Health==hp &&
                    target.Displacement==null && target.StunRemaining==0,"cancelled animation landed");
            }
        }

        static string Observe(FighterCatalog catalog,int id,bool mirrored,bool highFront)
        {
            int contact=id==502 ? 25 : 19;
            var owner=Hero(id/10,41,id==502 ? 2 : 4);
            owner.Skills=new[]{new ArenaSkillLevel{SkillId=id,Level=23}};
            var side=Party(owner);
            var recipients=Party(Hero(1,highFront?24:1),Hero(2,23),Hero(4,24),Hero(3,1));
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirrored?recipients:side,mirrored?side:recipients,631,
                healthMultiplier:100,rulesVersion:24);
            var actor=mirrored?fight.Enemies[0]:fight.Heroes[0];
            var targets=mirrored?fight.Heroes:fight.Enemies;
            int sign=mirrored?-1:1;
            float[] distances={65,159,199,202};
            var hp=targets.Select(t=>t.Health).ToArray();
            for(int i=0;i<targets.Count;i++)
            {
                var t=targets[i];
                t.PositionX=sign*distances[i]; t.PositionY=0;
                t.CastTime=t.GlobalTimer=t.AttackTimer=90;
            }
            actor.PositionX=actor.PositionY=actor.GlobalTimer=0;
            actor.AttackTimer=90;
            foreach(var a in actor.AutomaticAbilities) a.CooldownRemaining=a.SkillId==id?0:90;
            var hits=new Dictionary<BattleFighter,float>();
            var stuns=new HashSet<BattleFighter>();
            var pushes=new HashSet<BattleFighter>();
            int casts=0;
            fight.EventRaised+=e=>{
                if(e.Actor!=actor || e.SkillId!=id) return;
                if(e.Kind==BattleEventKind.Attack) {casts++;return;}
                if(e.Kind==BattleEventKind.Damage)
                {
                    float power=id==502 ? 30+6*22 : 12+12*22+actor.GetAttribute("PHYSICAL_DAMAGE");
                    var defense=id==502 ? e.Target.Resistance-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE")
                        : e.Target.Armor-actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION");
                    float expected=DomainMath.Round(power*(e.IsCritical?1.5f:1)*100/(100+Math.Max(0,defense)));
                    Need(fight.ArenaBattle.CurrentTick==contact && e.Amount==expected && !hits.ContainsKey(e.Target),"actual damage "+id);
                    hits.Add(e.Target,e.Amount);
                }
                if(e.Kind==BattleEventKind.Stun)
                    Need(hits.ContainsKey(e.Target) && e.Amount==1 && stuns.Add(e.Target),"stun ordering "+id);
                if(e.Kind==BattleEventKind.Knockback)
                    Need(hits.ContainsKey(e.Target) && e.Amount==52 && pushes.Add(e.Target),"knockback ordering "+id);
            };
            fight.ArenaBattle.AdvanceArenaTo(contact-1);
            Need(casts==1 && hits.Count==0,"wind-up "+id);
            fight.ArenaBattle.AdvanceArenaTo(contact);
            Need(hits.Count==(id==502?3:1) && !hits.ContainsKey(targets[3]) && pushes.Count==(id==563?1:0),"shape "+id);
            for(int i=0;i<targets.Count;i++)
            {
                var t=targets[i]; bool hit=hits.TryGetValue(t,out float amount);
                bool stun=hit && t.Level<=(id==502?23:1);
                Need(hp[i]-t.Health==amount && stuns.Contains(t)==stun && (t.StunRemaining==1)==stun &&
                    (t.CastTime==0)==stun,"health, level probe or interrupt "+id);
            }
            var front=targets[0];
            if(id==563)
            {
                float x=front.PositionX;
                fight.ArenaBattle.AdvanceArenaTo(contact+3);
                Need(Math.Abs(front.PositionX-x-26*sign)<.01f && front.KnockbackLift>.99f,"midpoint "+id);
                fight.ArenaBattle.AdvanceArenaTo(contact+6);
                Need(Math.Abs(front.PositionX-x-52*sign)<.01f && front.Displacement==null,"landing "+id);
            }
            fight.ArenaBattle.AdvanceArenaTo(contact+29);
            Need(stuns.All(t=>t.StunRemaining>0 && t.StunRemaining<.035f),"stun expired early "+id);
            fight.ArenaBattle.AdvanceArenaTo(contact+30);
            Need(stuns.All(t=>t.StunRemaining<.00001f) && hits.Count==(id==502?3:1),"one-second duration "+id);
            return $"{id}/{(mirrored?"R":"L")}/L{front.Level}: {hits.Count} hit, {stuns.Count} stun, {pushes.Count} push, {hits[front]} HP";
        }
    }
}
#endif
