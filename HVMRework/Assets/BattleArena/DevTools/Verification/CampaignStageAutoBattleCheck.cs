#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignStageAutoBattleCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignStageAutoBattleCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareStageAutoBattleSeries()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(core.folder,() => PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = 4;
                p.teamExperience = 0;
                p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 4;
                p.introductoryBattleWon = true;
                p.Hero(1).equipment = new[] {102};
                p.coins = 3510;
                p.energy = 30;
                for (int id = 1; id <= 3; id++)
                {
                    p.completedStages.Add(id);
                    p.CampaignStageStars.RecordStageStars(id,3);
                }
                p.AddItem(169,5);
            });
        }

        internal IEnumerator StageAutoBattleSeriesScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Stage3");
            for (int index = 1; index <= 6; index++)
            {
                CampaignPlayerCheck.Click("Stage3"); yield return null;
                var before = core.Saved();
                CampaignPlayerCheck.Click("StageAutoBattle"); yield return null;
                var receipt = core.Saved();
                CampaignPlayerCheck.Require(receipt.energy == before.energy - 3 && receipt.coins == before.coins + 280 &&
                    receipt.GetItemCount(169) == 5 + index && receipt.autoBattleSequence == index,
                    "Episode three paid the wrong price, gold or potion on run " + index);
                if (index == 6)
                {
                    yield return new WaitForEndOfFrame();
                    core.Capture("stage-autobattle-sixth-payout.png");
                }
                CampaignPlayerCheck.Click("CollectRaid"); yield return null;
                while (CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
                yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
                CampaignPlayerCheck.Click("Close"); yield return null;
            }
            var p = core.Saved();
            CampaignPlayerCheck.Require(p.GetItemCount(169) == 11 && p.teamLevel == 8 && p.teamExperience == 0 &&
                p.dailyQuests.campaignWins == 6 && p.CampaignStageStars.BestStageStars(3) == 3, "End of six instant wins");
        }

        internal IEnumerator StageAutoBattleScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Stage1");
            if (core.checkMode == "stage-autobattle")
            {
                if (!core.Saved().introductoryBattleWon)
                    yield return core.CampaignFirstEpisodeCaptureCheck.FirstEpisodeCaptureScenario();
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeHeroes");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Equip0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                for (int page=0; page<2; page++)
                {
                    yield return CampaignPlayerCheck.AwaitButton("EpisodeDialogNext");
                    CampaignPlayerCheck.Click("EpisodeDialogNext");
                    yield return new WaitForSecondsRealtime(.4f);
                }
                yield return CampaignPlayerCheck.AwaitButton("Stage1");
                var before = core.Saved();
                CampaignPlayerCheck.Require(before.CampaignStageStars.BestStageStars(1) == 3 && before.energy == 30 && before.Hero(1).experience == 0,"Tutorial baseline");
                CampaignPlayerCheck.Click("Stage1"); yield return null;
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("StageAutoBattleCaption")=="Автобой за 3","Single-run price");
                core.Capture("stage-autobattle-offer.png");
                CampaignPlayerCheck.Click("StageAutoBattle"); yield return null;
                CampaignPlayerCheck.Require(!GameObject.Find("Enemy0") && CampaignCollectionSkillCheck.SkillDetailText("RaidCost")=="-3",
                    "Instant result did not show the paid energy");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RaidGold")=="+292", "Missing stage-one reward");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("stage-autobattle-receipt.png");
                CampaignPlayerCheck.Click("CollectRaid"); yield return null;
                CampaignPlayerCheck.Click("Close"); yield return null;
            }
            var p = core.Saved();
            CampaignPlayerCheck.Require(!CampaignProgress.Pending(p) && p.autoBattleSequence == 1 && p.energy == 27 && p.coins == 1292 &&
                p.teamExperience == 3 && p.CampaignStageStars.BestStageStars(1) == 3 && p.GetItemCount(169) == 1 &&
                p.Hero(1).level == 2 && p.Hero(1).experience == 0 && p.dailyQuests.campaignWins == 2,
                "Stage-one settlement changed or credited twice");
            CampaignPlayerCheck.Click("Quests"); yield return null;
            CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
            CampaignPlayerCheck.Require(CampaignDailyQuestCheck.DailyRequirement(10).Contains("2/10"),"Autobattle missing from daily journal");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Stage2"); yield return null;
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("StageAutoBattle") && CampaignPlayerCheck.ButtonNamed("StageAutoHelp"),"Uncleared second stage can be skipped");
            CampaignPlayerCheck.Click("StageAutoHelp"); yield return null;
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RaidHelpText").Contains("мгновенно"),"Three-star gate did not explain the raid");
            CampaignPlayerCheck.Click("DismissRaidHelp"); yield return null;
            CampaignPlayerCheck.Click("Close"); yield return null; CampaignPlayerCheck.Click("Stage1"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StageAutoBattle") && core.Saved().autoBattleSequence == 1,"Viewing a receipt or reopening stage charged again");
            if (core.checkMode == "stage-autobattle-restore")
            {
                yield return new WaitForEndOfFrame();
                core.Capture("stage-autobattle-restored.png");
            }
        }
    }
}
#endif
