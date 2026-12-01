using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Quests;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class DailyClaimLevel
    {
        public int questId, teamLevel;
    }

    [Serializable]
    public sealed class DailyQuestLedger
    {
        public long utcDay;
        public int campaignWins, skillPurchases, arenaBattles, dungeonBattles;
        public int hardWins, expertWins, openedArenaChests, openedWorkshopChests, enchantedEquipment;
        public List<int> claimed = new List<int>();
        public List<string> arenaMatches;
        public List<int> completedTrials;
        public List<DailyClaimLevel> claimLevels;

        public int Progress(int id) => id switch
        {
            DailyQuestCatalog.CampaignWins => campaignWins,
            DailyQuestCatalog.DungeonBattles => dungeonBattles,
            DailyQuestCatalog.SkillPurchases => skillPurchases,
            DailyQuestCatalog.ArenaBattles => arenaBattles,
            DailyQuestCatalog.ArenaChests => openedArenaChests,
            DailyQuestCatalog.HardWins => hardWins,
            DailyQuestCatalog.ExpertWins => expertWins,
            DailyQuestCatalog.EnchantEquipment => enchantedEquipment,
            DailyQuestCatalog.WorkshopChests => openedWorkshopChests,
            _ => completedTrials?.Contains(id) == true ? 1 : 0
        };
    }

    public sealed partial class PlayerJourney
    {
        public DailyQuestLedger dailyQuests;

        internal void RecordDailyStageVictory(Campaign.CampaignStage stage)
        {
            RecordDailyQuestEvent(DailyQuestCatalog.CampaignWins);
            if (stage.Level == 2) RecordDailyQuestEvent(DailyQuestCatalog.HardWins);
            if (stage.Level == 3) RecordDailyQuestEvent(DailyQuestCatalog.ExpertWins);
        }

        internal void RecordDailyQuestEvent(int id, string matchId = null, long? expectedDay = null)
        {
            long day = CampaignProgress.CurrentQuestDay;
            var quest = DailyQuestCatalog.Get(id);
            if (!quest.Available(teamLevel) || !quest.IsActive(day) || expectedDay.HasValue && expectedDay != day ||
                dailyQuests != null && day < dailyQuests.utcDay) return;
            if (!EnsureDailyChestDay(day)) return;
            if (dailyQuests == null || day > dailyQuests.utcDay) dailyQuests = new DailyQuestLedger { utcDay = day };
            if (dailyQuests.Progress(id) >= quest.Target) return;
            if (matchId != null)
            {
                var matches = dailyQuests.arenaMatches ??= new List<string>();
                if (matches.Contains(matchId)) return;
                matches.Add(matchId);
            }
            switch (id)
            {
                case DailyQuestCatalog.CampaignWins: dailyQuests.campaignWins++; break;
                case DailyQuestCatalog.DungeonBattles: dailyQuests.dungeonBattles++; break;
                case DailyQuestCatalog.SkillPurchases: dailyQuests.skillPurchases++; break;
                case DailyQuestCatalog.ArenaBattles: dailyQuests.arenaBattles++; break;
                case DailyQuestCatalog.ArenaChests: dailyQuests.openedArenaChests++; break;
                case DailyQuestCatalog.HardWins: dailyQuests.hardWins++; break;
                case DailyQuestCatalog.ExpertWins: dailyQuests.expertWins++; break;
                case DailyQuestCatalog.EnchantEquipment: dailyQuests.enchantedEquipment++; break;
                case DailyQuestCatalog.WorkshopChests: dailyQuests.openedWorkshopChests++; break;
                default:
                    if (quest.IslandId != 0 || quest.GuardianId != 0) (dailyQuests.completedTrials ??= new List<int>()).Add(id);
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
                var trial = player.TrialRecord(quest.IslandId);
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

    public sealed partial class CampaignProgress
    {
        public static long CurrentQuestDay => Portals.IslandRules.Today;

        public DailyQuestStatus[] GetDailyQuests(out long utcDay)
        {
            long day = CurrentQuestDay;
            LoadDailyChestDay(day);
            utcDay = day;
            return DailyQuestCatalog.All.Where(q => q.IsActive(day) && (q.ShowLocked || q.Available(Profile.teamLevel)))
                .Select(q => new DailyQuestStatus(Profile, q, day)).ToArray();
        }

        public void RecordConfirmedArenaMatch(string matchId, string mode, string status, string reason, long finishedAtUnixSeconds)
        {
            long finishedDay = finishedAtUnixSeconds / 86400;
            if ((mode != "unrated" && mode != "ranked") || status != "finished" || reason != "consensus" && reason != "forfeit" ||
                !Guid.TryParse(matchId, out var id) || finishedAtUnixSeconds <= 0 || finishedDay != CurrentQuestDay) return;
            string receipt = mode + "/" + id.ToString("N");
            if (Profile.dailyQuests?.utcDay == finishedDay && Profile.dailyQuests.arenaMatches?.Contains(receipt) == true) return;
            Profile = store.Change(p => p.RecordDailyQuestEvent(DailyQuestCatalog.ArenaBattles, receipt, finishedDay));
        }

        public DailyQuestStatus ClaimDailyQuest(int id, long expectedUtcDay)
        {
            var quest = DailyQuestCatalog.Get(id);
            DailyQuestStatus receipt = null;
            Profile = store.Change(p =>
            {
                long day = CurrentQuestDay;
                if (expectedUtcDay != day || !p.EnsureDailyChestDay(day))
                    throw new InvalidOperationException("Начались новые сутки. Проверьте ежедневные задания.");
                receipt = new DailyQuestStatus(p, quest, day);
                if (receipt.Claimed) return;
                if (!receipt.Claimable) throw new InvalidOperationException(receipt.Requirement);
                if (quest.IslandId!=0) p.RecordDailyQuestEvent(id,expectedDay:day);
                int awardLevel = p.teamLevel;
                p.CreditQuestValor(id,awardLevel,CityEventNow.ToUnixTimeSeconds());
                p.coins = checked(p.coins + receipt.Award.Gold);
                GrantTeamExperience(p, receipt.Award.TeamExperience);
                (p.dailyQuests.claimed ??= new List<int>()).Add(id);
                (p.dailyQuests.claimLevels ??= new List<DailyClaimLevel>()).Add(new DailyClaimLevel{questId=id,teamLevel=awardLevel});
                receipt = new DailyQuestStatus(p, quest, day);
            });
            return receipt;
        }
    }
}
