using UnityEngine;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        public const float CriticalDamageMultiplier = 1.5f;
        private uint criticalState;
        private bool UseCriticalHits => arena == null || arena.RulesVersion >= 14;

        public static float CriticalChance(float rating, float coefficient, int skillId = 0)
        {
            if (skillId == 5823) return 1;
            float positiveRating = Mathf.Max(0, rating);
            float chance = Mathf.Clamp(positiveRating / (300f + positiveRating) * (coefficient / 100f), 0, 1);
            return skillId == 5502 ? Mathf.Max(.75f, chance) : chance;
        }

        private void SeedCritical(uint seed)
        {
            criticalState = seed ^ 0xc2b2ae35u;
            if (criticalState == 0) criticalState = 0xa341316cu;
        }

        private bool RollsCritical(float rating, float coefficient, int skillId)
        {
            float chance = CriticalChance(rating, coefficient, skillId);
            if (chance <= 0) return false;
            if (chance >= 1) return true;
            criticalState ^= criticalState << 13;
            criticalState ^= criticalState >> 17;
            criticalState ^= criticalState << 5;
            return (criticalState >> 8) * (1f / 16777216f) < chance;
        }
    }
}
