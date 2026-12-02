using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
namespace BattleArena.Progression
{
    [Serializable] public sealed class CalendarGift
    {
        public long day;
        public int visit, pairId, step;
        public bool claimed;
        public int[] offered, chosen;
        public List<BossRaidChestReward> rewards;
        public bool ChoicePending => pairId > 0 && offered != null && step < offered.Length / 2;
    }

    [Serializable] public sealed class CalendarStreakPrize
    {
        public long day;
        public List<BossRaidChestReward> rewards;
        public bool Claimed => rewards != null && rewards.Count > 0;
    }

    [Serializable] public sealed class LoginCalendarLedger
    {
        public int monthKey, visits, streak;
        public long lastDay;
        public List<CalendarGift> gifts = new();
        public List<CalendarStreakPrize> streakPrizes = new();
        internal void EnsureLists()
        {
            gifts ??= new List<CalendarGift>();
            streakPrizes ??= new List<CalendarStreakPrize>();
        }
    }
}
