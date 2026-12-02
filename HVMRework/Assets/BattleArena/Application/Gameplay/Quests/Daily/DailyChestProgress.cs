using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{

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
            return instance = new DailyChestCatalog(GameData.Read<Data>("BattleArena/DailyChestMilestones"));
        }

        // The guest journal shows set 3 at levels 1 and 8. Sets 4 and 5 have distinct higher gates.
        internal Set AtLevel(int level) => sets.Where(s => s.MinLevel <= Math.Max(level, 1))
            .OrderByDescending(s => s.MinLevel).ThenByDescending(s => s.Id).First();
        internal Set ById(int id) => sets.First(s => s.Id == id);
        internal int Points(PlayerJourney p, long day) =>
            p.dailyQuests?.utcDay == day && p.dailyQuests.claimed != null
                ? p.dailyQuests.claimed.Distinct().Count(marked.Contains) : 0;
    }

    internal sealed class DailyChestProgressComponent
    {

        readonly PlayerJourney core;
        internal DailyChestProgressComponent(PlayerJourney core) => this.core = core;

        internal bool EnsureDailyChestDay(long day)
        {
            if (core.dailyQuests != null && core.dailyQuests.utcDay > day) return false;
            if (core.dailyChests != null && core.dailyChests.setId > 0)
            {
                if (core.dailyChests.utcDay > day) return false;
                if (core.dailyChests.utcDay == day) return true;
            }
            // A migrated profile can still contain its level just before the first daily claim.
            int level = core.teamLevel;
            if (core.dailyQuests?.utcDay == day && core.dailyQuests.claimed?.Count > 0)
            {
                int firstId = core.dailyQuests.claimed[0];
                var recorded = core.dailyQuests.claimLevels?.Find(r => r.questId == firstId && r.teamLevel > 0);
                if (recorded != null) level = recorded.teamLevel;
            }
            core.dailyChests = new DailyChestLedger { utcDay = day, setId = DailyChestCatalog.Load().AtLevel(level).Id,
                lootSeed = Guid.NewGuid().GetHashCode(), receipts = new List<DailyChestReceipt>() };
            return true;
        }
    }

    internal sealed class DailyChestProgress
    {

        readonly CampaignProgress core;
        internal DailyChestProgress(CampaignProgress core) => this.core = core;
        internal void LoadDailyChestDay(long day)
        {
            core.Profile = core.store.Load();
            if (core.Profile.dailyQuests != null && core.Profile.dailyQuests.utcDay > day) return;
            if (core.Profile.dailyChests == null || core.Profile.dailyChests.setId == 0 || core.Profile.dailyChests.utcDay < day)
                core.Profile = core.store.Change(p => p.DailyChestProgressComponent.EnsureDailyChestDay(day));
        }

        public DailyChestBoard GetDailyChestBoard()
        {
            long day = core.DailyQuestProgress.CurrentQuestDay;
            LoadDailyChestDay(day);
            var catalog = DailyChestCatalog.Load();
            var ledger = core.Profile.dailyChests;
            bool current = ledger != null && ledger.setId > 0 && ledger.utcDay == day &&
                (core.Profile.dailyQuests == null || core.Profile.dailyQuests.utcDay <= day);
            var set = current ? catalog.ById(ledger.setId) : catalog.AtLevel(core.Profile.teamLevel);
            int points = current ? catalog.Points(core.Profile, day) : 0;
            var receipts = current && ledger.receipts != null ? ledger.receipts.ToArray() : Array.Empty<DailyChestReceipt>();
            var milestones = set.Entries.Select(e =>
            {
                bool claimed = receipts.Any(r => r.slot == e.Slot);
                return new DailyChestMilestone { Slot = e.Slot, Target = e.Target, ChestId = e.ChestId, Claimed = claimed,
                    Claimable = current && !claimed && points >= e.Target && !CampaignProgress.Pending(core.Profile) };
            }).ToArray();
            return new DailyChestBoard { Day = day, Points = points, SetId = set.Id, Milestones = milestones, Receipts = receipts };
        }

        public DailyChestReceipt ClaimDailyChest(int slot, long expectedDay)
        {
            DailyChestReceipt receipt = null;
            core.Profile = core.store.Change(p =>
            {
                long day = core.DailyQuestProgress.CurrentQuestDay;
                if (day != expectedDay || !p.DailyChestProgressComponent.EnsureDailyChestDay(day))
                    throw new InvalidOperationException("Изменилась дата. Откройте ежедневные задания заново.");
                var ledger = p.dailyChests;
                receipt = ledger.receipts?.Find(r => r.slot == slot);
                if (receipt != null) return;
                var catalog = DailyChestCatalog.Load();
                var entry = Array.Find(catalog.ById(ledger.setId).Entries, e => e.Slot == slot);
                if (entry == null) throw new InvalidOperationException("Такого сундука нет на сегодняшней шкале.");
                if (CampaignProgress.Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if (catalog.Points(p, day) < entry.Target)
                    throw new InvalidOperationException("Получите больше наград ежедневных заданий.");
                long secondOfDay = core.UnixNow % 86400L;
                var rewards = BossRaidChestCatalog.Load().Roll(entry.ChestId, checked(day * 86400L + secondOfDay),
                    new System.Random(unchecked(ledger.lootSeed * 397 ^ slot)));
                p.BossRaidChestOpeningComponent.GrantChestLoot(rewards);
                receipt = new DailyChestReceipt { day = day, slot = slot, setId = ledger.setId, chestId = entry.ChestId,
                    level = 1, rewards = rewards };
                (ledger.receipts ??= new List<DailyChestReceipt>()).Add(receipt);
            });
            return receipt;
        }
    }
}
