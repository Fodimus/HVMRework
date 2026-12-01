using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Portals;

namespace BattleArena.Progression
{
    [Serializable] public sealed class IslandVisitRecord
    {
        public int islandId, bestTier, attempts;
        public long attemptDay;
    }

    public sealed class IslandReceipt
    {
        public int TeamExperience, HeroExperienceEach;
        public readonly List<ItemQuantity> Items=new List<ItemQuantity>();
        public string Text => string.Join(" · ",Items.Select(e=>
            (ItemCatalog.Load().TryGetItem(e.id,out var item)?item.Name:$"№{e.id}")+" ×"+e.count));
    }

    public sealed partial class PlayerJourney
    {
        public List<IslandVisitRecord> islandVisits;
        public IslandVisitRecord IslandVisit(IslandRule island,long day)
        {
            var existing=islandVisits?.Find(i=>i.islandId==island.Id);
            if (existing!=null) return existing;
            var oldTrial=TrialRecord(island.Id);
            var oldPortal=portalIslands?.Find(i=>i.islandId==island.Id);
            int best=0;
            if (oldTrial?.bestTier>0)
            {
                int oldStageId=island.Id+1000*(Math.Min(8,oldTrial.bestTier)-1);
                best=IslandRules.Get(oldStageId).stage.Tier;
            }
            else if (oldPortal?.totalWins>0) best=1;
            int used=oldPortal?.rewardDay==day ? oldPortal.winsToday :
                oldTrial?.rewardDay==day && oldTrial.rewardedTier>0 ? 1 : 0;
            return new IslandVisitRecord{islandId=island.Id,bestTier=best,attemptDay=day,attempts=used};
        }
    }

    public sealed partial class CampaignProgress
    {
        public IslandReceipt LastIslandReceipt {get;private set;}
        public static int IslandAttemptsLeft(PlayerJourney p,IslandRule i,long day)
        {
            var visit=p.IslandVisit(i,day);
            if (visit.attemptDay>day) return 0;
            return Math.Max(0,i.Limit-(visit.attemptDay==day?visit.attempts:0));
        }
        public static string IslandEntryRequirement(PlayerJourney p,IslandRule i,IslandStageRule s,long day)
        {
            if (p.teamLevel<s.RequiredLevel) return $"Требуется уровень команды {s.RequiredLevel}.";
            if (!i.IsActive(day)) return "Дни открытия: "+i.Schedule+".";
            if (p.IslandVisit(i,day).bestTier+1<s.Tier) return $"Сначала пройдите ступень {s.Tier-1}.";
            if (IslandAttemptsLeft(p,i,day)==0) return "Попытки на сегодня закончились.";
            return null;
        }
        StageAttempt StartIsland(int id,StageAttemptKind kind)
        {
            var (island,stage)=IslandRules.Get(id);
            if ((island.Id<20003)!=(kind==StageAttemptKind.TimePortal)) throw new InvalidOperationException("Другой портал.");
            Profile=store.Change(p=>
            {
                if (Pending(p))
                {
                    if (p.attempt.stageId==id && p.attempt.Kind==kind) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                long day=IslandRules.Today;
                string requirement=IslandEntryRequirement(p,island,stage,day);
                if (requirement!=null || p.team.Length==0) throw new InvalidOperationException(requirement??"Выберите отряд.");
                var visits=p.islandVisits??=new List<IslandVisitRecord>();
                var visit=visits.Find(v=>v.islandId==island.Id);
                if (visit==null) {visit=p.IslandVisit(island,day);visits.Add(visit);}
                if (visit.attemptDay!=day) {visit.attemptDay=day;visit.attempts=0;}
                visit.attempts=checked(visit.attempts+1);
                p.attempt=new StageAttempt{stageId=id,kind=kind,team=(int[])p.team.Clone(),token=Guid.NewGuid().ToString("N"),
                    islandRulesVersion=1,trialDay=kind==StageAttemptKind.TrialPortal?day:0,portalDay=kind==StageAttemptKind.TimePortal?day:0};
            });
            return Profile.attempt;
        }
        int AwardIsland(PlayerJourney p,IslandRule island,IslandStageRule stage,IslandReceipt receipt,long day)
        {
            var visit=p.islandVisits.Find(v=>v.islandId==island.Id);
            visit.bestTier=Math.Max(visit.bestTier,stage.Tier);
            var random=new System.Random(new Guid(p.attempt.token).GetHashCode());
            int total=0;
            foreach (var drop in stage.Rewards)
            {
                int amount=drop.Min==drop.Max?drop.Min:random.Next(drop.Min,checked(drop.Max+1));
                total=checked(total+amount);
                p.AddItem(drop.ItemId,amount);
                receipt.Items.Add(new ItemQuantity{id=drop.ItemId,count=amount});
            }
            receipt.TeamExperience=stage.TeamXp;
            GrantTeamExperience(p,stage.TeamXp);
            if (!campaign.TryGetTeamLevel(p.teamLevel,out var level)) throw new InvalidOperationException("Неизвестный уровень команды.");
            receipt.HeroExperienceEach=stage.HeroXp/p.attempt.team.Length;
            foreach (int id in p.attempt.team) p.Hero(id).GainExperience(receipt.HeroExperienceEach,heroThresholds,level.MaxHeroLevel);
            p.RecordDailyQuestEvent(island.QuestId,expectedDay:day);
            return total;
        }
    }
}
