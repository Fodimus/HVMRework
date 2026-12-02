#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CriticalContactCheck
    {
        const uint Salt = 0xc2b2ae35u;
        static readonly FieldInfo Stream = typeof(BattleSession).GetField("criticalState",BindingFlags.Instance|BindingFlags.NonPublic);
        static uint State(BattleSession battle) => (uint)Stream.GetValue(battle);
        static void Check(bool ok,string detail)
        {
            if (!ok) throw new InvalidOperationException("Critical contact: "+detail);
        }
        static ArenaMember Hero(int id,int rank=1) => new ArenaMember {UnitId=id,Rank=rank,Level=41,Stars=2};

        static BattleSession Encounter(int actor,int supporter,uint seed,int rules,float distance)
        {
            var allies = new ArenaParty {Members=new[]{Hero(actor,2),Hero(supporter,7)}};
            var foes = new ArenaParty {Members=new[]{Hero(1)}};
            var b = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),allies,foes,seed,healthMultiplier:18,rulesVersion:rules);
            foreach(var f in b.Heroes.Concat(b.Enemies))
            {
                f.PositionX=f.IsEnemy ? distance : -1000*(f.Slot-1);
                f.PositionY=0;
                f.CastTime=1000;
            }
            var caster=b.Heroes[0];
            caster.CastTime=caster.GlobalTimer=0;
            caster.AttackTimer=1000;
            foreach(var ability in caster.AutomaticAbilities) ability.CooldownRemaining=1000;
            return b;
        }

        static void Physical(int version,uint draw,bool expectedCritical,float shield,bool removeAura=false)
        {
            var b=Encounter(10,500,Salt^draw,version,210);
            var actor=b.Heroes[0]; var target=b.Enemies[0];
            Check(actor.TryGetAbility(102,out var skill),"102 unlocked");
            skill.CooldownRemaining=0;
            target.PhysicalShield=shield; target.ShieldRemaining=1000;
            var records=new List<BattleEvent>();
            b.EventRaised+=e=>{if(e.Actor==actor && e.SkillId==102) records.Add(e);};
            uint before=State(b);
            b.ArenaBattle.AdvanceArenaTo(25);
            var shot=records.Single(e=>e.Kind==BattleEventKind.ProjectileLaunched).Projectile;
            Check(State(b)==before && shot.IsFlying && shot.CriticalRating==actor.GetAttribute("PHYSICAL_CRIT"),"rating at launch");
            if(removeAura)
            {
                b.Heroes[1].Health=0;
                float current=global::BattleArena.Combat.CriticalPart.CriticalChance(actor.GetAttribute("PHYSICAL_CRIT"),100);
                Check(current<.3006f && global::BattleArena.Combat.CriticalPart.CriticalChance(shot.CriticalRating,100)>.301f,"isolating lost 5004");
            }
            b.ArenaBattle.AdvanceArenaTo(34);
            float expected=Mathf.Max(1,Mathf.Round(shot.Power*(expectedCritical?1.5f:1)*100 /
                (100+Mathf.Max(0,target.Armor-shot.Penetration))));
            var hit=records.Single(e=>e.Kind==BattleEventKind.Damage);
            float absorption=Mathf.Min(shield,expected);
            Check(!shot.IsFlying && hit.Projectile==shot && hit.IsCritical==(expectedCritical && expected>shield),"single damage flag");
            Check(records.Where(e=>e.Kind==BattleEventKind.Absorb).Sum(e=>e.Amount)==absorption &&
                target.PhysicalShield==shield-absorption && hit.Amount==expected-absorption &&
                target.MaxHealth-target.Health==hit.Amount,"rounding, shield and actual HP");
            Check((State(b)!=before)==(version>=14),"one uncertain roll only at contact");
        }

        static void Magic(int supporter,bool expectedCritical)
        {
            var b=Encounter(5,supporter,Salt^1u,14,70);
            var actor=b.Heroes[0]; var target=b.Enemies[0];
            Check(actor.TryGetAbility(50,out var skill) && skill.Number("crit")==50,"50 public coefficient");
            actor.Energy=actor.MaxEnergy; actor.UltimateTimer=0;
            var records=new List<BattleEvent>();
            b.EventRaised+=e=>{if(e.Actor==actor && e.SkillId==50 && e.Kind==BattleEventKind.Damage) records.Add(e);};
            uint before=State(b);
            Check(b.ArenaBattle.QueueArenaUltimate(1,0,5),"50 queued");
            for(int tick=1;tick<180 && records.Count==0;tick++) b.ArenaBattle.AdvanceArenaTo(tick);
            var hit=records.First();
            float power=skill.Number("base_value")+skill.Number("plus_mul")*actor.GetAttribute("PHYSICAL_DAMAGE");
            float defense=Mathf.Max(0,target.Resistance-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
            float expected=Mathf.Round(power*(expectedCritical?1.5f:1)*100/(100+defense));
            Check(hit.Target==target && hit.IsCritical==expectedCritical && hit.Amount==expected,"50 uses physical power but magical crit");
            Check((State(b)!=before)==expectedCritical,"zero magic rating consumes no roll");
        }

        public static string Run()
        {
            Check(global::BattleArena.Combat.CriticalPart.CriticalChance(-20,100)==0 && global::BattleArena.Combat.CriticalPart.CriticalChance(300,0)==0 &&
                global::BattleArena.Combat.CriticalPart.CriticalChance(300,50)==.25f && global::BattleArena.Combat.CriticalPart.CriticalChance(300,100)==.5f &&
                Mathf.Abs(global::BattleArena.Combat.CriticalPart.CriticalChance(300,110)-.55f)<.00001f &&
                global::BattleArena.Combat.CriticalPart.CriticalChance(0,100,5823)==1 && global::BattleArena.Combat.CriticalPart.CriticalChance(0,100,5502)==.75f,"chance curve");
            Physical(14,1,true,0);
            Physical(14,15872,false,0);
            Physical(14,5024,true,25,true);
            Physical(14,1,true,100000);
            Physical(13,1,false,0);
            Magic(500,false);
            Magic(554,true);
            return "CRITICAL_CONTACT_OK 102 physical roll at projectile contact, launch aura retained, ordinary/partial/full shield; 50 physical power, magical rating, x1.5; v13 preserved";
        }
    }
}
#endif
