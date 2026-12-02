using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;
using BattleArena.Quests;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool dailyQuestTab, returnToDailyAfterReward;
        long dailyJournalDay;
        string dailyQuestReceipt;
        bool guardianFromDailyQuest;
        Screen? dungeonQuestOrigin;

        void OpenQuestDungeon(Screen origin)
        {
            if (Progression.CampaignProgress.Pending(progress.Profile) ||
                progress.Profile.teamLevel < Dungeon.DungeonCatalog.Load().RequiredTeamLevel) return;
            dungeonQuestOrigin=origin;
            ShowDungeon();
        }

        void ReturnFromDungeonHub()
        {
            var origin=dungeonQuestOrigin;
            dungeonQuestOrigin=null;
            if (origin==Screen.Quests) ShowDailyQuests("",view.QuestView.LastQuestPosition);
            else if (origin==Screen.IntroQuests) ShowIntroQuests(introGroup);
            else ShowCity();
        }

        void ShowQuests() => ShowQuests("",1f);

        void ShowQuests(string message, float scrollPosition)
        {
            dailyQuestTab = false;
            current = Screen.Quests;
            var cards = progress.GetCampaignQuests().Select(q => new QuestCard
            {
                Id=q.Id, Title=q.Title, Requirement=q.Claimable?q.Description:q.RequirementText, Reward=q.RewardText,
                Claimable=q.Claimable, Claimed=q.Claimed
            }).ToArray();
            view.QuestView.ShowQuests(ProfileText(),cards,message,scrollPosition,progress.Profile.gems);
        }

        void SelectQuestTab(bool daily)
        {
            if (current != Screen.Quests) return;
            if (daily) ShowDailyQuests(""); else ShowQuests();
        }

        void ShowDailyQuests(string notice, float scrollPosition = 1f)
        {
            current = Screen.Quests;
            dailyQuestTab = true;
            var cards = progress.GetDailyQuests(out dailyJournalDay).Select(status => new QuestCard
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
            var board = progress.GetDailyChestBoard();
            view.QuestView.ShowQuests(ProfileText(),cards,notice,scrollPosition,progress.Profile.gems,true,dailyJournalDay,board);
        }

        void VisitDailyObjective(int id)
        {
            if (current != Screen.Quests || !dailyQuestTab) return;
            if (dailyJournalDay != Progression.CampaignProgress.CurrentQuestDay) { ShowDailyQuests(""); return; }
            if (Progression.CampaignProgress.Pending(progress.Profile)) { ShowDailyQuests("Сначала завершите текущий бой.",view.QuestView.LastQuestPosition); return; }
            if (id == DailyQuestCatalog.DungeonBattles) { OpenQuestDungeon(Screen.Quests); return; }
            if (id == DailyQuestCatalog.EnchantEquipment) { OpenEnchanting(Screen.Quests); return; }
            if (id == DailyQuestCatalog.WorkshopChests) { OpenWorkshop(true); return; }
            var quest = DailyQuestCatalog.Get(id);
            if (quest.GuardianId != 0)
            {
                guardianFromDailyQuest = true;
                selectedGuardian = quest.GuardianId;
                ShowGuardianIsland();
                return;
            }
            if (id == DailyQuestCatalog.ArenaChests)
            {
                tournamentOpen = false;
                if (arenaGuest != null && OnlineClient.HasIdentity) OpenArenaChests();
                else OpenArena();
                return;
            }
            int difficulty = id == DailyQuestCatalog.HardWins ? 2 : 3;
            int chapter = campaign.Stages.Where(s=>s.Level == difficulty && progress.IsUnlocked(s))
                .OrderByDescending(s=>s.ChapterId == SavedChapter).Select(s=>s.ChapterId).FirstOrDefault();
            progress.RememberMap(LandingMap.Chapter,chapter == 0 ? 1 : chapter,difficulty);
            ShowCampaign();
        }

        void OpenDailyChest(int slot,long day)
        {
            if (current != Screen.Quests || !dailyQuestTab) return;
            try
            {
                var receipt = progress.ClaimDailyChest(slot,day);
                current = Screen.DailyChestLoot;
                view.BossRaidView.ShowDailyChestLoot(ProfileText(),receipt.chestId,progress.Profile.gems,ChestLootRows(receipt.rewards),
                    () => ShowDailyQuests("",view.QuestView.LastQuestPosition));
            }
            catch (InvalidOperationException e) { ShowDailyQuests(e.Message,view.QuestView.LastQuestPosition); }
            catch (Exception e) { ShowError(e); }
        }

        void ClaimDailyReward(int id,long expectedDay)
        {
            if (current != Screen.Quests || !dailyQuestTab) return;
            try
            {
                int previousLevel = progress.Profile.teamLevel;
                var receipt = progress.ClaimDailyQuest(id,expectedDay);
                dailyQuestReceipt = "Получено · " + receipt.Award.Text;
                if (progress.Profile.teamLevel > previousLevel && progress.GetPendingTeamReward() is { } reward)
                {
                    returnToDailyAfterReward = true;
                    ShowTeamReward(reward);
                }
                else ShowDailyQuests(dailyQuestReceipt,view.QuestView.LastQuestPosition);
            }
            catch (InvalidOperationException e) { ShowDailyQuests(e.Message); }
            catch (Exception e) { ShowError(e); }
        }

        void ClaimQuest(int id)
        {
            if(current != Screen.Quests || dailyQuestTab) return;
            try
            {
                var claimed = progress.ClaimCampaignQuest(id);
                if (id==40001 && OpenEarnedReward()) return;
                ShowQuests("Получено · " + claimed.RewardText, view.QuestView.LastQuestPosition);
            }
            catch (InvalidOperationException e) { ShowQuests(e.Message, view.QuestView.LastQuestPosition); }
            catch (Exception e) { ShowError(e); }
        }

        bool OpenEarnedReward()
        {
            var profile=progress.Profile;
            if (profile.completedStages.Contains(4) && profile.claimedCampaignQuests?.Contains(40001)!=true &&
                progress.GetCampaignQuests().Any(q=>q.Id==40001 && q.Claimable))
            {
                ShowQuests();
                return true;
            }
            var reward=progress.GetPendingTeamReward();
            if (reward!=null)
            {
                ShowTeamReward(reward);
                return true;
            }
            if (profile.Hero(4)==null && profile.claimedCampaignQuests?.Contains(40001)==true &&
                profile.GetItemCount(127)>=10)
            {
                RememberWindowOrigin(Screen.Collection, ReturnToMap);
                collectionFilter="";
                view.CollectionRosterView.ResetRosterPosition();
                ShowHeroRoster();
                return true;
            }
            return false;
        }

        void ShowTeamReward(Progression.TeamLevelRewardView reward)
        {
            current=Screen.TeamReward;
            campaign.TryGetTeamLevel(reward.SourceLevel,out var oldLevel);
            campaign.TryGetTeamLevel(reward.Level,out var newLevel);
            view.QuestView.ShowTeamReward(ProfileText(),reward.Level,oldLevel.MaxHeroLevel,newLevel.MaxHeroLevel,
                oldLevel.MaxEnergy,newLevel.MaxEnergy,reward.RewardText);
        }

        void AcceptTeamReward(int expectedLevel)
        {
            if(current!=Screen.TeamReward) return;
            try
            {
                progress.ClaimTeamLevelReward(expectedLevel);
                if (ReturnFromRaidLevelReward()) return;
                if (sourceBattleStage != 0)
                {
                    if (progress.GetPendingTeamReward() is { } remaining) ShowTeamReward(remaining);
                    else ShowItemSources();
                    return;
                }
                if(returnToIntroAfterReward)
                {
                    if(progress.GetPendingTeamReward() is { } next) { ShowTeamReward(next); return; }
                    returnToIntroAfterReward=false;
                    ShowIntroQuests(introGroup,introNotice);
                    return;
                }
                if(returnToDailyAfterReward)
                {
                    if(progress.GetPendingTeamReward() is { } next) { ShowTeamReward(next); return; }
                    returnToDailyAfterReward=false;
                    ShowDailyQuests(dailyQuestReceipt);
                    return;
                }
                if(!OpenEarnedReward()) ReturnToMap();
            }
            catch(Exception failure) { ShowError(failure); }
        }
    }
}
