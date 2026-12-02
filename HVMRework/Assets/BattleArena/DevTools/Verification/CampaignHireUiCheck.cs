#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareCampaignHireUi()
        {
            if(checkMode is "campaign-hire-join" or "campaign-hire-roster") { PrepareExpertRaid(); return; }
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.landingMap=LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
                if(checkMode=="campaign-hire-tutorial") return;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=9;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.RecordStageStars(1,3);
            });
        }

        IEnumerator CampaignHireUiScenario()
        {
            bool guided=checkMode=="campaign-hire-tutorial", locked=checkMode=="campaign-hire-locked";
            string stageButton="Stage"+(guided?1:locked?2:ExpertRaidStage);
            yield return AwaitButton(stageButton);
            var list=ButtonNamed(stageButton).GetComponentInParent<ScrollRect>();
            if(list) { list.verticalNormalizedPosition=1; Canvas.ForceUpdateCanvases(); }
            yield return PressVisibleWindowButton(stageButton);
            yield return PressVisibleWindowButton("EpisodeSelectSquad");
            yield return AwaitButton(guided?"Hero2":"StartBattle");
            if(guided)
            {
                Require(!GameObject.Find("CampaignHire"),"Scripted opening squad showed hire");
                yield break;
            }
            if(locked)
            {
                var visible=GameObject.Find("CampaignHire");
                Require(visible && !visible.GetComponent<Button>().IsInteractable() && SkillDetailText("CampaignHireLabel")=="Нанять",
                    "Level 9 squad did not show the locked hire control");
                yield break;
            }
            long gold=Saved().coins;
            yield return PressVisibleWindowButton("RemoveHero2");
            yield return PressVisibleWindowButton("CampaignHire");
            if(checkMode=="campaign-hire-join")
            {
                yield return AwaitButton("HireMessageAction");
                Require(SkillDetailText("HireMessage").Contains("в альянсе"),"Missing membership prompt");
                yield return PressVisibleWindowButton("CancelCampaignHire");
                yield return PressVisibleWindowButton("CampaignHire");
                yield return PressVisibleWindowButton("HireMessageAction");
                yield return AwaitButton("GuestLogin");
                yield return PressVisibleWindowButton("Back");
            }
            else
            {
                yield return AwaitButton("ChooseHireAlly");
                Require(SkillDetailText("HireOwner0")=="Союзный герой","Missing foreign roster snapshot");
                yield return PressVisibleWindowButton("HireFilter1");
                yield return PressVisibleWindowButton("HireFilter0");
                yield return PressVisibleWindowButton("HireAlly0");
                yield return new WaitForSecondsRealtime(.55f);
                yield return new WaitForEndOfFrame(); Capture("campaign-hire-allies.png");
                yield return PressVisibleWindowButton("ChooseHireAlly");
                yield return AwaitButton("CancelHirePayment");
                Require(long.TryParse(SkillDetailText("HirePrice"),out long price) && price>=0 &&
                    SkillDetailText("HireConfirmedOwner")=="Союзный герой","Confirmation discarded quoted price or owner");
                yield return new WaitForSecondsRealtime(.55f);
                yield return new WaitForEndOfFrame(); Capture("campaign-hire-confirm.png");
                yield return PressVisibleWindowButton("CancelHirePayment");
                yield return PressVisibleWindowButton("Back");
            }
            yield return AwaitButton("StartBattle");
            Require(!ButtonNamed("RemoveHero2") && ButtonNamed("CampaignHire") && Saved().coins==gold,
                "Cancel or alliance return changed selected allies or gold");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("EpisodeSelectSquad");
            Require(SkillDetailText("Difficulty")=="Эксперт","Hire flow lost the selected mission");
        }
    }
}
#endif
