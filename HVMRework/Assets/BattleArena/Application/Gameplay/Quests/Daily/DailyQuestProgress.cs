using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Quests;
namespace BattleArena.Progression
{

    internal sealed class DailyQuestProgressComponent
    {

        readonly PlayerJourney core;
        internal DailyQuestProgressComponent(PlayerJourney core) => this.core = core;

        internal void RecordDailyStageVictory(Campaign.CampaignStage stage, long day)
        {
            RecordDailyQuestEvent(day, DailyQuestCatalog.CampaignWins);
            if (stage.Level == 2) RecordDailyQuestEvent(day, DailyQuestCatalog.HardWins);
            if (stage.Level == 3) RecordDailyQuestEvent(day, DailyQuestCatalog.ExpertWins);
        }

        internal void RecordDailyQuestEvent(long day, int id, string matchId = null, long? expectedDay = null)
        {
            var quest = DailyQuestCatalog.Get(id);
            if (!quest.Available(core.teamLevel) || !quest.IsActive(day) || expectedDay.HasValue && expectedDay != day ||
                core.dailyQuests != null && day < core.dailyQuests.utcDay) return;
            if (!core.DailyChestProgressComponent.EnsureDailyChestDay(day)) return;
            if (core.dailyQuests == null || day > core.dailyQuests.utcDay) core.dailyQuests = new DailyQuestLedger { utcDay = day };
            if (core.dailyQuests.Progress(id) >= quest.Target) return;
            if (matchId != null)
            {
                var matches = core.dailyQuests.arenaMatches ??= new List<string>();
                if (matches.Contains(matchId)) return;
                matches.Add(matchId);
            }
            switch (id)
            {
                case DailyQuestCatalog.CampaignWins: core.dailyQuests.campaignWins++; break;
                case DailyQuestCatalog.DungeonBattles: core.dailyQuests.dungeonBattles++; break;
                case DailyQuestCatalog.SkillPurchases: core.dailyQuests.skillPurchases++; break;
                case DailyQuestCatalog.ArenaBattles: core.dailyQuests.arenaBattles++; break;
                case DailyQuestCatalog.ArenaChests: core.dailyQuests.openedArenaChests++; break;
                case DailyQuestCatalog.HardWins: core.dailyQuests.hardWins++; break;
                case DailyQuestCatalog.ExpertWins: core.dailyQuests.expertWins++; break;
                case DailyQuestCatalog.EnchantEquipment: core.dailyQuests.enchantedEquipment++; break;
                case DailyQuestCatalog.WorkshopChests: core.dailyQuests.openedWorkshopChests++; break;
                default:
                    if (quest.IslandId != 0 || quest.GuardianId != 0) (core.dailyQuests.completedTrials ??= new List<int>()).Add(id);
                    break;
            }
        }
    }

    public sealed class DailyQuestStatus
    {
        public readonly DailyQuestDefinition Quest;
        public readonly DailyQuestAward Award;
        public readonly int Progress;
        public readonly bool Claimed, Claimable;
        public readonly bool Available;
        public readonly string Requirement;

        internal DailyQuestStatus(PlayerJourney player, DailyQuestDefinition quest, long day)
        {
            Quest = quest;
            var ledger = player.dailyQuests;
            if (ledger != null && ledger.utcDay == day)
            {
                Progress = Math.Max(0, Math.Min(ledger.Progress(quest.Id), quest.Target));
                Claimed = ledger.claimed?.Contains(quest.Id) == true;
            }
            Available = quest.Available(player.teamLevel) && quest.IsActive(day);
            if (Available && quest.IslandId!=0 && Progress==0)
            {
                // Pre-journal island saves retain a dated victory independently of the new quest ledger.
                var portal = player.portalIslands?.Find(r => r.islandId == quest.IslandId);
                var trial = player.TrialPortalProgressComponent.TrialRecord(quest.IslandId);
                if (portal?.rewardDay == day && portal.winsToday > 0 || trial?.rewardDay == day && trial.rewardedTier > 0)
                    Progress = 1;
            }
            // Claims saved before level-based payouts always used the first reward bracket.
            int level = Claimed ? ledger.claimLevels?.Find(r => r.questId == quest.Id)?.teamLevel ?? 1 : player.teamLevel;
            Award = quest.AwardAt(Math.Max(1,level));
            if (!Available) Requirement = quest.Unlock == "island_items" ?
                $"Портал времени откроется на {Portals.TimePortalCatalog.Load().RequiredTeamLevel}-м уровне команды." :
                quest.IslandId == 0 ? "Сначала откройте Арену." : "Сначала откройте Портал испытаний.";
            else if (Claimed) Requirement = "Награда получена";
            else if (ledger != null && day < ledger.utcDay) Requirement = "Проверьте текущую дату.";
            else if (Progress < quest.Target) Requirement = $"{quest.Description} · {Progress}/{quest.Target}";
            else if (CampaignProgress.Pending(player)) Requirement = "Завершите текущий бой, чтобы получить награду.";
            else { Claimable = true; Requirement = $"{quest.Description} · {Progress}/{quest.Target}"; }
        }
    }

