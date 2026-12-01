using System;
using System.Collections.Generic;
using BattleArena.Trials;
using BattleArena.Portals;

namespace BattleArena.Progression
{
    [Serializable] public sealed class TrialIslandProgress
    {
        public int islandId, bestTier, victories, rewardedTier;
        public long rewardDay;
    }

    public sealed partial class PlayerJourney
    {
        public List<TrialIslandProgress> trialIslands;
        public TrialIslandProgress TrialRecord(int nodeId) => trialIslands?.Find(r => r.islandId == nodeId);
    }

    public sealed partial class CampaignProgress
    {
        public static long TrialDay => IslandRules.Today;
        public static bool CanEnterTrial(PlayerJourney p,int id)
        {
            if (!TrialPortalCatalog.Load().TryGetStage(id,out _,out _)) return false;
            var (island,stage)=IslandRules.Get(id);
            return IslandEntryRequirement(p,island,stage,TrialDay)==null;
        }

        public static int TrialRewardDue(PlayerJourney p,int islandId,int tier,long day)
        {
            var record = p.TrialRecord(islandId);
            if (record == null || record.rewardDay < day) return tier;
            return record.rewardDay == day ? Math.Max(0,tier-record.rewardedTier) : 0;
        }

        public StageAttempt EnterTrial(int id) => StartIsland(id,StageAttemptKind.TrialPortal);

        public int FinishTrial(int id,string token,bool won)
        {
            if (!TrialPortalCatalog.Load().TryGetStage(id,out var island,out var stage))
                throw new InvalidOperationException("Неизвестное испытание.");
            int quantity = 0;
            var receipt=new IslandReceipt();
            Profile = store.Change(p =>
            {
                if (!Pending(p) || p.attempt.Kind != StageAttemptKind.TrialPortal || p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Эта попытка испытания закрыта.");
                if (won)
                {
                    long day = p.attempt.trialDay;
                    var (rule,tier)=IslandRules.Get(id);
                    var record = p.TrialRecord(island.NodeId);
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
                        quantity=AwardIsland(p,rule,tier,receipt,day);
                        record.rewardDay=day;
                        record.rewardedTier=tier.Tier;
                        record.bestTier=p.IslandVisit(rule,day).bestTier;
                    }
                    record.victories = checked(record.victories+1);
                    if (p.attempt.islandRulesVersion==0) p.RecordDailyQuestEvent(island.QuestId, expectedDay:day);
                }
                p.attempt=null;
            });
            LastIslandReceipt=receipt;
            return quantity;
        }
    }
}
