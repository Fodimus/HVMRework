using System.Collections.Generic;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        // Numeric selectors and roles follow skill_target_type and unit_role in the public schema.
        enum TargetMode
        {
            Unspecified, Current, Random, NearestUnit, Farthest, Strongest, Self, Weakest, MostEnergy,
            LeastEnergy, MostIntelligence, MostAttack, LeastResistance, LowestMaxHealth,
            Killer = 15, Tank, Support, Doctor, Unholy, Hero, MostMagic
        }

        // Some rows leave the optional selector empty but explicitly say "или случайного"
        // in the published skill description. This also applies after a secondary role.
        static readonly HashSet<int> RandomAfterRole = new HashSet<int>
        {
            5760,5820,5833,5840,5873,6053,6062,6082,6093,6232,6312,6322,6323,6333,
            6390,6402,6403,6430,6442,6450,6473,6552,6560,6562,6582,6590,6592,6602,
            6642,6732,6733,6832,6852,6873,6883,6903,6962,7003,7012,7103,7112,7153,
            51321,51543,51551,51641,60340,60360
        };

        BattleFighter SkillTarget(BattleFighter actor, FighterSkill skill, List<BattleFighter> opponents,
                                  bool commit, bool approach = false)
        {
            var f=skill.Fields;
            var primary=(TargetMode)(int)f.Number("target_type");
            if (skill.Id == RavenDarkFlame) primary = TargetMode.Random;
            if (UsePhysicalAccuracy && skill.Id==5780) primary=TargetMode.Random;
            if(primary==TargetMode.Self) return actor;
            float near=approach ? 0 : f.Number("min_range");
            float far=approach ? float.PositiveInfinity : f.Number("max_range");
            if(skill.Id==10020 && actor.UnitId==117 && stage?.Id==1)
                return SelectRecipient(actor,opponents,skill.Id,TargetMode.Current,near,far,false)==null ? null : actor;
            float camp=f.Number("target_camp");
            var group=camp==1 || (camp==0 && f.Number("affected_camp")==1) ? Allies(actor) : opponents;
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
            return RandomAfterRole.Contains(skill.Id) ? Find(TargetMode.Random) : null;
        }

        BattleFighter SelectRecipient(BattleFighter actor,List<BattleFighter> group,int skillId,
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
                if(skillId==EnchantressVolley && UsesEnchantressVolley && !InFrontOfEnchantress(actor,unit)) continue;
                float distance=Distance(actor,unit);
                if(distance<near-.01f || distance>far+.01f) continue;
                if(skillId==280 && unit.Health>=.3f*unit.MaxHealth) continue;
                if(skillId==392 && unit.Energy>=unit.MaxEnergy) continue;
                if(mode==TargetMode.Hero && unit.Definition.UnitType!=1) continue;
                if(skillId==5373 && UsesSingleLinkSpells && unit.Definition.UnitType!=1) continue;
                if(mode==TargetMode.Unholy && !HasUnitTag(unit,"unholy")) continue;
                if(random)
                {
                    if(!commit) return unit;
                    selectionState^=selectionState<<13;
                    selectionState^=selectionState>>17;
                    selectionState^=selectionState<<5;
                    if(selectionState % ++count==0) selected=unit;
                    continue;
                }
                float score=mode switch
                {
                    TargetMode.Farthest => -distance,
                    TargetMode.Strongest => -unit.Health,
                    TargetMode.Weakest when skillId==280 => distance,
                    TargetMode.Weakest when skillId==5012 || skillId==223 || skillId==5823 && (arena==null || arena.RulesVersion>=14) ||
                        skillId==1000052 && UsesSingleLinkSpells => unit.Health,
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
}
