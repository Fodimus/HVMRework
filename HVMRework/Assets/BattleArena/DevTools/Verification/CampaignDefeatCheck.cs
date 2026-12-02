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
    internal sealed class CampaignDefeatCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDefeatCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareCampaignDefeat()
        {
            if(core.checkMode.EndsWith("-cold") || File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var stage=catalog.Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
            var region=CampaignChapterNotices.Load().For(24);
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true; p.sideIntroductionLinesRead=2;
                p.chapterAnnouncementsThrough=24;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=region.TeamLevel;
                p.claimedCampaignQuests.Add(40001);
                foreach(var earlier in catalog.Stages.Where(s=>s.ChapterId<24 && s.Level==1)) p.completedStages.Add(earlier.Id);
                p.Hero(1).level=2; p.Hero(1).equipment=new[]{102};
                p.SetTeam(new[]{1});
                p.AddItem(290,1);
                p.mapChapter=24; p.landingMap=LandingMap.Chapter;
            });
            ProfileStores.OpenProgress(catalog,core.folder).Enter(stage);
        }

        internal IEnumerator RunCampaignDefeat()
        {
            var stage=CampaignCatalog.Load().Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
            if(core.checkMode.EndsWith("-cold"))
            {
                yield return CampaignPlayerCheck.AwaitButton("Stage"+stage.Id);
                var saved=core.Saved();
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(saved) && !saved.completedStages.Contains(stage.Id) && saved.GetItemCount(290)==1,
                    "Restart replayed or rewarded the failed attempt");
                yield break;
            }
            var sample=PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now);
            sample.pets=new PetLedger();
            var catalog=PetCatalog.Load();
            var target=catalog.Get(5101);
            var pet=new PetProgress { id=target.Id,rank=1,level=1,equippedMask=62 };
            int needed=catalog.Equipment(target,1,0).MaterialValue;
            sample.AddItem(target.StoneItemId,needed);
            sample.pets.powerScrolls=needed-1;
            CampaignPlayerCheck.Require(!PetDevelopment.HasGearMaterials(sample,target,pet),"A pet's own quanta must not count as gear materials");
            sample.AddItem(catalog.All.First(other=>other.StoneItemId!=target.StoneItemId).StoneItemId,1);
            CampaignPlayerCheck.Require(PetDevelopment.HasGearMaterials(sample,target,pet),"A foreign quantum can complete the gear material requirement");
            pet.equippedMask=63;
            CampaignPlayerCheck.Require(!PetDevelopment.HasGearMaterials(sample,target,pet),"A fully equipped pet must not suggest gear");
            Time.timeScale=6;
            float timeout=Time.realtimeSinceStartup+55;
            while(!CampaignPlayerCheck.ButtonNamed("DefeatEvolution") && Time.realtimeSinceStartup<timeout) yield return null;
            Time.timeScale=1;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("DefeatEvolution") && CampaignPlayerCheck.ButtonNamed("DefeatExperience").interactable && CampaignPlayerCheck.ButtonNamed("DefeatSkills").interactable &&
                CampaignPlayerCheck.ButtonNamed("DefeatEquipment") && GameObject.Find("DefeatEnchantment") &&
                !GameObject.Find("DefeatEnchantment").GetComponent<Button>().interactable,
                "Loss advice did not reflect the surviving profile resources and skills");
            var settled=core.Saved();
            CampaignPlayerCheck.Require(!CampaignProgress.Pending(settled) && !settled.completedStages.Contains(stage.Id),"Loss was not settled");
            yield return new WaitForEndOfFrame();
            core.Capture("campaign-defeat.png",UnityEngine.Screen.width,UnityEngine.Screen.height);
            if(core.checkMode.EndsWith("-skills"))
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DefeatSkills");
                yield return CampaignPlayerCheck.AwaitButton("Experience");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            }
            else yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Next");
            yield return CampaignPlayerCheck.AwaitButton("Stage"+stage.Id);
            CampaignPlayerCheck.Require(core.Saved().coins==settled.coins && core.Saved().GetItemCount(290)==1,"Inspecting advice spent resources");
        }
    }
}
#endif
