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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareStageAutoBattleSeries()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(folder,() => PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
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
                    p.RecordStageStars(id,3);
                }
                p.AddItem(169,5);
            });
        }

        IEnumerator StageAutoBattleSeriesScenario()
        {
            yield return AwaitButton("Stage3");
            for (int index = 1; index <= 6; index++)
            {
                Click("Stage3"); yield return null;
                var before = Saved();
                Click("StageAutoBattle"); yield return null;
                var receipt = Saved();
                Require(receipt.energy == before.energy - 3 && receipt.coins == before.coins + 280 &&
                    receipt.GetItemCount(169) == 5 + index && receipt.autoBattleSequence == index,
                    "Episode three paid the wrong price, gold or potion on run " + index);
                if (index == 6)
                {
                    yield return new WaitForEndOfFrame();
                    Capture("stage-autobattle-sixth-payout.png");
                }
                Click("CollectRaid"); yield return null;
                while (ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
                yield return AwaitButton("EpisodeSelectSquad");
                Click("Close"); yield return null;
            }
            var p = Saved();
            Require(p.GetItemCount(169) == 11 && p.teamLevel == 8 && p.teamExperience == 0 &&
                p.dailyQuests.campaignWins == 6 && p.BestStageStars(3) == 3, "End of six instant wins");
        }

        IEnumerator StageAutoBattleScenario()
        {
            yield return AwaitButton("Stage1");
            if (checkMode == "stage-autobattle")
            {
                if (!Saved().introductoryBattleWon)
                    yield return FirstEpisodeCaptureScenario();
                yield return PressVisibleWindowButton("EpisodeHeroes");
                yield return PressVisibleWindowButton("Equip0");
                yield return PressVisibleWindowButton("Back");
                for (int page=0; page<2; page++)
                {
                    yield return AwaitButton("EpisodeDialogNext");
                    Click("EpisodeDialogNext");
                    yield return new WaitForSecondsRealtime(.4f);
                }
                yield return AwaitButton("Stage1");
                var before = Saved();
                Require(before.BestStageStars(1) == 3 && before.energy == 30 && before.Hero(1).experience == 0,"Tutorial baseline");
                Click("Stage1"); yield return null;
                Require(SkillDetailText("StageAutoBattleCaption")=="Автобой за 3","Single-run price");
                Capture("stage-autobattle-offer.png");
                Click("StageAutoBattle"); yield return null;
                Require(!GameObject.Find("Enemy0") && SkillDetailText("RaidCost")=="-3",
                    "Instant result did not show the paid energy");
                Require(SkillDetailText("RaidGold")=="+292", "Missing stage-one reward");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("stage-autobattle-receipt.png");
                Click("CollectRaid"); yield return null;
                Click("Close"); yield return null;
            }
            var p = Saved();
            Require(!CampaignProgress.Pending(p) && p.autoBattleSequence == 1 && p.energy == 27 && p.coins == 1292 &&
                p.teamExperience == 3 && p.BestStageStars(1) == 3 && p.GetItemCount(169) == 1 &&
                p.Hero(1).level == 2 && p.Hero(1).experience == 0 && p.dailyQuests.campaignWins == 2,
                "Stage-one settlement changed or credited twice");
            Click("Quests"); yield return null;
            Click("DailyQuestTab"); yield return null;
            Require(DailyRequirement(10).Contains("2/10"),"Autobattle missing from daily journal");
            Click("Back"); yield return null;
            Click("Stage2"); yield return null;
            Require(!ButtonNamed("StageAutoBattle") && ButtonNamed("StageAutoHelp"),"Uncleared second stage can be skipped");
            Click("StageAutoHelp"); yield return null;
            Require(SkillDetailText("RaidHelpText").Contains("мгновенно"),"Three-star gate did not explain the raid");
            Click("DismissRaidHelp"); yield return null;
            Click("Close"); yield return null; Click("Stage1"); yield return null;
            Require(ButtonNamed("StageAutoBattle") && Saved().autoBattleSequence == 1,"Viewing a receipt or reopening stage charged again");
            if (checkMode == "stage-autobattle-restore")
            {
                yield return new WaitForEndOfFrame();
                Capture("stage-autobattle-restored.png");
            }
        }
    }
}
#endif
