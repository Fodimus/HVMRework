
namespace BattleArena.Combat
{
    internal sealed class CriticalPart
    {

        readonly BattleSession core;
        internal CriticalPart(BattleSession core) => this.core = core;
        internal bool UseCriticalHits => core.arena == null || core.arena.RulesVersion >= 14;

        public static float CriticalChance(float rating, float coefficient, int skillId = 0)
        {
            if (skillId == 5823) return 1;
            float positiveRating = DomainMath.Max(0, rating);
            float chance = DomainMath.Clamp(positiveRating / (300f + positiveRating) * (coefficient / 100f), 0, 1);
            return skillId == 5502 ? DomainMath.Max(.75f, chance) : chance;
        }

        internal void SeedCritical(uint seed)
        {
            core.criticalState = seed ^ 0xc2b2ae35u;
            if (core.criticalState == 0) core.criticalState = 0xa341316cu;
        }

        internal bool RollsCritical(float rating, float coefficient, int skillId)
        {
            float chance = CriticalChance(rating, coefficient, skillId);
            if (chance <= 0) return false;
            if (chance >= 1) return true;
            core.criticalState ^= core.criticalState << 13;
            core.criticalState ^= core.criticalState >> 17;
            core.criticalState ^= core.criticalState << 5;
            return (core.criticalState >> 8) * (1f / 16777216f) < chance;
        }
    }
}
