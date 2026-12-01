using System;
using UnityEngine;

namespace BattleArena.Progression
{
    public struct SkillUpgradeQuote
    {
        public int SkillId, UnlockedAtRank, ConfiguredInitialLevel;
        public int CurrentLevel, NextLevel, MaximumLevel;
        public int GoldCost, SkillPointCost;
        public bool IsUnlocked, CanIncrease;
    }

    public sealed class SkillProgressionRules
    {
        [Serializable]
        private sealed class RulesData
        {
            public int RegenerationSeconds;
            public int[] GoldPriceFromLevel, MaximumPointsByVipLevel;
        }

        private static SkillProgressionRules instance;
        private readonly RulesData data;
        private readonly FighterCatalog fighters;

        private SkillProgressionRules(RulesData data, FighterCatalog fighters)
        {
            this.data = data;
            this.fighters = fighters;
        }

        public int MaxSkillPoints => GetMaxSkillPoints(0);
        public int RegenerationSeconds => data.RegenerationSeconds;

        public static SkillProgressionRules Load()
        {
            if (instance != null)
                return instance;
            var asset = Resources.Load<TextAsset>("BattleArena/SkillProgression");
            if (asset == null)
                throw new InvalidOperationException("Missing BattleArena/SkillProgression resource.");
            instance = new SkillProgressionRules(JsonUtility.FromJson<RulesData>(asset.text), FighterCatalog.Load());
            return instance;
        }

        public int GetMaxSkillPoints(int vipLevel)
        {
            int index = Mathf.Clamp(vipLevel, 0, data.MaximumPointsByVipLevel.Length - 1);
            return data.MaximumPointsByVipLevel[index];
        }

        // slotIndex refers to FighterDefinition.AssignedSkills. Basic attacks have no purchase row.
        // A saved level of -1 means use the slot's published initial level when its rank is unlocked.
        public bool TryGetUpgrade(int unitId, int slotIndex, int heroLevel, int heroRank, int currentSkillLevel,
            out SkillUpgradeQuote quote)
        {
            quote = default;
            if (heroLevel < 1 || heroRank < 1 || currentSkillLevel < -1 || fighters == null
                || !fighters.TryGetFighter(unitId, out var fighter) || fighter.UnitType != 1
                || slotIndex < 0 || slotIndex >= fighter.AssignedSkills.Count)
                return false;

            var slot = fighter.AssignedSkills[slotIndex];
            if (slot.SkillId == fighter.BasicSkillId
                || !slot.Fields.TryGetNumber("unlock", out double rank)
                || !slot.Fields.TryGetNumber("init_level", out double initial))
                return false;

            int configured = (int)initial;
            bool unlocked = heroRank >= (int)rank;
            int current = currentSkillLevel > 0 ? currentSkillLevel : unlocked ? configured : 0;
            int maximum = Math.Min(heroLevel, data.GoldPriceFromLevel.Length);
            bool canIncrease = unlocked && current >= 1 && current < maximum;
            quote = new SkillUpgradeQuote
            {
                SkillId = slot.SkillId,
                ConfiguredInitialLevel = configured,
                UnlockedAtRank = (int)rank,
                IsUnlocked = unlocked,
                CurrentLevel = current,
                NextLevel = canIncrease ? current + 1 : current,
                MaximumLevel = maximum,
                GoldCost = canIncrease ? data.GoldPriceFromLevel[current] : 0,
                SkillPointCost = canIncrease ? 1 : 0,
                CanIncrease = canIncrease
            };
            return true;
        }

        // A zero deadline denotes a full pool or an uninitialised recovery timer.
        public void AdvanceSkillPoints(ref int points, ref long nextRecoveryUnixSeconds, long nowUnixSeconds,
            int vipLevel = 0)
        {
            int maximum = GetMaxSkillPoints(vipLevel);
            points = Math.Max(0, points);
            if (points >= maximum)
            {
                // A granted bonus can put a balance above the regeneration limit.
                nextRecoveryUnixSeconds = 0;
                return;
            }
            if (nextRecoveryUnixSeconds <= 0)
            {
                nextRecoveryUnixSeconds = nowUnixSeconds + RegenerationSeconds;
                return;
            }
            if (nowUnixSeconds < nextRecoveryUnixSeconds)
                return;
            long due = 1 + (nowUnixSeconds - nextRecoveryUnixSeconds) / RegenerationSeconds;
            int recovered = (int)Math.Min(maximum - points, due);
            points += recovered;
            nextRecoveryUnixSeconds = points == maximum ? 0 : nextRecoveryUnixSeconds + (long)recovered * RegenerationSeconds;
        }

        public bool TrySpendSkillPoint(ref int points, ref long nextRecoveryUnixSeconds, long nowUnixSeconds,
            int vipLevel = 0)
        {
            AdvanceSkillPoints(ref points, ref nextRecoveryUnixSeconds, nowUnixSeconds, vipLevel);
            if (points <= 0)
                return false;
            points--;
            if (points < GetMaxSkillPoints(vipLevel) && nextRecoveryUnixSeconds <= 0)
                nextRecoveryUnixSeconds = nowUnixSeconds + RegenerationSeconds;
            return true;
        }
    }
}
