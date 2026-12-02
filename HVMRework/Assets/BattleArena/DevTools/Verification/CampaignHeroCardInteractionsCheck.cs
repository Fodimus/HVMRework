#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignHeroCardInteractionsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHeroCardInteractionsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHeroCardInteractions()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=12;
                p.skinsUnlocked=true;
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.chapterAnnouncementsThrough=1;
                p.Hero(1).equipment=new[]{102};
                p.heroes.Add(new HeroProgress{unitId=39,level=2,stars=1,rank=1});
                p.coins=50000;
                p.skillPoints=10;
                p.landingMap=LandingMap.City;
            });
        }

        internal IEnumerator HeroCardInteractions()
        {
            bool cold=core.checkMode.EndsWith("-cold");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityHeroes");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero1");
            var panel=GameObject.Find("CollectionHero/Window").transform;
            CampaignPlayerCheck.Require(panel.Find("HeroStage_vast") && panel.Find("HeroStand_vast") && panel.Find("HeroLevel"),
                "Thunder lacks his authored stage, stand or level");
            if(cold)
            {
                CampaignPlayerCheck.Require(core.Saved().Hero(1).SkillLevelOverride(10)==2 && !CampaignPlayerCheck.ButtonNamed("TrainHeroSkill10"),"Skill upgrade was lost or offered twice after restart");
                CampaignPlayerCheck.Require(core.Saved().Hero(1).selectedAppearance=="HeroThunder" &&
                    panel.Find("AnimatedFigure").GetComponent<RawImage>().texture.name=="1_idle","The base costume was lost on restart");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroAppearanceTab");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PreviewHeroLook_HeroThunder_rare_1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("WearHeroLook");
                yield return CampaignPlayerCheck.AwaitButton("HeroEquipment");
                CampaignPlayerCheck.Require(core.Saved().Hero(1).selectedAppearance=="HeroThunder_rare_1" &&
                    GameObject.Find("CollectionHero/Window/AnimatedFigure").GetComponent<RawImage>().texture.name=="1_rare_1_idle",
                    "Could not switch back to the starter outfit");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("CityHeroes");
                yield break;
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GreetHero");
            var actor=panel.Find("AnimatedFigure").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(actor.texture.name=="1_rare_1_cheer","Tapping Thunder did not play the observed costume's Cheer clip");
            var pose=actor.uvRect;
            yield return new WaitForSecondsRealtime(.24f);
            CampaignPlayerCheck.Require(actor.uvRect!=pose,"Cheer did not advance frames");
            core.Capture("collection-thunder-greeting.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroExperience");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("HeroEquipment");
            var start=core.Saved();
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("TrainHeroSkill10");
            CampaignPlayerCheck.Require(core.Saved().Hero(1).SkillLevelOverride(10)==2 && core.Saved().coins<start.coins && core.Saved().skillPoints==start.skillPoints-1,
                "Training from the hero card did not debit exactly one skill point");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroAppearanceTab");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PreviewHeroLook_HeroThunder");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("WearHeroLook");
            yield return CampaignPlayerCheck.AwaitButton("HeroEquipment");
            CampaignPlayerCheck.Require(core.Saved().Hero(1).selectedAppearance=="HeroThunder" &&
                GameObject.Find("CollectionHero/Window/AnimatedFigure").GetComponent<RawImage>().texture.name=="1_idle",
                "The equipped base costume did not reach the card");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero2");
            panel=GameObject.Find("CollectionHero/Window").transform;
            CampaignPlayerCheck.Require(panel.Find("HeroStage_forest") && panel.Find("HeroStand_forest"),"Arrow lacks the forest from the web reference");
            CampaignPlayerCheck.Require(panel.Find("AnimatedFigure").GetComponent<RawImage>().texture.name=="2_rare_1_idle","Arrow is missing her green cap");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroInfoTabButton");
            CampaignPlayerCheck.Require(GameObject.Find("HeroInfoList") && GameObject.Find("Summary"),"Missing inline general information");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("OpenHeroPotential");
            CampaignPlayerCheck.Require(GameObject.Find("OverviewTip/Hint").GetComponent<Text>().text.Contains("52") &&
                !GameObject.Find("HeroPotential"),"A low-level hero card must show the original team-level gate.");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissOverviewTip");
            yield return new WaitForSecondsRealtime(.45f);
            core.Capture("collection-arrow-card.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero39");
            panel=GameObject.Find("CollectionHero/Window").transform;
            actor=panel.Find("AnimatedFigure").GetComponent<RawImage>();
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GreetHero");
            CampaignPlayerCheck.Require(actor.texture.name=="39_cheer","Alchemist did not use the recovered non-starter animation");
            var manifest=GameAssets.Load<TextAsset>("BattleArena/Presentation/HeroCheers/Clips");
            var clip=JsonUtility.FromJson<global::BattleArena.Presentation.MotionClips>(manifest.text).clips.Single(c=>c.unitId==39);
            yield return new WaitForSecondsRealtime(2.15f*clip.duration);
            CampaignPlayerCheck.Require(actor.texture.name=="39_cheer","Greeting ended before the third repetition");
            yield return new WaitForSecondsRealtime(clip.duration+ .2f);
            CampaignPlayerCheck.Require(actor.texture.name=="39_idle","The figure did not return to Idle after the third greeting");
            core.Capture("collection-alchemist-card.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes");
        }
    }
}
#endif
