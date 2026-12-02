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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareUnlockedWardrobe()
        {
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>p.skinsUnlocked=true);
        }

        void PrepareOwnedHeroTabs()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.chapterAnnouncementsThrough=1;
                p.completedStages.Add(1);
                p.claimedCampaignQuests.Add(40001);
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=checkMode.EndsWith("-15")?15:14;
                p.skinsUnlocked=checkMode.EndsWith("-unlocked");
                p.Hero(1).equipment=new[]{102};
                p.AddItem(101,2);
                if(p.skinsUnlocked) p.AddLooseRune(2,1,1,3);
                p.landingMap=LandingMap.City;
            });
        }

        IEnumerator OwnedHeroTabsScenario()
        {
            var saved=Saved();
            bool wardrobe=saved.teamLevel>=15 || saved.skinsUnlocked;
            yield return PressVisibleWindowButton("CityHeroes");
            yield return PressVisibleWindowButton("CollectionHero2");
            void CheckFrame(string id,int x,bool active)
            {
                var face=GameObject.Find("CollectionHero/Window/HeroTabs/"+id+"Face").GetComponent<RawImage>();
                Require(face.rectTransform.anchoredPosition.x==x &&
                    face.texture.name==(active?"HeroTabSelected":"HeroTabNormal"),"Wrong tab frame: "+id);
            }
            CheckFrame("HeroSkillsTabButton",289,true);
            CheckFrame("HeroInfoTabButton",wardrobe?365:327,false);
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,false);
            Require((ButtonNamed("HeroAppearanceTab")!=null)==wardrobe,"Wardrobe access ignores the profile gate");
            yield return PressVisibleWindowButton("HeroInfoTabButton");
            CheckFrame("HeroInfoTabButton",wardrobe?365:327,true);
            Require(GameObject.Find("Summary"),"Hero overview did not open");
            if(wardrobe)
            {
                yield return PressVisibleWindowButton("HeroAppearanceTab");
                yield return AwaitButton("PreviewHeroLook_HeroArrow_rare_1");
                yield return PressVisibleWindowButton("AppearanceRunesTab");
            }
            else yield return PressVisibleWindowButton("HeroRunesTabButton");
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,true);
            Require(GameObject.Find("HeroRuneTree"),"Missing rune tree on the owned Arrow");
            yield return new WaitForSecondsRealtime(.35f); Capture("owned-arrow-runes.png");
            yield return PressVisibleWindowButton("HeroRuneInformation");
            Require(GameObject.Find("RuneBonuses").GetComponent<Text>().text.Contains("нет рун"),"Wrong hero rune bonus");
            yield return PressVisibleWindowButton("CloseHeroRuneSummary");
            yield return PressVisibleWindowButton("HeroRuneInformation");
            yield return PressVisibleWindowButton("HeroRuneInventory");
            var bag=GameObject.Find("Backpack/Window").transform;
            Require(saved.skinsUnlocked?GameObject.Find("RuneCount").GetComponent<Text>().text=="3":
                bag.Find("Empty").GetComponent<Text>().text=="Руны отсутствуют","Wrong rune inventory");
            yield return PressVisibleWindowButton("Back");
            CheckFrame("HeroRunesTabButton",wardrobe?403:365,true);
            Require(GameObject.Find("CollectionHero/Window/Name").GetComponent<Text>().text=="Стрела",
                "Inventory lost the selected hero");
            yield return PressVisibleWindowButton("HeroSkillsTabButton");
            CheckFrame("HeroSkillsTabButton",289,true);
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CollectionHero2");
            Require(Saved().coins==saved.coins && Saved().LooseRuneCount(2,1,1)==saved.LooseRuneCount(2,1,1),
                "Viewing the hero tabs changed the wallet");
        }
    }
}
#endif
