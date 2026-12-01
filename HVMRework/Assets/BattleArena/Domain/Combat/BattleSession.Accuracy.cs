using System;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        private uint accuracyState;
        bool UsePhysicalAccuracy => arena==null || arena.RulesVersion>=13;

        // The data exposes ratings. This game's curve gives 25% misses at +100 net dodge.
        public static float PhysicalMissChance(float hit,float dodge)
        {
            float advantage=Math.Max(0,dodge-hit);
            return advantage/(300f+advantage);
        }

        private void SeedAccuracy(uint seed)
        {
            accuracyState=seed^0x85ebca6bu;
            if (accuracyState==0) accuracyState=0x6d2b79f5u;
        }

        private bool RollsPhysicalMiss(float hit,float dodge)
        {
            float chance=PhysicalMissChance(hit,dodge);
            if (chance<=0) return false;
            // Separate from target selection. Arena playback advances once per uncertain contact.
            accuracyState^=accuracyState<<13;
            accuracyState^=accuracyState>>17;
            accuracyState^=accuracyState<<5;
            return (accuracyState>>8)*(1f/16777216f)<chance;
        }
    }
}
