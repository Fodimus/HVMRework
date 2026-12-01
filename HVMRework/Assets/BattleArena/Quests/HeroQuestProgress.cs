using System;
using System.Linq;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public int questSkillPurchases;
        public bool questSkillPurchasesInitialized;

        // Called immediately after the purchased level is written, inside the same save transaction.
        public void RecordQuestSkillPurchase()
        {
            questSkillPurchases = questSkillPurchasesInitialized
                ? checked(questSkillPurchases + 1)
                : Math.Max(1, KnownSkillPurchases());
            questSkillPurchasesInitialized = true;
        }

        internal int SkillPurchasesForQuests() =>
            questSkillPurchasesInitialized ? questSkillPurchases : KnownSkillPurchases();

        private int KnownSkillPurchases()
        {
            int count = 0;
            foreach (var hero in heroes)
            {
                if (hero.trainedSkills == null || hero.trainedSkills.Count == 0 ||
                    !FighterCatalog.Load().TryGetFighter(hero.unitId, out var fighter)) continue;
                foreach (var skill in hero.trainedSkills)
                {
                    if (skill.skillId == fighter.BasicSkillId) continue;
                    var slot = fighter.AssignedSkills.FirstOrDefault(s => s.SkillId == skill.skillId);
                    if (slot == null || !slot.Fields.TryGetNumber("init_level", out double initial) || initial <= 0)
                        continue;
                    // Some higher-rank slots open at a level above one. Their free levels do not count.
                    count = checked(count + Math.Max(0, skill.level - (int)initial));
                }
            }
            return count;
        }
    }
}
