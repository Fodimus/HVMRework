using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;
using BattleArena.Portals;
namespace BattleArena.Progression
{

    internal sealed class IslandJourneyComponent
    {

        readonly PlayerJourney core;
        internal IslandJourneyComponent(PlayerJourney core) => this.core = core;
        public IslandVisitRecord IslandVisit(IslandRule island,long day)
        {
            var existing=core.islandVisits?.Find(i=>i.islandId==island.Id);
            if (existing!=null) return existing;
            var oldTrial=core.TrialPortalProgressComponent.TrialRecord(island.Id);
            var oldPortal=core.portalIslands?.Find(i=>i.islandId==island.Id);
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

    internal sealed class IslandJourney
    {

        readonly CampaignProgress core;
        internal IslandJourney(CampaignProgress core) => this.core = core;
        public IslandReceipt LastIslandReceipt {get;internal set;}
        public static int IslandAttemptsLeft(PlayerJourney p,IslandRule i,long day)
        {
            var visit=p.IslandJourneyComponent.IslandVisit(i,day);
            if (visit.attemptDay>day) return 0;
            return Math.Max(0,i.Limit-(visit.attemptDay==day?visit.attempts:0));
        }
        public static string IslandEntryRequirement(PlayerJourney p,IslandRule i,IslandStageRule s,long day)
        {
            if (p.teamLevel<s.RequiredLevel) return $"Требуется уровень команды {s.RequiredLevel}.";
            if (!i.IsActive(day)) return "Дни открытия: "+i.Schedule+".";
            if (p.IslandJourneyComponent.IslandVisit(i,day).bestTier+1<s.Tier) return $"Сначала пройдите ступень {s.Tier-1}.";
            if (IslandAttemptsLeft(p,i,day)==0) return "Попытки на сегодня закончились.";
            return null;
        }
        internal StageAttempt StartIsland(int id,StageAttemptKind kind)
        {
            var (island,stage)=IslandRules.Get(id);
            if ((island.Id<20003)!=(kind==StageAttemptKind.TimePortal)) throw new InvalidOperationException("Другой портал.");
            core.Profile=core.store.Change(p=>
            {
                if (CampaignProgress.Pending(p))
                {
                    if (p.attempt.stageId==id && p.attempt.Kind==kind) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                long day=IslandRules.DayAt(core.UnixNow);
                string requirement=IslandEntryRequirement(p,island,stage,day);
                if (requirement!=null || p.team.Length==0) throw new InvalidOperationException(requirement??"Выберите отряд.");
                var visits=p.islandVisits??=new List<IslandVisitRecord>();
                var visit=visits.Find(v=>v.islandId==island.Id);
                if (visit==null) {visit=p.IslandJourneyComponent.IslandVisit(island,day);visits.Add(visit);}
                if (visit.attemptDay!=day) {visit.attemptDay=day;visit.attempts=0;}
                visit.attempts=checked(visit.attempts+1);
                p.attempt=new StageAttempt{stageId=id,kind=kind,team=(int[])p.team.Clone(),token=Guid.NewGuid().ToString("N"),
                    islandRulesVersion=1,trialDay=kind==StageAttemptKind.TrialPortal?day:0,portalDay=kind==StageAttemptKind.TimePortal?day:0};
            });
            return core.Profile.attempt;
        }
        internal int AwardIsland(PlayerJourney p,IslandRule island,IslandStageRule stage,IslandReceipt receipt,long day)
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
            core.GrantTeamExperience(p,stage.TeamXp);
            if (!core.campaign.TryGetTeamLevel(p.teamLevel,out var level)) throw new InvalidOperationException("Неизвестный уровень команды.");
            receipt.HeroExperienceEach=stage.HeroXp/p.attempt.team.Length;
            foreach (int id in p.attempt.team) p.Hero(id).GainExperience(receipt.HeroExperienceEach,core.heroThresholds,level.MaxHeroLevel);
            p.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, island.QuestId,expectedDay:day);
            return total;
        }
    }
}
