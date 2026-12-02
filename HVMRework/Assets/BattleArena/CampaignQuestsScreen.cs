using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;
using BattleArena.Quests;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignQuestsScreen
    {

        readonly CampaignScene core;
        internal CampaignQuestsScreen(CampaignScene core) => this.core = core;
        internal bool dailyQuestTab, returnToDailyAfterReward;
        internal long dailyJournalDay;
        internal string dailyQuestReceipt;
        internal bool guardianFromDailyQuest;
        internal CampaignScreen? dungeonQuestOrigin;

        internal void OpenQuestDungeon(CampaignScreen origin)
        {
            if (Progression.CampaignProgress.Pending(core.progress.Profile) ||
                core.progress.Profile.teamLevel < Dungeon.DungeonCatalog.Load().RequiredTeamLevel) return;
            dungeonQuestOrigin=origin;
            core.CampaignDungeon.ShowDungeon();
        }

        internal void ReturnFromDungeonHub()
        {
            var origin=dungeonQuestOrigin;
            dungeonQuestOrigin=null;
            if (origin==CampaignScreen.Quests) ShowDailyQuests("",core.view.QuestView.LastQuestPosition);
            else if (origin==CampaignScreen.IntroQuests) core.CampaignIntroQuests.ShowIntroQuests(core.CampaignIntroQuests.introGroup);
            else core.CampaignNavigation.ShowCity();
        }

        internal void ShowQuests() => ShowQuests("",1f);

        internal void ShowQuests(string message, float scrollPosition)
        {
            dailyQuestTab = false;
            core.current = CampaignScreen.Quests;
            var cards = core.progress.CampaignQuestProgress.GetCampaignQuests().Select(q => new QuestCard
            {
                Id=q.Id, Title=q.Title, Requirement=q.Claimable?q.Description:q.RequirementText, Reward=q.RewardText,
                Claimable=q.Claimable, Claimed=q.Claimed
            }).ToArray();
            core.view.QuestView.ShowQuests(core.CampaignFlow.ProfileText(),cards,message,scrollPosition,core.progress.Profile.gems);
        }

        internal void SelectQuestTab(bool daily)
        {
            if (core.current != CampaignScreen.Quests) return;
            if (daily) ShowDailyQuests(""); else ShowQuests();
        }

        internal void ShowDailyQuests(string notice, float scrollPosition = 1f)
        {
            core.current = CampaignScreen.Quests;
            dailyQuestTab = true;
            var cards = core.progress.DailyQuestProgress.GetDailyQuests(out dailyJournalDay).Select(status => new QuestCard
            {
                Id=status.Quest.Id, Title=status.Quest.Title, Requirement=status.Requirement,
                Reward=status.Award.Text,
                Claimed=status.Claimed, Claimable=status.Claimable, Locked=!status.Available,
                TrialIslandId=status.Available && status.Progress < status.Quest.Target ? status.Quest.IslandId : 0,
                CanVisitObjective=status.Available && !status.Claimed && !status.Claimable &&
                    (status.Quest.GuardianId != 0 || status.Quest.Id is DailyQuestCatalog.ArenaChests or DailyQuestCatalog.EnchantEquipment
                        or DailyQuestCatalog.DungeonBattles or DailyQuestCatalog.WorkshopChests or DailyQuestCatalog.HardWins or DailyQuestCatalog.ExpertWins),
                CanVisitArena=status.Quest.Id == Quests.DailyQuestCatalog.ArenaBattles && !status.Claimed && !status.Claimable
            }).ToArray();
            var board = core.progress.DailyChestProgress.GetDailyChestBoard();
            core.view.QuestView.ShowQuests(core.CampaignFlow.ProfileText(),cards,notice,scrollPosition,core.progress.Profile.gems,true,dailyJournalDay,board);
        }

        internal void VisitDailyObjective(int id)
        {
            if (core.current != CampaignScreen.Quests || !dailyQuestTab) return;
            if (dailyJournalDay != core.progress.DailyQuestProgress.CurrentQuestDay) { ShowDailyQuests(""); return; }
            if (Progression.CampaignProgress.Pending(core.progress.Profile)) { ShowDailyQuests("Сначала завершите текущий бой.",core.view.QuestView.LastQuestPosition); return; }
            if (id == DailyQuestCatalog.DungeonBattles) { OpenQuestDungeon(CampaignScreen.Quests); return; }
            if (id == DailyQuestCatalog.EnchantEquipment) { core.CampaignEnchanting.OpenEnchanting(CampaignScreen.Quests); return; }
            if (id == DailyQuestCatalog.WorkshopChests) { core.CampaignWorkshop.OpenWorkshop(true).Forget(); return; }
            var quest = DailyQuestCatalog.Get(id);
            if (quest.GuardianId != 0)
            {
                guardianFromDailyQuest = true;
                core.CampaignGuardians.selectedGuardian = quest.GuardianId;
                core.CampaignGuardians.ShowGuardianIsland();
                return;
            }
            if (id == DailyQuestCatalog.ArenaChests)
            {
                core.CampaignTournament.tournamentOpen = false;
                if (core.CampaignArena.arenaGuest != null && core.CampaignArena.OnlineClient.HasIdentity) core.CampaignArenaChests.OpenArenaChests();
                else core.CampaignArena.OpenArena();
                return;
            }
            int difficulty = id == DailyQuestCatalog.HardWins ? 2 : 3;
            int chapter = core.campaign.Stages.Where(s=>s.Level == difficulty && core.progress.IsUnlocked(s))
                .OrderByDescending(s=>s.ChapterId == core.CampaignNavigation.SavedChapter).Select(s=>s.ChapterId).FirstOrDefault();
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,chapter == 0 ? 1 : chapter,difficulty);
            core.CampaignFlow.ShowCampaign();
        }

        internal void OpenDailyChest(int slot,long day)
        {
            if (core.current != CampaignScreen.Quests || !dailyQuestTab) return;
            try
            {
                var receipt = core.progress.DailyChestProgress.ClaimDailyChest(slot,day);
                core.current = CampaignScreen.DailyChestLoot;
                core.view.BossRaidView.ShowDailyChestLoot(core.CampaignFlow.ProfileText(),receipt.chestId,core.progress.Profile.gems,core.CampaignBossRaid.ChestLootRows(receipt.rewards),
                    () => ShowDailyQuests("",core.view.QuestView.LastQuestPosition));
            }
            catch (InvalidOperationException e) { ShowDailyQuests(e.Message,core.view.QuestView.LastQuestPosition); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void ClaimDailyReward(int id,long expectedDay)
        {
            if (core.current != CampaignScreen.Quests || !dailyQuestTab) return;
            try
            {
                int previousLevel = core.progress.Profile.teamLevel;
                var receipt = core.progress.DailyQuestProgress.ClaimDailyQuest(id,expectedDay);
                dailyQuestReceipt = "Получено · " + receipt.Award.Text;
                if (core.progress.Profile.teamLevel > previousLevel && core.progress.TeamLevelRewards.GetPendingTeamReward() is { } reward)
                {
                    returnToDailyAfterReward = true;
                    ShowTeamReward(reward);
                }
                else ShowDailyQuests(dailyQuestReceipt,core.view.QuestView.LastQuestPosition);
            }
            catch (InvalidOperationException e) { ShowDailyQuests(e.Message); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal void ClaimQuest(int id)
        {
            if(core.current != CampaignScreen.Quests || dailyQuestTab) return;
            try
            {
                var claimed = core.progress.CampaignQuestProgress.ClaimCampaignQuest(id);
                if (id==40001 && OpenEarnedReward()) return;
                ShowQuests("Получено · " + claimed.RewardText, core.view.QuestView.LastQuestPosition);
            }
            catch (InvalidOperationException e) { ShowQuests(e.Message, core.view.QuestView.LastQuestPosition); }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }

        internal bool OpenEarnedReward()
        {
            var profile=core.progress.Profile;
            if (profile.completedStages.Contains(4) && profile.claimedCampaignQuests?.Contains(40001)!=true &&
                core.progress.CampaignQuestProgress.GetCampaignQuests().Any(q=>q.Id==40001 && q.Claimable))
            {
                ShowQuests();
                return true;
            }
            var reward=core.progress.TeamLevelRewards.GetPendingTeamReward();
            if (reward!=null)
            {
                ShowTeamReward(reward);
                return true;
            }
            if (profile.Hero(4)==null && profile.claimedCampaignQuests?.Contains(40001)==true &&
                profile.GetItemCount(127)>=10)
            {
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Collection, core.CampaignNavigation.ReturnToMap);
                core.CampaignCollection.collectionFilter="";
                core.view.CollectionRosterView.ResetRosterPosition();
                core.CampaignCollection.ShowHeroRoster();
                return true;
            }
            return false;
        }

        internal void ShowTeamReward(Progression.TeamLevelRewardView reward)
        {
            core.current=CampaignScreen.TeamReward;
            core.campaign.TryGetTeamLevel(reward.SourceLevel,out var oldLevel);
            core.campaign.TryGetTeamLevel(reward.Level,out var newLevel);
            core.view.QuestView.ShowTeamReward(core.CampaignFlow.ProfileText(),reward.Level,oldLevel.MaxHeroLevel,newLevel.MaxHeroLevel,
                oldLevel.MaxEnergy,newLevel.MaxEnergy,reward.RewardText);
        }

        internal void AcceptTeamReward(int expectedLevel)
        {
            if(core.current!=CampaignScreen.TeamReward) return;
            try
            {
                core.progress.TeamLevelRewards.ClaimTeamLevelReward(expectedLevel);
                if (core.CampaignAutoBattleComponent.ReturnFromRaidLevelReward()) return;
                if (core.CampaignItemSourceScreen.sourceBattleStage != 0)
                {
                    if (core.progress.TeamLevelRewards.GetPendingTeamReward() is { } remaining) ShowTeamReward(remaining);
                    else core.CampaignItemSourceScreen.ShowItemSources();
                    return;
                }
                if(core.CampaignIntroQuests.returnToIntroAfterReward)
                {
                    if(core.progress.TeamLevelRewards.GetPendingTeamReward() is { } next) { ShowTeamReward(next); return; }
                    core.CampaignIntroQuests.returnToIntroAfterReward=false;
                    core.CampaignIntroQuests.ShowIntroQuests(core.CampaignIntroQuests.introGroup,core.CampaignIntroQuests.introNotice);
                    return;
                }
                if(returnToDailyAfterReward)
                {
                    if(core.progress.TeamLevelRewards.GetPendingTeamReward() is { } next) { ShowTeamReward(next); return; }
                    returnToDailyAfterReward=false;
                    ShowDailyQuests(dailyQuestReceipt);
                    return;
                }
                if(!OpenEarnedReward()) core.CampaignNavigation.ReturnToMap();
            }
            catch(Exception failure) { core.CampaignFlow.ShowError(failure); }
        }
    }
}
