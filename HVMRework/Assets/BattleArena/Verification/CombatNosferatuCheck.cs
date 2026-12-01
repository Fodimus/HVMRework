#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static partial class CombatLifeStealCheck
    {
        enum BatCase { Standard, SourceSnapshot, ArmorShield, Miss, HealDebuff, AlmostFull, Kill, Outside, Interrupt, CasterKilled, Legacy }

        static string BatBattle(bool otherSide, BatCase which)
        {
            var source = Party(Hero(700,2),Hero(which==BatCase.SourceSnapshot?593:620,7));
            var victims = Party(Hero(1),Hero(which==BatCase.Miss?591:which==BatCase.HealDebuff?696:2,7));
            var fight = Duel(otherSide?victims:source, otherSide?source:victims,
                which==BatCase.Legacy?14:15, which==BatCase.Miss?0x85ebca6au:0x217u);
            var caster = (otherSide?fight.Enemies:fight.Heroes)[0];
            var foes = otherSide?fight.Heroes:fight.Enemies;
            var first = foes[0];
            SetCast(fight,caster,first,7002);
            var ally = (otherSide?fight.Enemies:fight.Heroes)[1];
            Check(caster.TryGetAbility(7002,out var ability),"bat ability");
            float releaseAttack=caster.GetAttribute("PHYSICAL_DAMAGE");
            float releasePower=ability.Number("base_value")+ability.Number("plus_mul")*releaseAttack;
            caster.Health = which==BatCase.AlmostFull ? caster.MaxHealth-3 : 100;
            float starting = caster.Health;
            if (which==BatCase.ArmorShield) {first.PhysicalShield=100000;first.ShieldRemaining=10;}
            if (which==BatCase.Kill || which==BatCase.Standard) foes[1].PositionX=65;
            long cast=-1;
            int contacts=0, hits=0, heals=0, misses=0, blocks=0;
            float lost=0, returned=0, actualBefore=0, expectedHeal=0;
            BattleFighter killed=null;
            var selected=new List<int>();
            fight.EventRaised+=e=>{
                if(e.Actor!=caster || e.SkillId!=7002) return;
                if (e.Kind==BattleEventKind.Attack) cast=fight.CurrentTick;
                if (e.Kind==BattleEventKind.BatContact)
                {
                    Check(cast>=0 && fight.CurrentTick-cast==21, "7002 release marker");
                    Check(e.Target.IsAlive && e.Target!=killed && e.Target.CombatEnemySide!=caster.CombatEnemySide,
                        "7002 selected dead or friendly");
                    Near(e.Amount,++contacts,"bat index");
                    if(which==BatCase.SourceSnapshot && contacts==1)
                    {
                        ally.Health=0;
                        Check(caster.GetAttribute("PHYSICAL_DAMAGE")<releaseAttack,"aura dropped at release");
                    }
                    if (which==BatCase.Kill && contacts==1) {killed=e.Target;e.Target.Health=1;}
                    actualBefore=e.Target.Health; expectedHeal=0;
                    selected.Add(e.Target.Slot);
                }
                if(e.Kind==BattleEventKind.Absorb)blocks++;
                if(e.Kind==BattleEventKind.Miss)misses++;
                if(e.Kind==BattleEventKind.Damage)
                {
                    hits++;lost+=e.Amount;
                    if(which==BatCase.Legacy)return;
                    Near(actualBefore-e.Target.Health,e.Amount,"bat depleted target HP");
                    if(which==BatCase.SourceSnapshot)
                    {
                        float armor=Math.Max(0,e.Target.Armor-caster.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
                        Near(e.Amount,Mathf.Round(releasePower*(e.IsCritical?1.5f:1)*100/(100+armor)),"released attack snapshot");
                    }
                    expectedHeal=e.Amount;
                    if(which==BatCase.HealDebuff) expectedHeal=Mathf.Round(expectedHeal*.1f);
                    expectedHeal=Math.Min(expectedHeal,caster.MaxHealth-caster.Health);
                }
                if(e.Kind==BattleEventKind.Heal)
                {
                    Check(e.IsLifeSteal && e.Target==caster && expectedHeal>0,"bat double/unmarked heal");
                    Near(e.Amount,expectedHeal,"bat returns actual damage");
                    heals++;returned+=e.Amount;expectedHeal=0;
                }
            };
            Step(fight,8);
            if(which==BatCase.Interrupt) caster.CastGeneration++;
            if(which==BatCase.CasterKilled) caster.Health=0;
            if(which==BatCase.Outside) first.PositionX=700;
            Step(fight,38);
            if (which==BatCase.Legacy) Check(contacts==0 && hits==1 && heals==0,"v14 old single strike");
            else if(which==BatCase.Outside || which==BatCase.Interrupt || which==BatCase.CasterKilled)
                Check(contacts==0 && hits==0 && heals==0,"canceled/out-of-range bats");
            else
            {
                Check(contacts==3 && misses+hits==3,"three released attempts");
                Near(caster.Health-starting,returned,"bat heal accumulated on caster");
                switch(which)
                {
                    case BatCase.ArmorShield: Check(blocks==3 && lost==0 && heals==0,"fully shielded bat"); break;
                    case BatCase.Miss: Check(misses>0 && heals==hits,"miss has no return"); break;
                    case BatCase.AlmostFull: Check(heals==1 && returned==3,"three HP room"); break;
                    case BatCase.HealDebuff: Check(heals==3 && returned>0 && returned<lost,"anti-heal after actual loss");break;
                    case BatCase.Kill: Check(killed!=null && !killed.IsAlive && selected.Distinct().Count()==2,"dead target skipped");break;
                    default: Check(heals==3 && lost==returned,"three independent 1:1 heals");break;
                }
            }
            return fight.ArenaStateHash();
        }

        public static string RunNosferatu()
        {
            foreach(BatCase which in Enum.GetValues(typeof(BatCase)))
                foreach(bool right in new[]{false,true})
                {
                    string first=BatBattle(right,which);
                    Check(first==BatBattle(right,which),"replay of 7002 "+which);
                }
            return "NOSFERATU_OK three contacts at marker 0.7s; both seats, replay, v14, kill, live range, interruption, shield, miss, heal modifier, HP cap";
        }
    }
}
#endif
