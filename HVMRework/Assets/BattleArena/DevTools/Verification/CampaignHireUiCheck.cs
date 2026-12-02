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
    internal sealed class CampaignHireUiCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHireUiCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareCampaignHireUi()
        {
            if(core.checkMode is "campaign-hire-join" or "campaign-hire-roster") { core.CampaignExpertRaidCheck.PrepareExpertRaid(); return; }
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.landingMap=LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
                if(core.checkMode=="campaign-hire-tutorial") return;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=9;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.CampaignStageStars.RecordStageStars(1,3);
            });
        }

        internal IEnumerator CampaignHireUiScenario()
        {
            bool guided=core.checkMode=="campaign-hire-tutorial", locked=core.checkMode=="campaign-hire-locked";
            string stageButton="Stage"+(guided?1:locked?2:CampaignPlayerCheck.ExpertRaidStage);
            yield return CampaignPlayerCheck.AwaitButton(stageButton);
            var list=CampaignPlayerCheck.ButtonNamed(stageButton).GetComponentInParent<ScrollRect>();
            if(list) { list.verticalNormalizedPosition=1; Canvas.ForceUpdateCanvases(); }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton(stageButton);
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            yield return CampaignPlayerCheck.AwaitButton(guided?"Hero2":"StartBattle");
            if(guided)
            {
                CampaignPlayerCheck.Require(!GameObject.Find("CampaignHire"),"Scripted opening squad showed hire");
                yield break;
            }
            if(locked)
            {
                var visible=GameObject.Find("CampaignHire");
                CampaignPlayerCheck.Require(visible && !visible.GetComponent<Button>().IsInteractable() && CampaignCollectionSkillCheck.SkillDetailText("CampaignHireLabel")=="Нанять",
                    "Level 9 squad did not show the locked hire control");
                yield break;
            }
            long gold=core.Saved().coins;
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RemoveHero2");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CampaignHire");
            if(core.checkMode=="campaign-hire-join")
            {
                yield return CampaignPlayerCheck.AwaitButton("HireMessageAction");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("HireMessage").Contains("в альянсе"),"Missing membership prompt");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CancelCampaignHire");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CampaignHire");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HireMessageAction");
                yield return CampaignPlayerCheck.AwaitButton("GuestLogin");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            }
            else
            {
                yield return CampaignPlayerCheck.AwaitButton("ChooseHireAlly");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("HireOwner0")=="Союзный герой","Missing foreign roster snapshot");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HireFilter1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HireFilter0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HireAlly0");
                yield return new WaitForSecondsRealtime(.55f);
                yield return new WaitForEndOfFrame(); core.Capture("campaign-hire-allies.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseHireAlly");
                yield return CampaignPlayerCheck.AwaitButton("CancelHirePayment");
                CampaignPlayerCheck.Require(long.TryParse(CampaignCollectionSkillCheck.SkillDetailText("HirePrice"),out long price) && price>=0 &&
                    CampaignCollectionSkillCheck.SkillDetailText("HireConfirmedOwner")=="Союзный герой","Confirmation discarded quoted price or owner");
                yield return new WaitForSecondsRealtime(.55f);
                yield return new WaitForEndOfFrame(); core.Capture("campaign-hire-confirm.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CancelHirePayment");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            }
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RemoveHero2") && CampaignPlayerCheck.ButtonNamed("CampaignHire") && core.Saved().coins==gold,
                "Cancel or alliance return changed selected allies or gold");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Difficulty")=="Эксперт","Hire flow lost the selected mission");
        }
    }
}
#endif
