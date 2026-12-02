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
    internal sealed class CampaignNavigationCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignNavigationCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareLateWorldMap()
        {
            var catalog=CampaignCatalog.Load();
            var gate=catalog.Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                if (!p.completedStages.Contains(gate.RequiredStageId)) p.completedStages.Add(gate.RequiredStageId);
                p.landingMap=LandingMap.World;
                p.mapChapter=24;
                p.mapDifficulty=1;
            });
        }

        internal IEnumerator RunWorldNavigation()
        {
            if (core.checkMode=="world-navigation-late")
            {
                yield return CampaignPlayerCheck.AwaitButton("WorldChapter24");
                var pan=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
                var island=GameObject.Find("Island24").GetComponent<RawImage>();
                CampaignPlayerCheck.Require(pan.horizontalNormalizedPosition>.90f && island.enabled && island.texture && island.texture.name=="Chapter24",
                    "The far end of the atlas is not visible on return.");
                float east=pan.horizontalNormalizedPosition;
                CampaignPlayerCheck.Click("WorldWest"); yield return null;
                CampaignPlayerCheck.Require(pan.horizontalNormalizedPosition<east-.035f && !GameObject.Find("Island1").GetComponent<RawImage>().texture,
                    "The full atlas failed to pan or loaded a distant island.");
                CampaignPlayerCheck.Click("WorldEast"); yield return null;
                yield return new WaitForEndOfFrame(); core.Capture("world-03-chapter24.png");
                CampaignPlayerCheck.Click("WorldChapter24");
                var first=CampaignCatalog.Load().Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
                yield return CampaignPlayerCheck.AwaitButton("Stage"+first.Id); CampaignPlayerCheck.Click("Stage"+first.Id);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle") && core.Saved().mapChapter==24, "Wrong chapter selected from the atlas.");
                yield break;
            }
            if (core.checkMode=="world-navigation-resume")
            {
                yield return CampaignPlayerCheck.AwaitButton("WorldChapter1");
                CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.World && !CampaignPlayerCheck.ButtonNamed("WorldChapter2"),"Saved world map or chapter gate lost.");
                CampaignPlayerCheck.Click("WorldChapter1"); yield return CampaignPlayerCheck.AwaitButton("Stage1");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage1") && core.Saved().landingMap==LandingMap.Chapter, "Selected chapter was not restored.");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter1");
            CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.World && !CampaignPlayerCheck.ButtonNamed("WorldChapter2"),"The new account did not start with its single open region.");
            CampaignPlayerCheck.Click("WorldBack"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.City,"Leaving the opening archipelago did not return to the city.");
            var city=GameObject.Find("CityPanorama").GetComponent<ScrollRect>();
            float before=city.horizontalNormalizedPosition;
            CampaignPlayerCheck.Click("CityEast"); yield return null;
            CampaignPlayerCheck.Require(city.horizontalNormalizedPosition>before+.1f && CampaignPlayerCheck.ButtonNamed("CityBuilding18"),"City pan failed.");
            CampaignPlayerCheck.Click("CityBuilding18"); yield return CampaignPlayerCheck.AwaitButton("Back"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            CampaignPlayerCheck.Click("CityWest"); yield return null;
            CampaignPlayerCheck.Click("CityBuilding7"); yield return CampaignPlayerCheck.AwaitButton("Back"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag"); CampaignPlayerCheck.Click("CityBag"); yield return CampaignPlayerCheck.AwaitButton("Back"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityQuests"); CampaignPlayerCheck.Click("CityQuests"); yield return CampaignPlayerCheck.AwaitButton("Back"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            city=GameObject.Find("CityPanorama").GetComponent<ScrollRect>();
            var building=GameObject.Find("BuildingArt1").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(building.texture && building.texture.name=="Building1","No citadel art.");
            var panorama=GameObject.Find("CityLandscape").GetComponent<RawImage>().texture;
            CampaignPlayerCheck.Require(panorama && panorama.width==2935 && panorama.height==721,"Missing or resized city panorama.");
            // Recenter the panorama with the same scroll operation available to the player.
            city.horizontalNormalizedPosition=.46f;
            yield return new WaitForEndOfFrame(); core.Capture("city-01.png");
            CampaignPlayerCheck.Click("CityBuilding1"); yield return CampaignPlayerCheck.AwaitButton("WorldChapter1");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("WorldChapter2") && GameObject.Find("OpeningArchipelago").GetComponent<RawImage>().texture,
                "Opening map art or chapter gate missing.");
            var locked=GameObject.Find("ChapterLock2").GetComponent<RawImage>().texture;
            CampaignPlayerCheck.Require(locked && locked.name=="ChapterLock" && !GameObject.Find("ChapterLock1"),"Chapter lock artwork.");
            yield return new WaitForEndOfFrame(); core.Capture("world-02.png");
            CampaignPlayerCheck.Click("WorldChapter1"); yield return CampaignPlayerCheck.AwaitButton("Stage1");
            CampaignPlayerCheck.Click("Stage1"); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Click("EpisodeSelectSquad"); yield return CampaignPlayerCheck.AwaitButton("Hero2");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("StartBattle"),"The tutorial squad entered before selection.");
            CampaignPlayerCheck.Click("Close"); yield return CampaignPlayerCheck.AwaitButton("CloseChapter"); CampaignPlayerCheck.Click("CloseChapter");
            CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.World,"Atlas state not committed.");
        }
    }
}
#endif
