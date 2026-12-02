using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Portals;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena.Progression
{

    public sealed partial class PlayerJourney
    {
        public List<PortalIslandProgress> portalIslands;
    }

    public sealed partial class CampaignProgress
    {
        public long PortalDay => IslandRules.DayAt(UnixNow);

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
                        p.RecordDailyQuestEvent(CurrentQuestDay, island.QuestId,expectedDay:p.attempt.portalDay);
                    }
                    else AwardIsland(p,island,stage,receipt,p.attempt.portalDay);
                }
                p.attempt = null;
            });
            LastIslandReceipt=receipt;
        }
    }
}