    internal sealed class DailyQuestProgress
    {

        readonly CampaignProgress core;
        internal DailyQuestProgress(CampaignProgress core) => this.core = core;
        public long CurrentQuestDay => Portals.IslandRules.DayAt(core.UnixNow);

        public DailyQuestStatus[] GetDailyQuests(out long utcDay)
        {
            long day = CurrentQuestDay;
            core.DailyChestProgress.LoadDailyChestDay(day);
            utcDay = day;
            return DailyQuestCatalog.All.Where(q => q.IsActive(day) && (q.ShowLocked || q.Available(core.Profile.teamLevel)))
                .Select(q => new DailyQuestStatus(core.Profile, q, day)).ToArray();
        }

        public void RecordConfirmedArenaMatch(string matchId, string mode, string status, string reason, long finishedAtUnixSeconds)
        {
            long finishedDay = finishedAtUnixSeconds / 86400;
            if ((mode != "unrated" && mode != "ranked") || status != "finished" || reason != "consensus" && reason != "forfeit" ||
                !Guid.TryParse(matchId, out var id) || finishedAtUnixSeconds <= 0 || finishedDay != CurrentQuestDay) return;
            string receipt = mode + "/" + id.ToString("N");
            if (core.Profile.dailyQuests?.utcDay == finishedDay && core.Profile.dailyQuests.arenaMatches?.Contains(receipt) == true) return;
            core.Profile = core.store.Change(p => p.DailyQuestProgressComponent.RecordDailyQuestEvent(CurrentQuestDay, DailyQuestCatalog.ArenaBattles, receipt, finishedDay));
        }

        public DailyQuestStatus ClaimDailyQuest(int id, long expectedUtcDay)
        {
            var quest = DailyQuestCatalog.Get(id);
            DailyQuestStatus receipt = null;
            core.Profile = core.store.Change(p =>
            {
                long day = CurrentQuestDay;
                if (expectedUtcDay != day || !p.DailyChestProgressComponent.EnsureDailyChestDay(day))
                    throw new InvalidOperationException("Начались новые сутки. Проверьте ежедневные задания.");
                receipt = new DailyQuestStatus(p, quest, day);
                if (receipt.Claimed) return;
                if (!receipt.Claimable) throw new InvalidOperationException(receipt.Requirement);
                if (quest.IslandId!=0) p.DailyQuestProgressComponent.RecordDailyQuestEvent(CurrentQuestDay, id,expectedDay:day);
                int awardLevel = p.teamLevel;
                p.CityEventProgressComponent.CreditQuestValor(id,awardLevel,core.CityEventProgress.CityEventNow.ToUnixTimeSeconds());
                p.coins = checked(p.coins + receipt.Award.Gold);
                core.GrantTeamExperience(p, receipt.Award.TeamExperience);
                (p.dailyQuests.claimed ??= new List<int>()).Add(id);
                (p.dailyQuests.claimLevels ??= new List<DailyClaimLevel>()).Add(new DailyClaimLevel{questId=id,teamLevel=awardLevel});
                receipt = new DailyQuestStatus(p, quest, day);
            });
            return receipt;
        }
    }
}
