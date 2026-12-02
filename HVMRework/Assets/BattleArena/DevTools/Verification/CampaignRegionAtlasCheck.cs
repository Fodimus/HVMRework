#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareRegionAtlas()
        {
            var catalog=CampaignCatalog.Load();
            var nextRegion=CampaignChapterNotices.Load().For(21);
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                if(!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.chapterAnnouncementsThrough=20;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=nextRegion.TeamLevel;
                foreach(var stage in catalog.Stages.Where(s=>s.ChapterId<20 && s.Level==1))
                {
                    if(!p.completedStages.Contains(stage.Id)) p.completedStages.Add(stage.Id);
                    p.RecordStageStars(stage.Id,3);
                }
                p.landingMap=LandingMap.World;
                p.mapChapter=20; p.mapDifficulty=1;
            });
        }

        static void PressRegionSilhouette(int chapter)
        {
            var button=ButtonNamed("WorldIslandHit"+chapter);
            var area=(RectTransform)button.transform;
            var canvas=button.GetComponentInParent<Canvas>().rootCanvas;
            var camera=canvas.renderMode==RenderMode.ScreenSpaceOverlay?null:canvas.worldCamera;
            var pointer=new PointerEventData(EventSystem.current) { button=PointerEventData.InputButton.Left };
            var hits=new List<RaycastResult>();
            for(int y=1;y<10;y++)
            for(int x=1;x<10;x++)
            {
                var point=area.TransformPoint(new Vector3(area.rect.width*x/10,-area.rect.height*y/10));
                pointer.position=RectTransformUtility.WorldToScreenPoint(camera,point);
                hits.Clear();
                EventSystem.current.RaycastAll(pointer,hits);
                if(hits.Count==0 || ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject)!=button.gameObject) continue;
                ExecuteEvents.Execute(button.gameObject,pointer,ExecuteEvents.pointerClickHandler);
                return;
            }
            Require(false,"No visible point on the island received a genuine pointer hit for chapter "+chapter);
        }

        IEnumerator RegionAtlasScenario()
        {
            var regions=NavigationMaps.Load().Chapters;
            var first=CampaignChapterNotices.Load().For(20).FirstStage;
            if(checkMode=="campaign-atlas-restore")
            {
                yield return AwaitButton("Stage"+first);
                Require(Saved().mapChapter==20 && Saved().landingMap==LandingMap.Chapter,"Cold player lost chapter 20.");
                Click("CloseChapter"); yield return AwaitButton("WorldChapter20");
                var ocean=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
                Require(ocean.horizontalNormalizedPosition>.6f && GameObject.Find("Island20").GetComponent<RawImage>().texture,
                    "Closing the restored chapter lost its camera or coloured island.");
                yield break;
            }
            yield return AwaitButton("WorldChapter20");
            Require(ButtonNamed("WorldChapter20"),"Campaign atlas did not open on the prepared profile.");
            var scroll=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
            Canvas.ForceUpdateCanvases();
            Require(regions.Length==24 && Mathf.Abs(scroll.content.rect.width-10396*320/720f)<.1f,"Wrong panorama dimensions.");
            float extent=scroll.content.rect.width-scroll.viewport.rect.width;
            foreach(var node in regions)
            {
                float x=(node.X+node.AnchorX)*320/720f;
                string hit=(node.Id<=20?"WorldChapter":"LockedWorldChapter")+node.Id;
                var label=scroll.content.Find(hit) as RectTransform;
                Require(label && Mathf.Abs(label.anchoredPosition.x+label.rect.width/2-x)<.01f,"Wrong label anchor "+node.Id);
                scroll.horizontalNormalizedPosition=Mathf.Clamp01((x-scroll.viewport.rect.width/2)/extent);
                yield return null;
                var colored=scroll.content.Find("Island"+node.Id).GetComponent<RawImage>();
                Require(colored.enabled==(node.Id<=20),"Unexpected island colour "+node.Id);
                int sea=Mathf.Min(10,(node.X+node.AnchorX)/1024);
                Require(scroll.content.Find("Ocean"+sea).GetComponent<RawImage>().texture,"Missing sea division "+sea);
            }
            Require(!scroll.content.Find("Island1").GetComponent<RawImage>().texture,"Distant island still bound.");
            var fog=scroll.content.Find("CampaignFog").GetComponent<RawImage>();
            Require(fog.material && fog.material.shader.isSupported && fog.texture && fog.material.GetTexture("_Reveal"),
                "The moving fog or its reveal mask is missing.");
            var star=scroll.content.Find("Region19Star0").GetComponent<RawImage>();
            Require(star.texture.name=="RegionStar" && scroll.content.Find("Region20Star0").GetComponent<RawImage>().texture.name=="RegionEmptyStar",
                "A chapter star must require all three stars for every stage on one difficulty.");
            yield return new WaitForEndOfFrame(); Capture("campaign-atlas-24.png");
            Click("LockedWorldChapter24"); yield return AwaitButton("RegionLockOK");
            Require(GameObject.Find("RegionLockReason").GetComponent<Text>().text.Contains("204"),"Wrong final lock.");
            yield return new WaitForEndOfFrame(); Capture("campaign-atlas-24-lock.png");
            Click("RegionLockOK"); yield return null;
            Require(scroll.horizontalNormalizedPosition>.9f && Saved().mapChapter==20,"The locked island moved the camera or save.");
            var target=regions.Single(c=>c.Id==20);
            scroll.horizontalNormalizedPosition=Mathf.Clamp01(((target.X+target.AnchorX)*320/720f-scroll.viewport.rect.width/2)/extent);
            yield return null;
            yield return new WaitForEndOfFrame(); Capture("campaign-atlas-20.png");
            PressRegionSilhouette(20); yield return AwaitButton("Stage"+first);
            Require(Saved().landingMap==LandingMap.Chapter && GameObject.Find("Island20").GetComponent<RawImage>().texture,"Region list did not retain its island.");
            yield return new WaitForEndOfFrame(); Capture("campaign-region-20.png");
            Click("NextChapter"); yield return AwaitButton("RegionLockOK");
            Require(GameObject.Find("RegionLockReason").GetComponent<Text>().text.Contains("завершить предыдущую главу"),
                "A high enough team level must still require the preceding campaign chapter.");
            Click("RegionLockOK");
            Require(Saved().mapChapter==20,"The arrows bypassed a locked region.");
            Click("Stage"+first); yield return AwaitButton("EpisodeSelectSquad");
            Click("Close"); yield return AwaitButton("Stage"+first);
            Click("CloseChapter"); yield return AwaitButton("WorldChapter20");
            Click("WorldChapter20"); yield return AwaitButton("Stage"+first);
        }
    }
}
#endif
