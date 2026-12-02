using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Portals;
using BattleArena.Tables;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class PortalIslandProgress
    {
        public int islandId, winsToday, totalWins;
        public long rewardDay;
    }

    // Economy parameters of the Unity version. The original battle waves live in TimePortalCatalog.
    [Serializable]
    public sealed class PortalRewardRule
    {
        public int IslandId, ItemId, Quantity, DailyWins;
    }

    [Serializable]
    public sealed class PortalEconomy
    {
        public PortalRewardRule[] Islands;
        static PortalEconomy instance;
        public static PortalRewardRule For(int islandId)
        {
            if (instance == null)
            {
                var data = GameData.Read<PortalEconomy>("BattleArena/TimePortalEconomy");
                foreach (var island in TimePortalCatalog.Load().Stages)
                {
                    var rule = data.Islands.Single(x => x.IslandId == island.Battle.Id);
                    if (rule.Quantity < 1 || rule.DailyWins < 1 || !Items.ItemCatalog.Load().TryGetItem(rule.ItemId, out _))
                        throw new InvalidOperationException("Неверная награда острова " + island.Battle.Id);
                }
                instance = data;
            }
            return instance.Islands.Single(x => x.IslandId == islandId);
        }
    }
}
