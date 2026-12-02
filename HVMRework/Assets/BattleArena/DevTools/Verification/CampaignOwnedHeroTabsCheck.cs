#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignOwnedHeroTabsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignOwnedHeroTabsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareUnlockedWardrobe()
        {
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>p.skinsUnlocked=true);
        }

        internal void PrepareOwnedHeroTabs()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.chapterAnnouncementsThrough=1;
                p.completedStages.Add(1);
                p.claimedCampaignQuests.Add(40001);
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=core.checkMode.EndsWith("-15")?15:14;
                p.skinsUnlocked=core.checkMode.EndsWith("-unlocked");
                p.Hero(1).equipment=new[]{102};
                p.AddItem(101,2);
                if(p.skinsUnlocked) p.HeroRunesComponent.AddLooseRune(2,1,1,3);
                p.landingMap=LandingMap.City;
            });
        }

        internal IEnumerator OwnedHeroTabsScenario()
        {
            var saved=core.Saved();
            bool wardrobe=saved.teamLevel>=15 || saved.skinsUnlocked;
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityHeroes");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero2");
            void CheckFrame(string id,int x,bool active)
            {
                var face=GameObject.Find("CollectionHero/Window/HeroTabs/"+id+"Face").GetComponent<RawImage>();
                CampaignPlayerCheck.Require(face.rectTransform.anchoredPosition.x==x &&
                    face.texture.name==(active?"HeroTabSelected":"HeroTabNormal"),"Wrong tab frame: "+id);
            }
            CheckFrame("HeroSkillsTabButton",289,true);
            CheckFrame("HeroInfoTabButton",wardrobe?365:327,false);
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,false);
            CampaignPlayerCheck.Require((CampaignPlayerCheck.ButtonNamed("HeroAppearanceTab")!=null)==wardrobe,"Wardrobe access ignores the profile gate");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroInfoTabButton");
            CheckFrame("HeroInfoTabButton",wardrobe?365:327,true);
            CampaignPlayerCheck.Require(GameObject.Find("Summary"),"Hero overview did not open");
            if(wardrobe)
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroAppearanceTab");
                yield return CampaignPlayerCheck.AwaitButton("PreviewHeroLook_HeroArrow_rare_1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("AppearanceRunesTab");
            }
            else yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroRunesTabButton");
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,true);
            CampaignPlayerCheck.Require(GameObject.Find("HeroRuneTree"),"Missing rune tree on the owned Arrow");
            yield return new WaitForSecondsRealtime(.35f); core.Capture("owned-arrow-runes.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroRuneInformation");
            CampaignPlayerCheck.Require(GameObject.Find("RuneBonuses").GetComponent<Text>().text.Contains("нет рун"),"Wrong hero rune bonus");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CloseHeroRuneSummary");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroRuneInformation");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroRuneInventory");
            var bag=GameObject.Find("Backpack/Window").transform;
            CampaignPlayerCheck.Require(saved.skinsUnlocked?GameObject.Find("RuneCount").GetComponent<Text>().text=="3":
                bag.Find("Empty").GetComponent<Text>().text=="Руны отсутствуют","Wrong rune inventory");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,true);
            CampaignPlayerCheck.Require(GameObject.Find("CollectionHero/Window/Name").GetComponent<Text>().text=="Стрела",
                "Inventory lost the selected hero");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroSkillsTabButton");
            CheckFrame("HeroSkillsTabButton",289,true);
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero2");
            CampaignPlayerCheck.Require(core.Saved().coins==saved.coins && core.Saved().HeroRunesComponent.LooseRuneCount(2,1,1)==saved.HeroRunesComponent.LooseRuneCount(2,1,1),
                "Viewing the hero tabs changed the wallet");
        }
    }
}
#endif
