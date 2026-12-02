using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Editor
{
    public static class CollectionSkillDetailVerification
    {
        [MenuItem("Tools/Battle Arena/Verify individual hero skills")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var rules = SkillProgressionRules.Load();
            int personal = 0, basics = 0, factionAuras = 0, allianceAuras = 0;
            foreach (var hero in catalog.Fighters.Where(f => f.UnitType == 1))
            {
                for (int index = 0; index < hero.AssignedSkills.Count; index++)
                {
                    Check(catalog.TryGetSkill(hero.AssignedSkills[index].SkillId, out var row), "Missing skill");
                    var page = HeroSkillDetails.Read(hero, index, row, null, rules);
                    Check(!page.Owned && !page.Unlocked && !string.IsNullOrEmpty(page.Name), "Locked hero preview " + row.Id);
                    if (page.Basic) { basics++; continue; }
                    personal++;
                    Check(page.OpeningRank > 0 && page.InitialLevel == page.ShownLevel && page.ComparisonLevel == page.ShownLevel + 1 &&
                        !string.IsNullOrEmpty(page.Description), "Initial rank or levels " + row.Id);
                    if (row.Id == 392)
                    {
                        Check(page.OpeningRank == 2 && page.Name == "Восполнение" && page.InitialLevel == 1, "Alchemist identity");
                        CheckValues(page, 0, 51, 2, 51, 53);
                    }
                    if (row.Id == 6460)
                    {
                        CheckValues(page, 0, 10, 30, 10, 40);
                        CheckValues(page, 1, 10, 60, 10, 70);
                    }
                    if (row.Id == 10)
                    {
                        var owned = new HeroProgress { unitId = 1, rank = 1, level = 4 };
                        owned.trainedSkills.Add(new LearnedSkill { skillId = 10, level = 3 });
                        var learned = HeroSkillDetails.Read(hero, index, row, owned, rules);
                        Check(learned.Owned && learned.Unlocked && learned.ShownLevel == 3, "Saved level override");
                        CheckValues(learned, 0, 75, 15, 105, 120);
                    }
                    if (row.Id == 65)
                        Check(page.EffectDuration == 4 && page.Parameters.Any(p => p.Base == -15 && p.PerLevel == -3 && !p.AtLevel.HasValue),
                            "The published base and duration of buff 254 should be visible, with no inferred tick");
                    if (row.Id == 124)
                    {
                        var rate=page.Parameters.Single(p=>p.Label=="Энергия в минуту");
                        Check(Math.Abs(rate.AtLevel.Value-123)<.001 && Math.Abs(rate.AtNextLevel.Value-126)<.001 &&
                            Math.Abs(rate.PerLevel.Value-3)<.001,"Kitty's per-minute skill display");
                    }
                    if (row.Id==6964)
                        Check(page.Parameters.Any(p=>p.Label=="Лечение противников, %" && Math.Abs(p.AtLevel.Value+90)<.001) &&
                            page.Parameters.Any(p=>p.Label=="Кража здоровья союзников Света" && p.AtLevel==60),"Crowell's two aura components");
                    if (row.Id==7002)
                        Check(page.Parameters.Any(p=>p.Label=="Мышей за применение" && p.AtLevel==3) &&
                            page.Parameters.Any(p=>p.Label=="Возврат снятого здоровья, %" && p.AtLevel==100),"Nosferatu bat detail");
                    if (global::BattleArena.Combat.FactionAurasPart.TryGetFactionAura(row.Id, out _, out _, out _))
                    {
                        factionAuras++;
                        var branches = page.Parameters;
                        Check(branches.Count == 2 && branches[0].Label != branches[1].Label &&
                            branches[1].Label.EndsWith(" · остальные") && branches.All(p =>
                                p.AtLevel.HasValue && p.AtNextLevel > p.AtLevel) &&
                            string.IsNullOrEmpty(page.FormulaAttribute), "Faction branches for " + row.Id);
                        if (row.Id == 5095) Check(branches[0].AtLevel == 800 && branches[1].AtLevel == 302, "Zeus at unlock");
                        if (row.Id == 5165) Check(branches[0].AtLevel == 380 && branches[1].AtLevel == 91, "Merlin at unlock");
                        if (row.Id == 5264) Check(branches[0].AtLevel == 130 && branches[1].AtLevel == 61, "Medusa at unlock");
                    }
                    if (global::BattleArena.Combat.AllianceAurasPart.TryGetAllianceAura(row.Id, out string tag, out _))
                    {
                        allianceAuras++;
                        var amount = page.Parameters.Single();
                        Check(amount.AtLevel.HasValue && amount.AtNextLevel > amount.AtLevel &&
                            (tag.Length == 0) == amount.Label.EndsWith(" · все союзники") &&
                            string.IsNullOrEmpty(page.FormulaAttribute), "Allied aura preview " + row.Id);
                        if (row.Id == 354) Check(Math.Abs(amount.AtLevel.Value - 32.8) < .001 &&
                            Math.Abs(amount.AtNextLevel.Value - 33.6) < .001, "Lily penetration");
                        if (row.Id == 6694) Check(amount.Label.EndsWith(" · Охотники") &&
                            amount.AtLevel == 4003, "Iris hunter-only magic power");
                    }
                    if (row.Id == 72)
                    {
                        var amount = page.Parameters.Single(p => p.Label == "Урон за срабатывание");
                        Check(page.EffectDuration == 6 && amount.Base == 45 && amount.PerLevel == 10 &&
                            amount.AtLevel == 45 + 10 * (page.ShownLevel-1) && amount.AtNextLevel == amount.AtLevel+10,
                            "Squirrel poison level preview");
                    }
                }
            }
            Check(personal == 1360 && basics == 272 && factionAuras == 10 && allianceAuras == 14, "Coverage");
            Debug.Log("Individual skills verified: 1360 personal skills, 272 basic attacks, closed heroes, saved levels and independent coefficients.");
        }

        static void CheckValues(HeroSkillDetails skill, int row, double source, double step, double current, double next)
        {
            var value = skill.Parameters[row];
            Check(value.Base == source && value.PerLevel == step && value.AtLevel == current && value.AtNextLevel == next,
                "Wrong comparison for skill " + skill.SkillId);
        }

        static void Check(bool valid, string reason)
        {
            if (!valid) throw new InvalidOperationException("Hero skill detail: " + reason);
        }
    }
}
