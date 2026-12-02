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
        void PrepareLateWorldMap()
        {
            var catalog=CampaignCatalog.Load();
            var gate=catalog.Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                if (!p.completedStages.Contains(gate.RequiredStageId)) p.completedStages.Add(gate.RequiredStageId);
                p.landingMap=LandingMap.World;
                p.mapChapter=24;
                p.mapDifficulty=1;
            });
        }

        IEnumerator RunWorldNavigation()
        {
            if (checkMode=="world-navigation-late")
            {
                yield return AwaitButton("WorldChapter24");
                var pan=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
                var island=GameObject.Find("Island24").GetComponent<RawImage>();
                Require(pan.horizontalNormalizedPosition>.90f && island.enabled && island.texture && island.texture.name=="Chapter24",
                    "The far end of the atlas is not visible on return.");
                float east=pan.horizontalNormalizedPosition;
                Click("WorldWest"); yield return null;
                Require(pan.horizontalNormalizedPosition<east-.035f && !GameObject.Find("Island1").GetComponent<RawImage>().texture,
                    "The full atlas failed to pan or loaded a distant island.");
                Click("WorldEast"); yield return null;
                yield return new WaitForEndOfFrame(); Capture("world-03-chapter24.png");
                Click("WorldChapter24");
                var first=CampaignCatalog.Load().Stages.First(s=>s.ChapterId==24 && s.Level==1 && s.StageNumber==1);
                yield return AwaitButton("Stage"+first.Id); Click("Stage"+first.Id);
                Require(ButtonNamed("StartBattle") && Saved().mapChapter==24, "Wrong chapter selected from the atlas.");
                yield break;
            }
            if (checkMode=="world-navigation-resume")
            {
                yield return AwaitButton("WorldChapter1");
                Require(Saved().landingMap==LandingMap.World && !ButtonNamed("WorldChapter2"),"Saved world map or chapter gate lost.");
                Click("WorldChapter1"); yield return AwaitButton("Stage1");
                Require(ButtonNamed("Stage1") && Saved().landingMap==LandingMap.Chapter, "Selected chapter was not restored.");
                yield break;
            }
            yield return AwaitButton("WorldChapter1");
            Require(Saved().landingMap==LandingMap.World && !ButtonNamed("WorldChapter2"),"The new account did not start with its single open region.");
            Click("WorldBack"); yield return AwaitButton("CityBuilding1");
            Require(Saved().landingMap==LandingMap.City,"Leaving the opening archipelago did not return to the city.");
            var city=GameObject.Find("CityPanorama").GetComponent<ScrollRect>();
            float before=city.horizontalNormalizedPosition;
            Click("CityEast"); yield return null;
            Require(city.horizontalNormalizedPosition>before+.1f && ButtonNamed("CityBuilding18"),"City pan failed.");
            Click("CityBuilding18"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("CityBuilding1");
            Click("CityWest"); yield return null;
            Click("CityBuilding7"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("CityBag"); Click("CityBag"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("CityQuests"); Click("CityQuests"); yield return AwaitButton("Back"); Click("Back");
            yield return AwaitButton("CityBuilding1");
            city=GameObject.Find("CityPanorama").GetComponent<ScrollRect>();
            var building=GameObject.Find("BuildingArt1").GetComponent<RawImage>();
            Require(building.texture && building.texture.name=="Building1","No citadel art.");
            var panorama=GameObject.Find("CityLandscape").GetComponent<RawImage>().texture;
            Require(panorama && panorama.width==2935 && panorama.height==721,"Missing or resized city panorama.");
            // Recenter the panorama with the same scroll operation available to the player.
            city.horizontalNormalizedPosition=.46f;
            yield return new WaitForEndOfFrame(); Capture("city-01.png");
            Click("CityBuilding1"); yield return AwaitButton("WorldChapter1");
            Require(!ButtonNamed("WorldChapter2") && GameObject.Find("OpeningArchipelago").GetComponent<RawImage>().texture,
                "Opening map art or chapter gate missing.");
            var locked=GameObject.Find("ChapterLock2").GetComponent<RawImage>().texture;
            Require(locked && locked.name=="ChapterLock" && !GameObject.Find("ChapterLock1"),"Chapter lock artwork.");
            yield return new WaitForEndOfFrame(); Capture("world-02.png");
            Click("WorldChapter1"); yield return AwaitButton("Stage1");
            Click("Stage1"); yield return AwaitButton("EpisodeSelectSquad");
            Click("EpisodeSelectSquad"); yield return AwaitButton("Hero2");
            Require(!ButtonNamed("StartBattle"),"The tutorial squad entered before selection.");
            Click("Close"); yield return AwaitButton("CloseChapter"); Click("CloseChapter");
            Require(Saved().landingMap==LandingMap.World,"Atlas state not committed.");
        }
    }
}
#endif
