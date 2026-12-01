using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Portals;
using UnityEngine;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class PortalIslandProgress
    {
        public int islandId, winsToday, totalWins;
        public long rewardDay;
    }

    public sealed partial class PlayerJourney
    {
        public List<PortalIslandProgress> portalIslands;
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
                var asset = Resources.Load<TextAsset>("BattleArena/TimePortalEconomy");
                if (!asset) throw new InvalidOperationException("Не найдены параметры наград Портала времени.");
                var data = JsonUtility.FromJson<PortalEconomy>(asset.text);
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

    public sealed partial class CampaignProgress
    {
        public static long PortalDay => IslandRules.Today;

        public static int RemainingPortalWins(PlayerJourney p,PortalRewardRule rule,long day) =>
            IslandAttemptsLeft(p,IslandRules.Get(rule.IslandId).island,day);

        public StageAttempt EnterTimePortal(int id) => StartIsland(id,StageAttemptKind.TimePortal);

        public void FinishTimePortal(int id, string token, bool victory)
        {
            var (island,stage)=IslandRules.Get(id);
            var receipt=new IslandReceipt();
            Profile = store.Change(p =>
            {
                if (!Pending(p) || p.attempt.Kind != StageAttemptKind.TimePortal || p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Эта попытка уже закрыта.");
                if (victory)
                {
                    p.portalIslands ??= new List<PortalIslandProgress>();
                    var ledger = p.portalIslands.Find(row => row.islandId == island.Id);
                    if (ledger == null)
                    {
                        ledger = new PortalIslandProgress { islandId = island.Id };
                        p.portalIslands.Add(ledger);
                    }
                    if (ledger.rewardDay != p.attempt.portalDay)
                    {
                        ledger.rewardDay = p.attempt.portalDay;
                        ledger.winsToday = 0;
                    }
                    ledger.winsToday = checked(ledger.winsToday + 1);
                    ledger.totalWins = checked(ledger.totalWins + 1);
                    if (p.attempt.islandRulesVersion==0)
                    {
                        var legacy=PortalEconomy.For(id);
                        p.AddItem(legacy.ItemId,legacy.Quantity);
                        receipt.Items.Add(new ItemQuantity{id=legacy.ItemId,count=legacy.Quantity});
                        p.RecordDailyQuestEvent(island.QuestId,expectedDay:p.attempt.portalDay);
                    }
                    else AwardIsland(p,island,stage,receipt,p.attempt.portalDay);
                }
                p.attempt = null;
            });
            LastIslandReceipt=receipt;
        }
    }
}
