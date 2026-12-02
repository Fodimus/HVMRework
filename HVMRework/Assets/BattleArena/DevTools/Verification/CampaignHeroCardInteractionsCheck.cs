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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareHeroCardInteractions()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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

        IEnumerator HeroCardInteractions()
        {
            bool cold=checkMode.EndsWith("-cold");
            yield return PressVisibleWindowButton("CityHeroes");
            yield return PressVisibleWindowButton("CollectionHero1");
            var panel=GameObject.Find("CollectionHero/Window").transform;
            Require(panel.Find("HeroStage_vast") && panel.Find("HeroStand_vast") && panel.Find("HeroLevel"),
                "Thunder lacks his authored stage, stand or level");
            if(cold)
            {
                Require(Saved().Hero(1).SkillLevelOverride(10)==2 && !ButtonNamed("TrainHeroSkill10"),"Skill upgrade was lost or offered twice after restart");
                Require(Saved().Hero(1).selectedAppearance=="HeroThunder" &&
                    panel.Find("AnimatedFigure").GetComponent<RawImage>().texture.name=="1_idle","The base costume was lost on restart");
                yield return PressVisibleWindowButton("HeroAppearanceTab");
                yield return PressVisibleWindowButton("PreviewHeroLook_HeroThunder_rare_1");
                yield return PressVisibleWindowButton("WearHeroLook");
                yield return AwaitButton("HeroEquipment");
                Require(Saved().Hero(1).selectedAppearance=="HeroThunder_rare_1" &&
                    GameObject.Find("CollectionHero/Window/AnimatedFigure").GetComponent<RawImage>().texture.name=="1_rare_1_idle",
                    "Could not switch back to the starter outfit");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("CityHeroes");
                yield break;
            }
            yield return PressVisibleWindowButton("GreetHero");
            var actor=panel.Find("AnimatedFigure").GetComponent<RawImage>();
            Require(actor.texture.name=="1_rare_1_cheer","Tapping Thunder did not play the observed costume's Cheer clip");
            var pose=actor.uvRect;
            yield return new WaitForSecondsRealtime(.24f);
            Require(actor.uvRect!=pose,"Cheer did not advance frames");
            Capture("collection-thunder-greeting.png");
            yield return PressVisibleWindowButton("HeroExperience");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("HeroEquipment");
            var start=Saved();
            yield return PressVisibleWindowButton("TrainHeroSkill10");
            Require(Saved().Hero(1).SkillLevelOverride(10)==2 && Saved().coins<start.coins && Saved().skillPoints==start.skillPoints-1,
                "Training from the hero card did not debit exactly one skill point");
            yield return PressVisibleWindowButton("HeroAppearanceTab");
            yield return PressVisibleWindowButton("PreviewHeroLook_HeroThunder");
            yield return PressVisibleWindowButton("WearHeroLook");
            yield return AwaitButton("HeroEquipment");
            Require(Saved().Hero(1).selectedAppearance=="HeroThunder" &&
                GameObject.Find("CollectionHero/Window/AnimatedFigure").GetComponent<RawImage>().texture.name=="1_idle",
                "The equipped base costume did not reach the card");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("CollectionHero2");
            panel=GameObject.Find("CollectionHero/Window").transform;
            Require(panel.Find("HeroStage_forest") && panel.Find("HeroStand_forest"),"Arrow lacks the forest from the web reference");
            Require(panel.Find("AnimatedFigure").GetComponent<RawImage>().texture.name=="2_rare_1_idle","Arrow is missing her green cap");
            yield return PressVisibleWindowButton("HeroInfoTabButton");
            Require(GameObject.Find("HeroInfoList") && GameObject.Find("Summary"),"Missing inline general information");
            yield return PressVisibleWindowButton("OpenHeroPotential");
            Require(GameObject.Find("OverviewTip/Hint").GetComponent<Text>().text.Contains("52") &&
                !GameObject.Find("HeroPotential"),"A low-level hero card must show the original team-level gate.");
            yield return PressVisibleWindowButton("DismissOverviewTip");
            yield return new WaitForSecondsRealtime(.45f);
            Capture("collection-arrow-card.png");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("CollectionHero39");
            panel=GameObject.Find("CollectionHero/Window").transform;
            actor=panel.Find("AnimatedFigure").GetComponent<RawImage>();
            yield return PressVisibleWindowButton("GreetHero");
            Require(actor.texture.name=="39_cheer","Alchemist did not use the recovered non-starter animation");
            var manifest=GameAssets.Load<TextAsset>("BattleArena/Presentation/HeroCheers/Clips");
            var clip=JsonUtility.FromJson<global::BattleArena.Presentation.MotionClips>(manifest.text).clips.Single(c=>c.unitId==39);
            yield return new WaitForSecondsRealtime(2.15f*clip.duration);
            Require(actor.texture.name=="39_cheer","Greeting ended before the third repetition");
            yield return new WaitForSecondsRealtime(clip.duration+ .2f);
            Require(actor.texture.name=="39_idle","The figure did not return to Idle after the third greeting");
            Capture("collection-alchemist-card.png");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityHeroes");
        }
    }
}
#endif
