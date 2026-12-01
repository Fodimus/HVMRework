using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DailyChestReceipt
    {
        public long day;
        public int slot, setId, chestId, level;
        public List<BossRaidChestReward> rewards;
    }

    public sealed class DailyChestMilestone
    {
        public int Slot, Target, ChestId;
        public bool Claimed, Claimable;
    }

    public sealed class DailyChestBoard
    {
        public long Day;
        public int Points, SetId;
        public DailyChestMilestone[] Milestones;
        public DailyChestReceipt[] Receipts;
    }

    [Serializable]
    public sealed class DailyChestLedger
    {
        public long utcDay;
        public int setId, lootSeed;
        public List<DailyChestReceipt> receipts;
    }

    internal sealed class DailyChestCatalog
    {
        [Serializable] internal sealed class Entry { public int Slot, Target, ChestId; }
        [Serializable] internal sealed class Set { public int Id, MinLevel; public Entry[] Entries; }
        [Serializable] sealed class Data { public Set[] Sets; public int[] MarkedQuestIds; }
        static DailyChestCatalog instance;
        readonly Set[] sets;
        readonly HashSet<int> marked;

        DailyChestCatalog(Data source)
        {
            sets = source.Sets;
            marked = new HashSet<int>(source.MarkedQuestIds);
        }

        internal static DailyChestCatalog Load()
        {
            if (instance != null) return instance;
            var file = Resources.Load<TextAsset>("BattleArena/DailyChestMilestones");
            if (file == null) throw new InvalidDataException("Не найдены дневные пороги сундуков.");
            return instance = new DailyChestCatalog(JsonUtility.FromJson<Data>(file.text));
        }

        // The guest journal shows set 3 at levels 1 and 8. Sets 4 and 5 have distinct higher gates.
        internal Set AtLevel(int level) => sets.Where(s => s.MinLevel <= Math.Max(level, 1))
            .OrderByDescending(s => s.MinLevel).ThenByDescending(s => s.Id).First();
        internal Set ById(int id) => sets.First(s => s.Id == id);
        internal int Points(PlayerJourney p, long day) =>
            p.dailyQuests?.utcDay == day && p.dailyQuests.claimed != null
                ? p.dailyQuests.claimed.Distinct().Count(marked.Contains) : 0;
    }

    public sealed partial class PlayerJourney
    {
        public DailyChestLedger dailyChests;

        internal bool EnsureDailyChestDay(long day)
        {
            if (dailyQuests != null && dailyQuests.utcDay > day) return false;
            if (dailyChests != null && dailyChests.setId > 0)
            {
                if (dailyChests.utcDay > day) return false;
                if (dailyChests.utcDay == day) return true;
            }
            // A migrated profile can still contain its level just before the first daily claim.
            int level = teamLevel;
            if (dailyQuests?.utcDay == day && dailyQuests.claimed?.Count > 0)
            {
                int firstId = dailyQuests.claimed[0];
                var recorded = dailyQuests.claimLevels?.Find(r => r.questId == firstId && r.teamLevel > 0);
                if (recorded != null) level = recorded.teamLevel;
            }
            dailyChests = new DailyChestLedger { utcDay = day, setId = DailyChestCatalog.Load().AtLevel(level).Id,
                lootSeed = Guid.NewGuid().GetHashCode(), receipts = new List<DailyChestReceipt>() };
            return true;
        }
    }

    public sealed partial class CampaignProgress
    {
        void LoadDailyChestDay(long day)
        {
            Profile = store.Load();
            if (Profile.dailyQuests != null && Profile.dailyQuests.utcDay > day) return;
            if (Profile.dailyChests == null || Profile.dailyChests.setId == 0 || Profile.dailyChests.utcDay < day)
                Profile = store.Change(p => p.EnsureDailyChestDay(day));
        }

        public DailyChestBoard GetDailyChestBoard()
        {
            long day = CurrentQuestDay;
            LoadDailyChestDay(day);
            var catalog = DailyChestCatalog.Load();
            var ledger = Profile.dailyChests;
            bool current = ledger != null && ledger.setId > 0 && ledger.utcDay == day &&
                (Profile.dailyQuests == null || Profile.dailyQuests.utcDay <= day);
            var set = current ? catalog.ById(ledger.setId) : catalog.AtLevel(Profile.teamLevel);
            int points = current ? catalog.Points(Profile, day) : 0;
            var receipts = current && ledger.receipts != null ? ledger.receipts.ToArray() : Array.Empty<DailyChestReceipt>();
            var milestones = set.Entries.Select(e =>
            {
                bool claimed = receipts.Any(r => r.slot == e.Slot);
                return new DailyChestMilestone { Slot = e.Slot, Target = e.Target, ChestId = e.ChestId, Claimed = claimed,
                    Claimable = current && !claimed && points >= e.Target && !Pending(Profile) };
            }).ToArray();
            return new DailyChestBoard { Day = day, Points = points, SetId = set.Id, Milestones = milestones, Receipts = receipts };
        }

        public DailyChestReceipt ClaimDailyChest(int slot, long expectedDay)
        {
            DailyChestReceipt receipt = null;
            Profile = store.Change(p =>
            {
                long day = CurrentQuestDay;
                if (day != expectedDay || !p.EnsureDailyChestDay(day))
                    throw new InvalidOperationException("Изменилась дата. Откройте ежедневные задания заново.");
                var ledger = p.dailyChests;
                receipt = ledger.receipts?.Find(r => r.slot == slot);
                if (receipt != null) return;
                var catalog = DailyChestCatalog.Load();
                var entry = Array.Find(catalog.ById(ledger.setId).Entries, e => e.Slot == slot);
                if (entry == null) throw new InvalidOperationException("Такого сундука нет на сегодняшней шкале.");
                if (Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if (catalog.Points(p, day) < entry.Target)
                    throw new InvalidOperationException("Получите больше наград ежедневных заданий.");
                long secondOfDay = DateTimeOffset.UtcNow.ToUnixTimeSeconds() % 86400L;
                var rewards = BossRaidChestCatalog.Load().Roll(entry.ChestId, checked(day * 86400L + secondOfDay),
                    new System.Random(unchecked(ledger.lootSeed * 397 ^ slot)));
                p.GrantChestLoot(rewards);
                receipt = new DailyChestReceipt { day = day, slot = slot, setId = ledger.setId, chestId = entry.ChestId,
                    level = 1, rewards = rewards };
                (ledger.receipts ??= new List<DailyChestReceipt>()).Add(receipt);
            });
            return receipt;
        }
    }
}
