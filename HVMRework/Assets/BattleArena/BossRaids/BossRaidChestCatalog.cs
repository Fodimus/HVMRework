using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.BossRaids
{
    internal sealed class BossRaidChestCatalog
    {
        [Serializable] sealed class Chest { public int Id, Gems, SignCoins; public Band[] Bands; }
        [Serializable] sealed class Band { public int From; public int[] Slots; }
        [Serializable] sealed class Slot { public int Id, Variants, ExtraVariants, Weight; public int[] Copies; public Choice[] Choices; }
        [Serializable] sealed class Choice { public int Kind, Quality, Weight, Count; }
        [Serializable] sealed class Pool { public int Kind, Quality; public int[] ItemIds; }
        [Serializable] sealed class Data { public Chest[] Chests; public Slot[] Slots; public Pool[] Pools; }

        static BossRaidChestCatalog instance;
        readonly Dictionary<int, Chest> chests;
        readonly Dictionary<int, Slot> slots;
        readonly Dictionary<(int kind, int quality), int[]> pools;

        BossRaidChestCatalog(Data data)
        {
            chests = data.Chests.ToDictionary(c => c.Id);
            slots = data.Slots.ToDictionary(s => s.Id);
            pools = data.Pools.ToDictionary(p => (p.Kind, p.Quality), p => p.ItemIds);
        }

        internal static BossRaidChestCatalog Load()
        {
            if (instance != null) return instance;
            var text = Resources.Load<TextAsset>("BattleArena/BossRaidChestLoot");
            if (text == null) throw new InvalidDataException("Не найдена таблица наград сундуков босса.");
            return instance = new BossRaidChestCatalog(JsonUtility.FromJson<Data>(text.text));
        }

        internal static bool CanDropStone(HeroCollectionEntry hero, long at)
        {
            return (hero.ClassType == 0 || hero.ClassType == 1) && hero.Status == 0 && !hero.NoDrop &&
                hero.UnlockedAt <= at && hero.LockDropTo <= at;
        }

        internal List<BossRaidChestReward> Roll(int chestId, long at, System.Random random, int level = 1, int[] featuredHeroes = null)
        {
            if (!chests.TryGetValue(chestId, out var def))
                throw new InvalidOperationException("Для этого сундука отсутствует таблица наград.");
            if (level < 1 || level > 16 || (level > 1 && chestId != 1 && chestId != 2 && chestId != 45))
                throw new ArgumentOutOfRangeException(nameof(level));
            var stones = HeroCollectionRules.Load().Heroes.Where(h => CanDropStone(h, at)).Select(h => h.SoulStoneId).ToArray();
            var result = new List<BossRaidChestReward>();
            if (def.Gems > 0) result.Add(new BossRaidChestReward { type = 10, amount = def.Gems });
            if (def.SignCoins > 0)
            {
                // skin_coins_rnd3 uses three distinct signs from skin_currency. Split the published total equally.
                var signs = new List<int> { 22, 23, 24, 25, 26 };
                for (int i = 0; i < 3; i++)
                {
                    int index = random.Next(signs.Count);
                    result.Add(new BossRaidChestReward { type = 29, itemId = signs[index], amount = def.SignCoins / 3 });
                    signs.RemoveAt(index);
                }
            }
            foreach (int slotId in def.Bands.Last(b=>b.From<=level).Slots)
            {
                var slot = slots[slotId];
                var used = new HashSet<int>();
                int variants = slot.Variants + (slot.ExtraVariants > 0 ? random.Next(slot.ExtraVariants + 1) : 0);
                for (int pick = 0; pick < variants; pick++)
                {
                    var choice = DrawChoice(slot, random.Next(slot.Weight));
                    if (choice.Kind == 16) continue;
                    int[] pool;
                    if (choice.Kind == 4) pool=stones;
                    else if (choice.Kind == 24)
                        pool=HeroCollectionRules.Load().Heroes.Where(h=>h.ClassType==2 && h.Status==0 && !h.NoDrop &&
                            h.UnlockedAt<=at && h.LockDropTo<=at && featuredHeroes!=null && featuredHeroes.Contains(h.UnitId))
                            .Select(h=>h.SoulStoneId).ToArray();
                    else pool=pools[(choice.Kind, choice.Quality)];
                    if (pool.Length == 0) throw new InvalidDataException("Пустой список предметов слота " + slotId + ".");
                    // Match the existing ordinary item policy: prefer a new item within this slot.
                    var remaining = pool.Where(id => !used.Contains(id)).ToArray();
                    var candidates = remaining.Length == 0 ? pool : remaining;
                    int id = candidates[random.Next(candidates.Length)];
                    used.Add(id);
                    var reward = result.Find(r => r.type == 1 && r.itemId == id);
                    if (reward == null) result.Add(reward = new BossRaidChestReward { type = 1, itemId = id });
                    reward.amount = checked(reward.amount + slot.Copies[Math.Min(level,slot.Copies.Length)-1]*choice.Count);
                }
            }
            return result;
        }

        static Choice DrawChoice(Slot slot, int roll)
        {
            foreach (var choice in slot.Choices)
            {
                if (roll < choice.Weight) return choice;
                roll -= choice.Weight;
            }
            throw new InvalidDataException("Недостаточно весов в слоте " + slot.Id + ".");
        }
    }
}
