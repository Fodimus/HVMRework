#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignExpertRaidCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignExpertRaidCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareExpertRaid()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=205;
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.chapterAnnouncementsThrough=24;
                foreach(var stage in catalog.Stages.Where(s=>s.Level<3 || s.Id<=CampaignPlayerCheck.ExpertRaidStage))
                {
                    p.completedStages.Add(stage.Id);
                    p.CampaignStageStars.RecordStageStars(stage.Id,3);
                }
                p.landingMap=LandingMap.Chapter; p.mapChapter=24; p.mapDifficulty=3;
                p.energy=53;
                p.Hero(1).stars=6; p.Hero(2).stars=10; p.Hero(45).stars=15;
                var ledger=p.PlayerJourneyPetProgress.EnsurePetSystem();
                ledger.roster.Add(new PetProgress{id=5102,level=3,rank=1,stars=1});
                ledger.roster.Add(new PetProgress{id=5103,level=2,rank=1,stars=1});
            });
        }

        internal IEnumerator ExpertRaidScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.ExpertRaidStage);
            var stages=CampaignPlayerCheck.ButtonNamed("Stage"+CampaignPlayerCheck.ExpertRaidStage).GetComponentInParent<ScrollRect>();
            stages.verticalNormalizedPosition=1;
            Canvas.ForceUpdateCanvases();
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Stage"+CampaignPlayerCheck.ExpertRaidStage);
            yield return CampaignPlayerCheck.AwaitButton("StageAutoBattle");
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Difficulty")=="Эксперт" && CampaignCollectionSkillCheck.SkillDetailText("Cost")=="24","Wrong late mission context");
            if(core.checkMode=="expert-raid")
            {
                long initialGold=core.Saved().coins;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RaidMultiple");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RaidHelpText").Contains("VIP") && core.Saved().energy==53,"Guest multi-raid bypassed its gate");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissRaidHelp");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StageAutoBattle");
                int paid=int.Parse(CampaignCollectionSkillCheck.SkillDetailText("RaidGold").TrimStart('+'));
                CampaignPlayerCheck.Require(core.Saved().energy==29 && core.Saved().coins==initialGold+paid && core.Saved().autoBattleSequence==1,
                    "Expert raid receipt did not match the wallet");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("expert-raid-receipt.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Loot100");
                CampaignPlayerCheck.Require(!string.IsNullOrEmpty(CampaignCollectionSkillCheck.SkillDetailText("ItemName")) && CampaignCollectionSkillCheck.SkillDetailText("Owned").Contains("В наличии"),
                    "Bonus tooltip missing");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissTooltip");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RepeatRaid");
                CampaignPlayerCheck.Require(core.Saved().energy==5 && core.Saved().autoBattleSequence==2,"Repeat did not settle exactly once");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RepeatRaid");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RaidHelpText")=="Недостаточно энергии" && core.Saved().autoBattleSequence==2,"Repeat without energy");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissRaidHelp");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectRaid");
                CampaignPlayerCheck.Require(!GameObject.Find("RaidReceipt") && CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad"),"Raid did not return to its own card");
            }
            CampaignPlayerCheck.Require(core.Saved().energy==5 && core.Saved().autoBattleSequence==2,"Expert raid changed on reopen");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            var panel=CampaignPlayerCheck.ButtonNamed("Role0").transform.parent;
            var roster=panel.Find("Heroes").GetComponent<ScrollRect>().content;
            var stars=roster.GetComponentsInChildren<RawImage>();
            CampaignPlayerCheck.Require(stars.Count(x=>x.name=="TierTwoStar")==6 && stars.Count(x=>x.name=="TierThreeStar")==5,
                "Wrong visual tiers for six, ten or fifteen stars");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SquadPetSlot");
            if(core.checkMode=="expert-raid")
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PickPet5102");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CancelSquadPet");
                CampaignPlayerCheck.Require(core.Saved().pets.activePetId==0,"Cancelled pet was committed");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SquadPetSlot");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PickPet5102");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("expert-pet-choose.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ApplySquadPet");
            }
            else
            {
                CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.SelectedCampaignPet()?.Id==5102,"Active battle pet lost on restart");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PickPet5102");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ApplySquadPet");
                CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.SelectedCampaignPet()==null,"Removed companion stayed active");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Close");
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.ExpertRaidStage);
            CampaignPlayerCheck.Require(!CampaignProgress.Pending(core.Saved()) && core.Saved().autoBattleSequence==2,"Returning paid or started a fight");
        }
    }
}
#endif
