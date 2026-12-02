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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareCampaignTrophyRoadCheck()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog, 90, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(new[] { 1, 2, 3 });
                p.RecordStageStars(1,1); p.RecordStageStars(2,1); p.RecordStageStars(3,3);
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 55;
                foreach (var hero in p.heroes) hero.level = 55;
                p.Hero(1).equipment = new[] {102};
                (p.claimedCampaignQuests ??= new List<int>()).Add(40001);
            });
        }

        void OpenTrophiesForCheck()
        {
            Click("Quests");
            Click("OpenCampaignTrophies");
        }

        IEnumerator RunCampaignTrophyRoadCheck()
        {
            yield return AwaitButton("Quests");
            OpenTrophiesForCheck(); yield return null;
            string proof = Path.Combine(folder, "trophy-road-gold.txt");
            if (checkMode == "campaign-trophy-road")
            {
                long potion = Saved().GetItemCount(218);
                Require(ButtonNamed("ClaimCampaignTrophy1") && !ButtonNamed("ClaimCampaignTrophy2"),"Five-star threshold");
                Click("ClaimCampaignTrophy1"); yield return null;
                Require(Saved().GetItemCount(218)==potion+2 && GameObject.Find("TrophyClaimed1"),"Two medium potions");
                Click("Back"); yield return null; Click("Back"); yield return null;
                foreach (int stageId in new[] {1,4})
                {
                    var fight=PlayChapterStage(stageId);
                    while(fight.MoveNext()) yield return fight.Current;
                }
                OpenTrophiesForCheck(); yield return null;
                Require(ButtonNamed("ClaimCampaignTrophy2") && !ButtonNamed("ClaimCampaignTrophy3"),"Ten stars after two battles");
                long gold=Saved().coins;
                Click("ClaimCampaignTrophy2"); yield return null;
                Require(Saved().coins==gold+50000 && GameObject.Find("TrophyClaimed2"),"Gold reward");
                Click("Back"); yield return null; Click("Back"); yield return null;
                foreach (int stageId in new[] {2,5})
                {
                    var fight=PlayChapterStage(stageId);
                    while(fight.MoveNext()) yield return fight.Current;
                }
                OpenTrophiesForCheck(); yield return null;
                Require(ButtonNamed("ClaimCampaignTrophy3"), "Fifteen stars");
                Click("ClaimCampaignTrophy3"); yield return null;
                File.WriteAllText(proof, Saved().coins.ToString(CultureInfo.InvariantCulture));
            }
            var saved=Saved();
            Require(saved.claimedCampaignTrophies.SequenceEqual(new[] {1,2,3}) && saved.GetItemCount(218)==2 &&
                saved.BossRaidChestCount(23)==1 && saved.coins.ToString(CultureInfo.InvariantCulture)==File.ReadAllText(proof),
                "Persisted items, chest, milestone IDs and wallet");
            Require(!ButtonNamed("ClaimCampaignTrophy1") && !ButtonNamed("ClaimCampaignTrophy2") &&
                !ButtonNamed("ClaimCampaignTrophy3") && GameObject.Find("TrophyClaimed3"), "Already paid milestones remained claimable");
            var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            Require(!service.ClaimCampaignTrophy(2) && service.Profile.coins==saved.coins,"Duplicate monetary credit");
            yield return new WaitForEndOfFrame();
            Capture(checkMode+"-complete.png");
            Click("NextTrophyPage"); yield return null;
            Require(GameObject.Find("TrophyMilestone6"),"Next milestones");
            Click("PreviousTrophyPage"); yield return null;
            Click("Back"); yield return null;
            Require(ButtonNamed("DailyQuestTab"),"Return to normal quest journal");
        }
    }
}
#endif
