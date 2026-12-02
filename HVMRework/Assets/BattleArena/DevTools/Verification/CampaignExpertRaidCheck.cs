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
    public sealed partial class CampaignPlayerCheck
    {
        const int ExpertRaidStage = 2236;

        void PrepareExpertRaid()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=205;
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.chapterAnnouncementsThrough=24;
                foreach(var stage in catalog.Stages.Where(s=>s.Level<3 || s.Id<=ExpertRaidStage))
                {
                    p.completedStages.Add(stage.Id);
                    p.RecordStageStars(stage.Id,3);
                }
                p.landingMap=LandingMap.Chapter; p.mapChapter=24; p.mapDifficulty=3;
                p.energy=53;
                p.Hero(1).stars=6; p.Hero(2).stars=10; p.Hero(45).stars=15;
                var ledger=p.EnsurePetSystem();
                ledger.roster.Add(new PetProgress{id=5102,level=3,rank=1,stars=1});
                ledger.roster.Add(new PetProgress{id=5103,level=2,rank=1,stars=1});
            });
        }

        IEnumerator ExpertRaidScenario()
        {
            yield return AwaitButton("Stage"+ExpertRaidStage);
            var stages=ButtonNamed("Stage"+ExpertRaidStage).GetComponentInParent<ScrollRect>();
            stages.verticalNormalizedPosition=1;
            Canvas.ForceUpdateCanvases();
            yield return PressVisibleWindowButton("Stage"+ExpertRaidStage);
            yield return AwaitButton("StageAutoBattle");
            Require(SkillDetailText("Difficulty")=="Эксперт" && SkillDetailText("Cost")=="24","Wrong late mission context");
            if(checkMode=="expert-raid")
            {
                long initialGold=Saved().coins;
                yield return PressVisibleWindowButton("RaidMultiple");
                Require(SkillDetailText("RaidHelpText").Contains("VIP") && Saved().energy==53,"Guest multi-raid bypassed its gate");
                yield return PressVisibleWindowButton("DismissRaidHelp");
                yield return PressVisibleWindowButton("StageAutoBattle");
                int paid=int.Parse(SkillDetailText("RaidGold").TrimStart('+'));
                Require(Saved().energy==29 && Saved().coins==initialGold+paid && Saved().autoBattleSequence==1,
                    "Expert raid receipt did not match the wallet");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("expert-raid-receipt.png");
                yield return PressVisibleWindowButton("Loot100");
                Require(!string.IsNullOrEmpty(SkillDetailText("ItemName")) && SkillDetailText("Owned").Contains("В наличии"),
                    "Bonus tooltip missing");
                yield return PressVisibleWindowButton("DismissTooltip");
                yield return PressVisibleWindowButton("RepeatRaid");
                Require(Saved().energy==5 && Saved().autoBattleSequence==2,"Repeat did not settle exactly once");
                yield return PressVisibleWindowButton("RepeatRaid");
                Require(SkillDetailText("RaidHelpText")=="Недостаточно энергии" && Saved().autoBattleSequence==2,"Repeat without energy");
                yield return PressVisibleWindowButton("DismissRaidHelp");
                yield return PressVisibleWindowButton("CollectRaid");
                Require(!GameObject.Find("RaidReceipt") && ButtonNamed("EpisodeSelectSquad"),"Raid did not return to its own card");
            }
            Require(Saved().energy==5 && Saved().autoBattleSequence==2,"Expert raid changed on reopen");
            yield return PressVisibleWindowButton("EpisodeSelectSquad");
            var panel=ButtonNamed("Role0").transform.parent;
            var roster=panel.Find("Heroes").GetComponent<ScrollRect>().content;
            var stars=roster.GetComponentsInChildren<RawImage>();
            Require(stars.Count(x=>x.name=="TierTwoStar")==6 && stars.Count(x=>x.name=="TierThreeStar")==5,
                "Wrong visual tiers for six, ten or fifteen stars");
            yield return PressVisibleWindowButton("SquadPetSlot");
            if(checkMode=="expert-raid")
            {
                yield return PressVisibleWindowButton("PickPet5102");
                yield return PressVisibleWindowButton("CancelSquadPet");
                Require(Saved().pets.activePetId==0,"Cancelled pet was committed");
                yield return PressVisibleWindowButton("SquadPetSlot");
                yield return PressVisibleWindowButton("PickPet5102");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("expert-pet-choose.png");
                yield return PressVisibleWindowButton("ApplySquadPet");
            }
            else
            {
                Require(Saved().SelectedCampaignPet()?.Id==5102,"Active battle pet lost on restart");
                yield return PressVisibleWindowButton("PickPet5102");
                yield return PressVisibleWindowButton("ApplySquadPet");
                Require(Saved().SelectedCampaignPet()==null,"Removed companion stayed active");
            }
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("Close");
            yield return AwaitButton("Stage"+ExpertRaidStage);
            Require(!CampaignProgress.Pending(Saved()) && Saved().autoBattleSequence==2,"Returning paid or started a fight");
        }
    }
}
#endif
