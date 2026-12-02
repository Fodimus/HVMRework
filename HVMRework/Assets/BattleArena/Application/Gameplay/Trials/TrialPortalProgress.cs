using System;
using System.Collections.Generic;
using BattleArena.Trials;
using BattleArena.Portals;
namespace BattleArena.Progression
{

    internal sealed class TrialPortalProgressComponent
    {

        readonly PlayerJourney core;
        internal TrialPortalProgressComponent(PlayerJourney core) => this.core = core;
        public TrialIslandProgress TrialRecord(int nodeId) => core.trialIslands?.Find(r => r.islandId == nodeId);
    }

    internal sealed class TrialPortalProgress
    {

        readonly CampaignProgress core;
        internal TrialPortalProgress(CampaignProgress core) => this.core = core;
        public long TrialDay => IslandRules.DayAt(core.UnixNow);
        public bool CanEnterTrial(PlayerJourney p,int id)
        {
            if (!TrialPortalCatalog.Load().TryGetStage(id,out _,out _)) return false;
            var (island,stage)=IslandRules.Get(id);
            return IslandJourney.IslandEntryRequirement(p,island,stage,TrialDay)==null;
        }

        public static int TrialRewardDue(PlayerJourney p,int islandId,int tier,long day)
        {
            var record = p.TrialPortalProgressComponent.TrialRecord(islandId);
            if (record == null || record.rewardDay < day) return tier;
            return record.rewardDay == day ? Math.Max(0,tier-record.rewardedTier) : 0;
        }

        public StageAttempt EnterTrial(int id) => core.IslandJourney.StartIsland(id,StageAttemptKind.TrialPortal);

        public int FinishTrial(int id,string token,bool won)
        {
            if (!TrialPortalCatalog.Load().TryGetStage(id,out var island,out var stage))
                throw new InvalidOperationException("Неизвестное испытание.");
            int quantity = 0;
            var receipt=new IslandReceipt();
            core.Profile = core.store.Change(p =>
            {
                if (!CampaignProgress.Pending(p) || p.attempt.Kind != StageAttemptKind.TrialPortal || p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Эта попытка испытания закрыта.");
                if (won)
                {
                    long day = p.attempt.trialDay;
                    var (rule,tier)=IslandRules.Get(id);
                    var record = p.TrialPortalProgressComponent.TrialRecord(island.NodeId);
                    if (record == null)
                    {
                        p.trialIslands ??= new List<TrialIslandProgress>();
                        p.trialIslands.Add(record = new TrialIslandProgress {islandId=island.NodeId});
                    }
                    if (p.attempt.islandRulesVersion==0)
                    {
                        int oldTier=(id-island.NodeId)/1000+1;
                        quantity=TrialRewardDue(p,island.NodeId,oldTier,day);
                        int item=island.NodeId==20003 ? 105 : island.NodeId==20004 ? 107 : 101;
                        if (quantity>0)
                        {
                            p.AddItem(item,quantity);
                            receipt.Items.Add(new ItemQuantity{id=item,count=quantity});
                            record.rewardDay=day;
                            record.rewardedTier=oldTier;
                        }
                        record.bestTier=Math.Max(record.bestTier,oldTier);
                    }
                    else
                    {
                        quantity=core.IslandJourney.AwardIsland(p,rule,tier,receipt,day);
                        record.rewardDay=day;
                        record.rewardedTier=tier.Tier;
                        record.bestTier=p.IslandJourneyComponent.IslandVisit(rule,day).bestTier;
                    }
                    record.victories = checked(record.victories+1);
                    if (p.attempt.islandRulesVersion==0) p.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, island.QuestId, expectedDay:day);
                }
                p.attempt=null;
            });
            core.IslandJourney.LastIslandReceipt=receipt;
            return quantity;
        }
    }
}
