using System;
using System.Linq;
namespace BattleArena.Progression
{
    internal sealed class HeroQuestProgress
    {

        readonly PlayerJourney core;
        internal HeroQuestProgress(PlayerJourney core) => this.core = core;

        // Called immediately after the purchased level is written, inside the same save transaction.
        public void RecordQuestSkillPurchase()
        {
            core.questSkillPurchases = core.questSkillPurchasesInitialized
                ? checked(core.questSkillPurchases + 1)
                : Math.Max(1, KnownSkillPurchases());
            core.questSkillPurchasesInitialized = true;
        }

        internal int SkillPurchasesForQuests() =>
            core.questSkillPurchasesInitialized ? core.questSkillPurchases : KnownSkillPurchases();

        internal int KnownSkillPurchases()
        {
            int count = 0;
            foreach (var hero in core.heroes)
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
