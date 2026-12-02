using System.Collections.Generic;

namespace BattleArena.Combat
{
    internal sealed class TargetingPart
    {

        readonly BattleSession core;
        internal TargetingPart(BattleSession core) => this.core = core;

        internal BattleFighter SkillTarget(BattleFighter actor, FighterSkill skill, List<BattleFighter> opponents,
                                  bool commit, bool approach = false)
        {
            var f=skill.Fields;
            var primary=(TargetMode)(int)f.Number("target_type");
            if (skill.Id == BattleSession.RavenDarkFlame) primary = TargetMode.Random;
            if (core.AccuracyPart.UsePhysicalAccuracy && skill.Id==5780) primary=TargetMode.Random;
            if(primary==TargetMode.Self) return actor;
            float near=approach ? 0 : f.Number("min_range");
            float far=approach ? float.PositiveInfinity : f.Number("max_range");
            if(skill.Id==10020 && actor.UnitId==117 && core.stage?.Id==1)
                return SelectRecipient(actor,opponents,skill.Id,TargetMode.Current,near,far,false)==null ? null : actor;
            float camp=f.Number("target_camp");
            var group=camp==1 || (camp==0 && f.Number("affected_camp")==1) ? core.Allies(actor) : opponents;
            BattleFighter Find(TargetMode mode) => SelectRecipient(actor,group,skill.Id,mode,near,far,commit);
            var selected=Find(primary);
            if(selected!=null) return selected;
            var optional=(TargetMode)(int)f.Number("target_optional_type");
            if(optional!=TargetMode.Unspecified && optional!=primary)
            {
                selected=Find(optional);
                if(selected!=null) return selected;
            }
            if(skill.Id==5120 || skill.Id==6570) return Find(TargetMode.NearestUnit);
            return BattleSession.RandomAfterRole.Contains(skill.Id) ? Find(TargetMode.Random) : null;
        }

        internal BattleFighter SelectRecipient(BattleFighter actor,List<BattleFighter> group,int skillId,
                                      TargetMode mode,float near,float far,bool commit)
        {
            if(mode==TargetMode.Self) return actor;
            int role=mode switch {TargetMode.Tank=>2,TargetMode.Killer=>3,TargetMode.Support=>4,TargetMode.Doctor=>5,_=>0};
            bool random=mode==TargetMode.Random || role!=0;
            float best=float.PositiveInfinity;
            uint count=0;
            BattleFighter selected=null;
            foreach(var unit in group)
            {
                if(!unit.IsAlive || (role!=0 && unit.Definition.UnitFields.Number("role")!=role)) continue;
                if(skillId==BattleSession.EnchantressVolley && core.EnchantressVolleyPart.UsesEnchantressVolley && !EnchantressVolleyPart.InFrontOfEnchantress(actor,unit)) continue;
                float distance=BattleSession.Distance(actor,unit);
                if(distance<near-.01f || distance>far+.01f) continue;
                if(skillId==280 && unit.Health>=.3f*unit.MaxHealth) continue;
                if(skillId==392 && unit.Energy>=unit.MaxEnergy) continue;
                if(mode==TargetMode.Hero && unit.Definition.UnitType!=1) continue;
                if(skillId==5373 && core.SingleLinkSpellsPart.UsesSingleLinkSpells && unit.Definition.UnitType!=1) continue;
                if(mode==TargetMode.Unholy && !HasUnitTag(unit,"unholy")) continue;
                if(random)
                {
                    if(!commit) return unit;
                    core.selectionState^=core.selectionState<<13;
                    core.selectionState^=core.selectionState>>17;
                    core.selectionState^=core.selectionState<<5;
                    if(core.selectionState % ++count==0) selected=unit;
                    continue;
                }
                float score=mode switch
                {
                    TargetMode.Farthest => -distance,
                    TargetMode.Strongest => -unit.Health,
                    TargetMode.Weakest when skillId==280 => distance,
                    TargetMode.Weakest when skillId==5012 || skillId==223 || skillId==5823 && (core.arena==null || core.arena.RulesVersion>=14) ||
                        skillId==1000052 && core.SingleLinkSpellsPart.UsesSingleLinkSpells => unit.Health,
                    TargetMode.Weakest => unit.Health/unit.MaxHealth,
                    TargetMode.MostEnergy => -unit.Energy,
                    TargetMode.LeastEnergy => unit.Energy,
                    TargetMode.MostIntelligence => -unit.GetAttribute("INTELLIGENCE"),
                    TargetMode.MostAttack => -unit.GetAttribute("PHYSICAL_DAMAGE"),
                    TargetMode.LeastResistance => unit.GetAttribute("MAGIC_RESISTANCE"),
                    TargetMode.LowestMaxHealth => unit.MaxHealth,
                    TargetMode.MostMagic => -unit.GetAttribute("MAGIC_STRENGTH"),
                    _ => distance
                };
                if(score>=best) continue;
                selected=unit;
                best=score;
            }
            return selected;
        }

        internal static bool HasUnitTag(BattleFighter fighter,string tag)
        {
            for(int i=1;;i++)
            {
                string entry=fighter.Definition.UnitFields.Text("tags["+i+"]");
                if(entry.Length==0) return false;
                if(entry==tag) return true;
            }
        }
    }

    internal enum TargetMode
        {
            Unspecified, Current, Random, NearestUnit, Farthest, Strongest, Self, Weakest, MostEnergy,
            LeastEnergy, MostIntelligence, MostAttack, LeastResistance, LowestMaxHealth,
            Killer = 15, Tank, Support, Doctor, Unholy, Hero, MostMagic
        }
}
