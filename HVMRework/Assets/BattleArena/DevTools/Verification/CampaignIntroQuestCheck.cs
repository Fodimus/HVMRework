#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignIntroQuestCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignIntroQuestCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareIntroQuestCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetTeamLevel(25,out var level),"Team level 25");
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,level.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=25;
                p.teamExperience=level.ExperienceRequired-6;
                p.completedStages.AddRange(new[]{1,2,3,4});
                p.threeStarStages.Add(3); p.introductoryBattleWon=true;
                p.Hero(1).equipment=new[]{102};
                (p.claimedCampaignQuests??=new List<int>()).Add(40001);
            });
        }

        internal IEnumerator RunIntroQuestCheck()
        {
            yield return CampaignPlayerCheck.AwaitButton("Quests");
            string proof=Path.Combine(core.folder,"intro-quest-wallet.txt");
            if(core.checkMode=="intro-quests")
            {
                CampaignPlayerCheck.Click("Quests"); yield return null; CampaignPlayerCheck.Click("OpenIntroQuests"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("IntroTask1").transform.Find("Progress").GetComponent<Text>().text=="4 / 5" &&
                    !CampaignPlayerCheck.ButtonNamed("ClaimIntroQuest1"),"Four known victories");
                CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return null;
                CampaignPlayerCheck.Click("Stage3"); yield return null; CampaignPlayerCheck.Click("StageAutoBattle"); yield return null;
                CampaignPlayerCheck.Click("Campaign"); yield return null;
                CampaignPlayerCheck.Click("Quests"); yield return null; CampaignPlayerCheck.Click("OpenIntroQuests"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ClaimIntroQuest1"),"Fifth victory");
                long gold=core.Saved().coins;
                CampaignPlayerCheck.Click("ClaimIntroQuest1"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins==gold+5000 && core.Saved().introQuests.points==20 && core.Saved().teamLevel==26 &&
                    core.Saved().teamExperience==2 && CampaignPlayerCheck.ButtonNamed("AcceptTeamReward"),"XP, gold, introductory points and team-level reward");
                core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("IntroClaimed1"),"Return to introduction after team level");
                CampaignPlayerCheck.Click("IntroGroup2"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("IntroTask7").transform.Find("Progress").GetComponent<Text>().text=="0 / 120",
                    "Energy spent before group opened");
                File.WriteAllText(proof,core.Saved().coins.ToString(CultureInfo.InvariantCulture));
            }
            else
            {
                CampaignPlayerCheck.Click("Quests"); yield return null; CampaignPlayerCheck.Click("OpenIntroQuests"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("IntroTask7"),"Reopened unlocked group");
            }
            CampaignPlayerCheck.Click("IntroGroup1"); yield return null;
            var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            CampaignPlayerCheck.Require(GameObject.Find("IntroClaimed1") && !CampaignPlayerCheck.ButtonNamed("ClaimIntroQuest1") && !service.IntroQuestProgress.ClaimIntroQuest(1) &&
                service.Profile.introQuests.points==20 && service.Profile.coins.ToString(CultureInfo.InvariantCulture)==File.ReadAllText(proof),
                "Saved completion or repeated payout");
            yield return new WaitForEndOfFrame(); core.Capture(core.checkMode+"-complete.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("DailyQuestTab"),"Journal return");
        }
    }
}
#endif
