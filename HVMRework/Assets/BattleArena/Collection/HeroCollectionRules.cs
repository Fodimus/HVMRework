using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Collection
{
    [Serializable]
    public sealed class HeroCollectionEntry
    {
        public int UnitId, SoulStoneId, ClassType, InitialStars, InitialRank;
        public string Name;
        public int GetLevel, Status;
        public bool NoDrop;
        public long UnlockedAt, LockDropTo;
        // Raven's recruitment card shows level one before the tutorial experience potion.
        // The published unit templates define initial rank and stars, but omit an initial level.
        public int InitialLevel => 1;
    }

    public readonly struct HeroCollectionQuote
    {
        public int SoulStoneId { get; }
        public int StonesRequired { get; }
        public int GoldRequired { get; }
        public int TargetStars { get; }

        internal HeroCollectionQuote(int stoneId, int stones, int gold, int target)
        {
            SoulStoneId = stoneId;
            StonesRequired = stones;
            GoldRequired = gold;
            TargetStars = target;
        }

        public bool CanAfford(int availableStones, long availableGold)
        {
            return TargetStars > 0 && availableStones >= StonesRequired && availableGold >= GoldRequired;
        }
    }

    public sealed class HeroCollectionRules
    {
        [Serializable]
        private sealed class StarTier
        {
            public int Stars, SuggestedTeamLevel, SummonStones, EvolutionStones, EvolutionGold;
        }

        [Serializable]
        private sealed class Catalog
        {
            public HeroCollectionEntry[] Heroes;
            public StarTier[] StarTiers;
        }

        private static HeroCollectionRules instance;
        private readonly StarTier[] tiers;
        private readonly Dictionary<int, HeroCollectionEntry> byUnit = new Dictionary<int, HeroCollectionEntry>();
        private readonly Dictionary<int, HeroCollectionEntry> byStone = new Dictionary<int, HeroCollectionEntry>();
        public IReadOnlyList<HeroCollectionEntry> Heroes { get; }
        public int MaximumStars => tiers.Length;

        public int IdealStars(int teamLevel)
        {
            int stars=1;
            foreach(var tier in tiers)
            {
                if(teamLevel<tier.SuggestedTeamLevel) break;
                stars=tier.Stars;
            }
            return stars;
        }

        private HeroCollectionRules(Catalog data)
        {
            Heroes = Array.AsReadOnly(data.Heroes);
            tiers = data.StarTiers;
            foreach (var hero in data.Heroes)
            {
                byUnit.Add(hero.UnitId, hero);
                byStone.Add(hero.SoulStoneId, hero);
            }
        }

        public static HeroCollectionRules Load()
        {
            if (instance == null)
            {
                var asset = Resources.Load<TextAsset>("BattleArena/HeroCollection");
                if (asset == null)
                    throw new InvalidOperationException("Missing BattleArena/HeroCollection resource.");
                instance = new HeroCollectionRules(JsonUtility.FromJson<Catalog>(asset.text));
            }
            return instance;
        }

        public bool TryGetHero(int unitId, out HeroCollectionEntry definition)
        {
            return byUnit.TryGetValue(unitId, out definition);
        }

        public bool TryGetBySoulStone(int itemId, out HeroCollectionEntry definition)
        {
            return byStone.TryGetValue(itemId, out definition);
        }

        public bool TryGetSummon(int unitId, out HeroCollectionQuote quote)
        {
            quote = default;
            if (!byUnit.TryGetValue(unitId, out var hero))
                return false;
            var tier = tiers[hero.InitialStars - 1];
            // unlock_hero_unit consumes personal fragments. Gold is charged by the evolution command.
            quote = new HeroCollectionQuote(hero.SoulStoneId, tier.SummonStones, 0, tier.Stars);
            return true;
        }

        public bool TryGetEvolution(int unitId, int currentStars, out HeroCollectionQuote quote)
        {
            quote = default;
            if (!byUnit.TryGetValue(unitId, out var hero) || currentStars < hero.InitialStars || currentStars >= MaximumStars)
                return false;
            // The price is indexed by the next star tier. A hero at one star uses the second tier.
            var tier = tiers[currentStars];
            quote = new HeroCollectionQuote(hero.SoulStoneId, tier.EvolutionStones, tier.EvolutionGold, tier.Stars);
            return true;
        }
    }
}
