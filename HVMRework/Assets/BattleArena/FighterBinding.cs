using UnityEngine;

namespace BattleArena
{
    [DisallowMultipleComponent]
    public sealed class FighterBinding : MonoBehaviour
    {
        [SerializeField, Tooltip("ID from the published units table. HeroThunder has ID 1.")]
        private int unitId = -1;
        private FighterCatalog catalog;

        public int UnitId
        {
            get => unitId;
            set => unitId = value;
        }

        public bool TryGetDefinition(out FighterDefinition fighter)
        {
            if (catalog == null)
                catalog = FighterCatalog.Load();
            if (catalog != null)
                return catalog.TryGetFighter(unitId, out fighter);
            fighter = null;
            return false;
        }

        public bool TryGetBasicSkill(out FighterSkill skill)
        {
            skill = null;
            return TryGetDefinition(out var fighter) && catalog.TryGetSkill(fighter.BasicSkillId, out skill);
        }

        public bool TryGetSkillAtSlot(int index, out FighterSkill skill)
        {
            skill = null;
            return TryGetDefinition(out var fighter)
                && index >= 0 && index < fighter.AssignedSkills.Count
                && catalog.TryGetSkill(fighter.AssignedSkills[index].SkillId, out skill);
        }
    }
}
