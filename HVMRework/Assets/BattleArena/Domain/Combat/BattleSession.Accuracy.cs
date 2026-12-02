using System;

namespace BattleArena.Combat
{
    internal sealed class AccuracyPart
    {

        readonly BattleSession core;
        internal AccuracyPart(BattleSession core) => this.core = core;
        internal bool UsePhysicalAccuracy => core.arena==null || core.arena.RulesVersion>=13;

        // The data exposes ratings. This game's curve gives 25% misses at +100 net dodge.
        public static float PhysicalMissChance(float hit,float dodge)
        {
            float advantage=Math.Max(0,dodge-hit);
            return advantage/(300f+advantage);
        }

        internal void SeedAccuracy(uint seed)
        {
            core.accuracyState=seed^0x85ebca6bu;
            if (core.accuracyState==0) core.accuracyState=0x6d2b79f5u;
        }

        internal bool RollsPhysicalMiss(float hit,float dodge)
        {
            float chance=PhysicalMissChance(hit,dodge);
            if (chance<=0) return false;
            // Separate from target selection. Arena playback advances once per uncertain contact.
            core.accuracyState^=core.accuracyState<<13;
            core.accuracyState^=core.accuracyState>>17;
            core.accuracyState^=core.accuracyState<<5;
            return (core.accuracyState>>8)*(1f/16777216f)<chance;
        }
    }
}
