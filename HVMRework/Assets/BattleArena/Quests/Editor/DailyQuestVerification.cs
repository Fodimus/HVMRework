using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Quests.Editor
{
    public static class DailyQuestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify daily quests")]
        public static void Run()
        {
            var folder = Path.Combine(Path.GetTempPath(), "battle-arena-daily-" + Guid.NewGuid().ToString("N"));
            try
            {
                var campaign = CampaignCatalog.Load();
                var game = ProfileStores.OpenProgress(campaign, folder);
                var second = ProfileStores.OpenProgress(campaign, folder);
                var store = ProfileStores.OpenJourney(folder, () => throw new InvalidOperationException("Missing profile"));
                campaign.TryGetStage(1, out var first);
                Require(game.DailyQuestProgress.GetDailyQuests(out long day).All(q => q.Progress == 0), "Fresh counters");
                store.Change(p =>
                {
                    p.questSkillPurchases = 30;
                    p.questSkillPurchasesInitialized = true;
                    p.coins = 500000;
                    p.energy = 90;
                    p.Hero(1).level = 15;
                });
                Require(game.DailyQuestProgress.GetDailyQuests(out _).All(q => q.Progress == 0), "Undated purchases migrated into today");
                var attempt = game.Enter(first);
                game.Finish(first, attempt.token, true);
                Reject(() => game.Finish(first, attempt.token, true));
                Require(Status(game,10).Progress == 1, "Introductory or repeated receipt");
                attempt = game.Enter(first);
                game.Finish(first, attempt.token, false);
                Require(Status(game,10).Progress == 1, "Defeat advanced victory count");
                for (int i = 0; i < 10; i++)
                {
                    attempt = game.Enter(first);
                    game.Finish(first, attempt.token, true);
                    game.Train(1, 0);
                }
                Reject(() => game.Train(1,0));
                Require(game.Profile.completedStages.Count(id => id == 1) == 1 &&
                    Status(game,10).Progress == 10 && Status(game,13).Progress == 10, "Ten repeat wins and paid skills");
                store.Change(p =>
                {
                    p.teamLevel = 4;
                    p.teamExperience = 1;
                    p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 4;
                    p.coins = long.MaxValue - 1999;
                });
                try { game.DailyQuestProgress.ClaimDailyQuest(10,day); throw new Exception("Overflow accepted"); } catch (OverflowException) { }
                Require(!Status(game,10).Claimed && game.Profile.teamExperience == 1, "Partial settlement on overflow");
                store.Change(p => p.coins = 700);
                attempt = game.Enter(first);
                Reject(() => game.DailyQuestProgress.ClaimDailyQuest(10,day));
                // Clear the pending attempt to isolate the quest XP from any battle XP.
                store.Change(p => p.attempt = null);
                Require(game.DailyQuestProgress.ClaimDailyQuest(10,day).Claimed && game.Profile.coins == 2700 &&
                    game.Profile.teamLevel == 5 && game.Profile.teamExperience == 0 && game.TeamLevelRewards.GetPendingTeamReward()?.Level == 5,
                    "Conqueror rewards and earned team level");
                second.DailyQuestProgress.ClaimDailyQuest(10,day);
                Require(second.Profile.coins == 2700 && second.Profile.teamExperience == 0, "Stale second claim");
                Reject(() => second.DailyQuestProgress.ClaimDailyQuest(13,day - 1));
                game.DailyQuestProgress.ClaimDailyQuest(13,day);
                Require(game.Profile.coins == 3700 && game.Profile.teamExperience == 2 && game.Profile.questSkillPurchases == 40,
                    "Skill payout or permanent ledger");
                var restored = ProfileStores.OpenProgress(campaign, folder);
                Require(Status(restored,10).Claimed && Status(restored,13).Claimed && !Status(restored,17).Claimed, "Reopen paid entries");
                store.Change(p => p.dailyQuests.utcDay = day - 1);
                Require(restored.DailyQuestProgress.GetDailyQuests(out _).All(q => !q.Claimed && q.Progress == 0), "Previous day counters leaked");
                Reject(() => restored.DailyQuestProgress.ClaimDailyQuest(10,day));
                attempt = restored.Enter(first);
                restored.Finish(first, attempt.token, true);
                Require(Status(restored,10).Progress == 1 && Status(restored,13).Progress == 0 &&
                    restored.Profile.dailyQuests.claimed.Count == 0, "First action on a fresh UTC day");
                store.Change(p => { p.teamLevel = 8; p.teamExperience = 0; });
                long now = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                string match = Guid.NewGuid().ToString("N");
                restored.DailyQuestProgress.RecordConfirmedArenaMatch(match,"tournament","finished","consensus",now);
                restored.DailyQuestProgress.RecordConfirmedArenaMatch(match,"unrated","disputed","result_mismatch",now);
                restored.DailyQuestProgress.RecordConfirmedArenaMatch(match,"unrated","finished","consensus",now-86400);
                restored.DailyQuestProgress.RecordConfirmedArenaMatch(match,"unrated","finished","consensus",0);
                Require(Status(restored,11).Progress == 0,"Tournament, disputed, absent or yesterday's timestamp credited");
                restored.DailyQuestProgress.RecordConfirmedArenaMatch(match,"unrated","finished","consensus",now);
                second.DailyQuestProgress.RecordConfirmedArenaMatch(match,"unrated","finished","consensus",now);
                Require(Status(restored,11).Progress == 1,"Duplicate confirmed match credited");
                for (int i=1; i<10; i++) restored.DailyQuestProgress.RecordConfirmedArenaMatch(Guid.NewGuid().ToString("N"),"unrated","finished","forfeit",now);
                long gold = restored.Profile.coins;
                Require(restored.DailyQuestProgress.ClaimDailyQuest(11,day).Claimed && restored.Profile.coins == gold+2000 &&
                    restored.Profile.teamExperience == 3 && Status(second,11).Claimed, "Arena daily payout and reopen");
                restored.DailyQuestProgress.ClaimDailyQuest(11,day);
                Require(restored.Profile.coins == gold+2000,"Repeated Arena claim");
                CheckIslandJournal(campaign,store,restored,day);
                CheckExpandedJournal(campaign,store,restored);
                CheckDungeonJournal(campaign,Path.Combine(folder,"dungeon"));
                Debug.Log("Daily quests passed: tutorial, repeat wins, defeat, trained skills, atomic rewards, level-up, stale claims, UTC and reopen.");
            }
            finally { if (Directory.Exists(folder)) Directory.Delete(folder, true); }
        }

        static void CheckIslandJournal(CampaignCatalog campaign,JourneyStore store,CampaignProgress game,long day)
        {
            using var sunday=Portals.IslandRules.UseVerificationDay(20786);
            day=BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now);
            store.Change(p=>{p.teamLevel=13;p.dailyQuests=null;p.dailyChests=null;});
            Require(!Status(game,23).Available && !game.DailyQuestProgress.GetDailyQuests(out _).Any(s=>s.Quest.Id==25),"Hidden and locked island gates");
            store.Change(p=>p.teamLevel=14);
            Require(Status(game,23).Available && Status(game,24).Available,"Time portal level 14");
            var ticket=game.TimePortalProgress.EnterTimePortal(20001);
            game.TimePortalProgress.FinishTimePortal(20001,ticket.token,false);
            Require(Status(game,23).Progress==0,"Time portal defeat");
            ticket=game.TimePortalProgress.EnterTimePortal(20001);
            game.TimePortalProgress.FinishTimePortal(20001,ticket.token,true);
            Require(Status(game,23).Claimable && Status(game,24).Progress==0,"Credited the wrong time portal island");
            // Existing profiles retain date and winsToday, even when the historical journal field is absent.
            store.Change(p=>p.dailyQuests=null);
            Require(game.DailyQuestProgress.ClaimDailyQuest(23,day).Award.Gold==1500 && Status(game,23).Claimed,"Dated historical portal win");
            store.Change(p=>p.teamLevel=24);
            Require(!game.DailyQuestProgress.GetDailyQuests(out _).Any(s=>s.Quest.Id==25),"Trials visible before level 25");
            store.Change(p=>{p.teamLevel=25;p.teamExperience=0;});
            for(int id=25;id<=27;id++)
            {
                var quest=Status(game,id).Quest;
                Require(quest.Available(25) && quest.AwardAt(25).Gold==4000 && quest.AwardAt(40).TeamExperience==5 &&
                    quest.AwardAt(41).Gold==5000 && quest.AwardAt(53).TeamExperience==10 &&
                    quest.AwardAt(71).Gold==11000 && quest.AwardAt(85).TeamExperience==40,"Published island reward tiers");
            }
            var trial=game.TrialPortalProgress.EnterTrial(20003); game.TrialPortalProgress.FinishTrial(20003,trial.token,false);
            Require(!Status(game,26).Claimable,"Trial defeat");
            trial=game.TrialPortalProgress.EnterTrial(20003); game.TrialPortalProgress.FinishTrial(20003,trial.token,true);
            trial=game.TrialPortalProgress.EnterTrial(20003); game.TrialPortalProgress.FinishTrial(20003,trial.token,true);
            Require(Status(game,26).Progress==1 && Status(game,25).Progress==0 && Status(game,27).Progress==0,"First island victory");
            campaign.TryGetTeamLevel(40,out var level40);
            store.Change(p=>{p.teamLevel=40;p.teamExperience=level40.ExperienceRequired-1;p.coins=100;});
            var receipt=game.DailyQuestProgress.ClaimDailyQuest(26,day);
            Require(game.Profile.teamLevel==41 && game.Profile.coins==4100 && receipt.Award.Gold==4000 &&
                Status(game,26).Award.Gold==4000 && Status(game,27).Award.Gold==5000,"Reward changed after its own level-up");
            game.DailyQuestProgress.ClaimDailyQuest(26,day);
            Require(game.Profile.coins==4100,"Repeated level-dependent island payout");
            store.Change(p=>{p.dailyQuests.utcDay=day-1;p.TrialPortalProgressComponent.TrialRecord(20003).rewardDay=day-1;});
            Require(!Status(game,26).Claimable && Status(game,26).Progress==0,"Previous day's trial victory");
            trial=game.TrialPortalProgress.EnterTrial(20004);
            store.Change(p=>p.attempt.trialDay=day-1);
            game.TrialPortalProgress.FinishTrial(20004,trial.token,true);
            Require(Status(game,27).Progress==0,"Yesterday's resumed attempt credited today");
            trial=game.TrialPortalProgress.EnterTrial(20004); game.TrialPortalProgress.FinishTrial(20004,trial.token,true);
            Require(Status(game,27).Claimable,"Fresh UTC victory after rollover");
            Reject(()=>game.DailyQuestProgress.ClaimDailyQuest(27,day-1));
        }

        static void CheckExpandedJournal(CampaignCatalog campaign, JourneyStore store, CampaignProgress game)
        {
            using var sunday=Portals.IslandRules.UseVerificationDay(20786);
            long day=BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now);
            campaign.TryGetStage(1001,out var hard);
            campaign.TryGetStage(2001,out var expert);
            store.Change(p=>{
                p.teamLevel=55; p.teamExperience=0; p.dailyQuests=null; p.dailyChests=null; p.energy=200;
                foreach(var stage in new[]{hard,expert}) {
                    if (!p.completedStages.Contains(stage.RequiredStageId)) p.completedStages.Add(stage.RequiredStageId);
                    if (!p.completedStages.Contains(stage.Id)) p.completedStages.Add(stage.Id);
                    if (!p.threeStarStages.Contains(stage.Id)) p.threeStarStages.Add(stage.Id);
                }
            });
            var offered=game.DailyQuestProgress.GetDailyQuests(out _);
            Require(offered.Count(x=>x.Quest.GuardianId!=0)==1 && offered.Single(x=>x.Quest.GuardianId!=0).Quest.Id==31,
                "Sunday guardian selection");
            var fail=game.Enter(hard); game.Finish(hard,fail.token,false);
            for(int i=0;i<5;i++) {
                if(i==4) { var auto=game.StageAutoBattle.GetStageAutoBattle(hard.Id); game.StageAutoBattle.RunStageAutoBattle(hard.Id,auto.Sequence); }
                else { var entry=game.Enter(hard); game.Finish(hard,entry.token,true); }
            }
            Require(Status(game,21).Claimable && Status(game,22).Progress==0 && Status(game,10).Progress==5,"Hard campaign settlement");
            for(int i=0;i<3;i++) {
                var entry=game.Enter(expert); game.Finish(expert,entry.token,true);
            }
            Require(Status(game,22).Claimable && Status(game,10).Progress==8,"Expert campaign settlement");
            var guardian=game.GuardianIslandProgress.EnterGuardian(20008); game.GuardianIslandProgress.FinishGuardian(20008,guardian.token,false);
            Require(Status(game,31).Progress==0,"Guardian defeat");
            guardian=game.GuardianIslandProgress.EnterGuardian(20008); game.GuardianIslandProgress.FinishGuardian(20008,guardian.token,true);
            Require(Status(game,31).Claimable && Status(game,31).Award.Gold==8000 && Status(game,31).Award.TeamExperience==30,
                "Guardian win and reward");
            Require(Status(game,17).Progress==0 && Status(game,18).Progress==0,"Stage win was counted as a chest");
            foreach(int id in new[]{21,22,31}) game.DailyQuestProgress.ClaimDailyQuest(id,day);
            long coins=game.Profile.coins;
            foreach(int id in new[]{21,22,31}) game.DailyQuestProgress.ClaimDailyQuest(id,day);
            Require(game.Profile.coins==coins && Status(game,31).Claimed,"Daily payout replay");
        }

        static void CheckDungeonJournal(CampaignCatalog campaign,string directory)
        {
            var game=ProfileStores.OpenProgress(campaign,directory);
            var store=ProfileStores.OpenJourney(directory,()=>throw new InvalidOperationException("Missing fixture"));
            var daily=DailyQuestCatalog.Get(DailyQuestCatalog.DungeonBattles);
            var intro=IntroQuestCatalog.Load().Get(9);
            Require(DailyQuestCatalog.All.Count==19 && !daily.Available(10) && daily.Available(11) && daily.ChestPoint &&
                daily.Target==1 && daily.AwardAt(11).Gold==2000 && daily.AwardAt(85).TeamExperience==30 &&
                intro.Group==2 && intro.Target==3 && intro.Points==20,"Dungeon definitions");
            store.Change(p=>{p.teamLevel=11; p.teamExperience=0; p.energy=100;});
            game.DungeonProgress.SelectDungeonTeam(new[]{1});
            var full=new[]{396f,396f,396f,396f,396f};
            var empty=new float[full.Length];
            var allies=new[]{500f};
            var first=game.DungeonProgress.EnterDungeon(1);
            Require(Status(game,daily.Id).Progress==0,"Entry counted as a fight");
            Reject(()=>game.DungeonProgress.FinishDungeon(1,first.token,true,full,full,allies,allies));
            game.DungeonProgress.FinishDungeon(1,first.token,false,full,full,allies,allies);
            long day=BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now);
            Require(Status(game,daily.Id).Claimable && game.Profile.IntroQuestProgressComponent.IntroTaskProgress(intro)==0,"Defeat and locked group");
            long gold=game.Profile.coins, xp=game.Profile.teamExperience;
            Require(game.DailyQuestProgress.ClaimDailyQuest(daily.Id,day).Claimed && game.DailyChestProgress.GetDailyChestBoard().Points==1 &&
                game.Profile.coins==gold+2000 && game.Profile.teamExperience==xp+3,"Daily reward and chest point");
            // Eligibility is seeded independently; the following three attempts use public dungeon settlement.
            store.Change(p=>{p.introQuests.claimed.Add(1);});
            for(int i=1;i<=3;i++)
            {
                var entry=game.DungeonProgress.EnterDungeon(1);
                bool win=i==3;
                var hp=win?empty:full;
                game.DungeonProgress.FinishDungeon(1,entry.token,win,hp,full,allies,allies);
                game=ProfileStores.OpenProgress(campaign,directory);
                game.DungeonProgress.FinishDungeon(1,entry.token,win,hp,full,allies,allies);
                Require(game.Profile.IntroQuestProgressComponent.IntroTaskProgress(intro)==i && Status(game,daily.Id).Progress==1,
                    "Repeated or restored settlement changed the count");
            }
            gold=game.Profile.coins; xp=game.Profile.teamExperience;
            int points=game.Profile.introQuests.points;
            Require(game.Profile.teamLevel==11 && xp==8 && campaign.TryGetTeamLevel(11,out var level) &&
                level.ExperienceRequired==10,"Dungeon battle and daily XP before intro payout");
            Require(game.IntroQuestProgress.ClaimIntroQuest(9),"First intro claim refused");
            Require(game.Profile.coins==gold+5000 && game.Profile.teamLevel==12 && game.Profile.teamExperience==3 &&
                game.Profile.introQuests.points==points+20 && game.DailyChestProgress.GetDailyChestBoard().Points==1,
                "Intro reward must give 5000 gold, 20 points and advance the team from level 11 with 8 XP to level 12 with 3 XP");
            game=ProfileStores.OpenProgress(campaign,directory);
            Require(!game.IntroQuestProgress.ClaimIntroQuest(9),"Repeated intro claim paid");
            Require(game.DailyQuestProgress.ClaimDailyQuest(daily.Id,day).Claimed,"Missing prior daily receipt");
            Require(game.Profile.coins==gold+5000 && game.Profile.teamLevel==12 && game.Profile.teamExperience==3 &&
                game.Profile.introQuests.points==points+20 && game.Profile.introQuests.claimed.Count(id=>id==9)==1 &&
                game.Profile.dailyQuests.claimed.Count(id=>id==daily.Id)==1 && game.DailyChestProgress.GetDailyChestBoard().Points==1,
                "Reopening the claims must preserve both payments and one receipt for each");
            using var tomorrow=Portals.IslandRules.UseVerificationDay(day+1);
            Require(Status(game,daily.Id).Progress==0 && !Status(game,daily.Id).Claimed &&
                game.Profile.IntroQuestProgressComponent.IntroTaskProgress(intro)==3,"Next day resets only the daily battle");
        }

        static DailyQuestStatus Status(CampaignProgress p, int id) => p.DailyQuestProgress.GetDailyQuests(out _).Single(q => q.Quest.Id == id);
        static void Reject(Action action)
        {
            try { action(); } catch (InvalidOperationException) { return; }
            throw new InvalidOperationException("Invalid daily operation was accepted.");
        }
        static void Require(bool value, string reason)
        {
            if (!value) throw new InvalidOperationException("Daily quest verification: " + reason);
        }
    }
}
