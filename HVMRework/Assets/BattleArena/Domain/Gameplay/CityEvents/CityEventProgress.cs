using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.BossRaids;
namespace BattleArena.Progression
{
    [Serializable] public sealed class MailReceipt { public int id; public long day; }
    [Serializable] public sealed class EventCurrency { public int type; public long amount; }
    [Serializable] public sealed class ValorChestReceipt
    {
        public int node;
        public List<BossRaidChestReward> rewards;
    }
    [Serializable] public sealed class ValorJournal
    {
        public int season, points;
        public List<int> collected=new List<int>();
        public List<ValorChestReceipt> chests;
    }
}
