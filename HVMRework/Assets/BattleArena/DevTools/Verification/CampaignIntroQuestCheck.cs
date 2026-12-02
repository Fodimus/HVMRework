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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareIntroQuestCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            Require(catalog.TryGetTeamLevel(25,out var level),"Team level 25");
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,level.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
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

        IEnumerator RunIntroQuestCheck()
        {
            yield return AwaitButton("Quests");
            string proof=Path.Combine(folder,"intro-quest-wallet.txt");
            if(checkMode=="intro-quests")
            {
                Click("Quests"); yield return null; Click("OpenIntroQuests"); yield return null;
                Require(GameObject.Find("IntroTask1").transform.Find("Progress").GetComponent<Text>().text=="4 / 5" &&
                    !ButtonNamed("ClaimIntroQuest1"),"Four known victories");
                Click("Back"); yield return null; Click("Back"); yield return null;
                Click("Stage3"); yield return null; Click("StageAutoBattle"); yield return null;
                Click("Campaign"); yield return null;
                Click("Quests"); yield return null; Click("OpenIntroQuests"); yield return null;
                Require(ButtonNamed("ClaimIntroQuest1"),"Fifth victory");
                long gold=Saved().coins;
                Click("ClaimIntroQuest1"); yield return null;
                Require(Saved().coins==gold+5000 && Saved().introQuests.points==20 && Saved().teamLevel==26 &&
                    Saved().teamExperience==2 && ButtonNamed("AcceptTeamReward"),"XP, gold, introductory points and team-level reward");
                AcceptEarnedTeamReward(); yield return null;
                Require(GameObject.Find("IntroClaimed1"),"Return to introduction after team level");
                Click("IntroGroup2"); yield return null;
                Require(GameObject.Find("IntroTask7").transform.Find("Progress").GetComponent<Text>().text=="0 / 120",
                    "Energy spent before group opened");
                File.WriteAllText(proof,Saved().coins.ToString(CultureInfo.InvariantCulture));
            }
            else
            {
                Click("Quests"); yield return null; Click("OpenIntroQuests"); yield return null;
                Require(GameObject.Find("IntroTask7"),"Reopened unlocked group");
            }
            Click("IntroGroup1"); yield return null;
            var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            Require(GameObject.Find("IntroClaimed1") && !ButtonNamed("ClaimIntroQuest1") && !service.ClaimIntroQuest(1) &&
                service.Profile.introQuests.points==20 && service.Profile.coins.ToString(CultureInfo.InvariantCulture)==File.ReadAllText(proof),
                "Saved completion or repeated payout");
            yield return new WaitForEndOfFrame(); Capture(checkMode+"-complete.png");
            Click("Back"); yield return null; Require(ButtonNamed("DailyQuestTab"),"Journal return");
        }
    }
}
#endif
