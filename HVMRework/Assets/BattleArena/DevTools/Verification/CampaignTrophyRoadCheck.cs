#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignTrophyRoadCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignTrophyRoadCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareCampaignTrophyRoadCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 90, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(new[] { 1, 2, 3 });
                p.CampaignStageStars.RecordStageStars(1,1); p.CampaignStageStars.RecordStageStars(2,1); p.CampaignStageStars.RecordStageStars(3,3);
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 55;
                foreach (var hero in p.heroes) hero.level = 55;
                p.Hero(1).equipment = new[] {102};
                (p.claimedCampaignQuests ??= new List<int>()).Add(40001);
            });
        }

        internal void OpenTrophiesForCheck()
        {
            CampaignPlayerCheck.Click("Quests");
            CampaignPlayerCheck.Click("OpenCampaignTrophies");
        }

        internal IEnumerator RunCampaignTrophyRoadCheck()
        {
            yield return CampaignPlayerCheck.AwaitButton("Quests");
            OpenTrophiesForCheck(); yield return null;
            string proof = Path.Combine(core.folder, "trophy-road-gold.txt");
            if (core.checkMode == "campaign-trophy-road")
            {
                long potion = core.Saved().GetItemCount(218);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy1") && !CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy2"),"Five-star threshold");
                CampaignPlayerCheck.Click("ClaimCampaignTrophy1"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().GetItemCount(218)==potion+2 && GameObject.Find("TrophyClaimed1"),"Two medium potions");
                CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return null;
                foreach (int stageId in new[] {1,4})
                {
                    var fight=core.CampaignChapterCheck.PlayChapterStage(stageId);
                    while(fight.MoveNext()) yield return fight.Current;
                }
                OpenTrophiesForCheck(); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy2") && !CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy3"),"Ten stars after two battles");
                long gold=core.Saved().coins;
                CampaignPlayerCheck.Click("ClaimCampaignTrophy2"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins==gold+50000 && GameObject.Find("TrophyClaimed2"),"Gold reward");
                CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return null;
                foreach (int stageId in new[] {2,5})
                {
                    var fight=core.CampaignChapterCheck.PlayChapterStage(stageId);
                    while(fight.MoveNext()) yield return fight.Current;
                }
                OpenTrophiesForCheck(); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy3"), "Fifteen stars");
                CampaignPlayerCheck.Click("ClaimCampaignTrophy3"); yield return null;
                File.WriteAllText(proof, core.Saved().coins.ToString(CultureInfo.InvariantCulture));
            }
            var saved=core.Saved();
            CampaignPlayerCheck.Require(saved.claimedCampaignTrophies.SequenceEqual(new[] {1,2,3}) && saved.GetItemCount(218)==2 &&
                saved.BossRaidProgressComponent.BossRaidChestCount(23)==1 && saved.coins.ToString(CultureInfo.InvariantCulture)==File.ReadAllText(proof),
                "Persisted items, chest, milestone IDs and wallet");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy1") && !CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy2") &&
                !CampaignPlayerCheck.ButtonNamed("ClaimCampaignTrophy3") && GameObject.Find("TrophyClaimed3"), "Already paid milestones remained claimable");
            var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            CampaignPlayerCheck.Require(!service.CampaignTrophyRoadProgress.ClaimCampaignTrophy(2) && service.Profile.coins==saved.coins,"Duplicate monetary credit");
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode+"-complete.png");
            CampaignPlayerCheck.Click("NextTrophyPage"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("TrophyMilestone6"),"Next milestones");
            CampaignPlayerCheck.Click("PreviousTrophyPage"); yield return null;
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("DailyQuestTab"),"Return to normal quest journal");
        }
    }
}
#endif
