#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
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
        void PrepareChapterNotice()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            int chapter=checkMode.Contains("-24-") ? 24 : 2;
            var entry=CampaignChapterNotices.Load().For(chapter);
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.chapterAnnouncementsThrough=chapter-1;
                foreach(var stage in CampaignCatalog.Load().Stages.Where(s=>s.ChapterId<chapter && s.Level==1))
                    if(!p.completedStages.Contains(stage.Id)) p.completedStages.Add(stage.Id);
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=entry.TeamLevel;
                p.claimedCampaignQuests??=new System.Collections.Generic.List<int>();
                p.claimedCampaignQuests.Add(40001);
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.mapChapter=chapter-1;
                p.landingMap=checkMode.EndsWith("-map",StringComparison.Ordinal) ? LandingMap.World : LandingMap.City;
            });
        }

        IEnumerator ChapterNoticeScenario()
        {
            int chapter=checkMode.Contains("-24-") ? 24 : 2;
            var data=CampaignChapterNotices.Load();
            var stages=CampaignCatalog.Load();
            Require(data.Chapters.Length==24,"Expected 24 regions.");
            for (int n=2;n<=24;n++)
            {
                var entry=data.For(n);
                Require(entry!=null && stages.TryGetStage(entry.FirstStage,out var first) && first.ChapterId==n &&
                    first.Level==1 && first.RequiredStageId==entry.RequiredStage && entry.TeamLevel>0 &&
                    GameAssets.Load<Texture2D>("BattleArena/Presentation/ChapterNotices/Chapter"+n),"Chapter link or icon "+n);
            }
            int stage=data.For(chapter).FirstStage;
            if(checkMode.EndsWith("-map",StringComparison.Ordinal))
            {
                yield return AwaitButton("WorldChapter"+chapter);
                Require(ButtonNamed("WorldChapter"+chapter) && !GameObject.Find("ChapterUnlockLock") &&
                    !GameObject.Find("ChapterLock"+chapter) && !ButtonNamed("ShowChapter") && !ButtonNamed("Stage"+stage) &&
                    Saved().landingMap==LandingMap.World && Saved().chapterAnnouncementsThrough==chapter,
                    "An already open map must unlock the chapter without an announcement or a forced selection");
                Click("WorldChapter"+chapter);
                yield return AwaitButton("Stage"+stage);
                Require(ButtonNamed("Stage"+stage),"A silently unlocked chapter must accept normal map input");
                yield break;
            }
            yield return AwaitButton("ShowChapter");
            var banner=ButtonNamed("ShowChapter")?.transform.parent;
            Require(banner && banner.Find("ChapterIcon").GetComponent<RawImage>().texture &&
                banner.Find("Description").GetComponent<Text>().text.Contains("глава "+chapter) &&
                Saved().openChapterAnnouncement==chapter && Saved().chapterAnnouncementsThrough==chapter-1,"Chapter notice did not restore");
            var icon=banner.Find("ChapterIcon").GetComponent<RawImage>();
            var iconSize=icon.rectTransform.rect.size;
            Require(Mathf.Abs(iconSize.x/iconSize.y-(float)icon.texture.width/icon.texture.height)<.001f &&
                iconSize.x<=200.01f && iconSize.y<=136.01f,"Chapter art must preserve its source aspect ratio");
            yield return new WaitForEndOfFrame();
            Capture("chapter-"+chapter+"-notice.png");
            if(checkMode.EndsWith("-open",StringComparison.Ordinal)) yield break;
            Click("ShowChapter");
            var scroll=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
            var fog=GameObject.Find("CampaignFog").GetComponent<RawImage>().material;
            var island=GameObject.Find("Island"+chapter).GetComponent<RawImage>();
            var openingLock=GameObject.Find("ChapterUnlockLock").GetComponent<RawImage>();
            float startX=scroll.content.anchoredPosition.x;
            Require(!scroll.horizontal && island.color.a==0 && openingLock.color.a==1 &&
                fog.IsKeywordEnabled("CHAPTER_REVEAL") && fog.GetTexture("_PreviousReveal") &&
                !GameObject.Find("Region"+chapter+"Star0"),"The reveal must start with a locked island under its own fog");
            float until=Time.realtimeSinceStartup+7;
            while(openingLock && island.color.a<.1f && Time.realtimeSinceStartup<until) yield return null;
            Require(openingLock && openingLock.rectTransform.localScale.x>1 && openingLock.color.a>0 && island.color.a>0 &&
                island.enabled && island.texture && fog.GetVector("_ChapterLight").y>0 &&
                Mathf.Abs(startX-scroll.content.anchoredPosition.x)>2 && !ButtonNamed("Stage"+stage),
                "Camera, lock, island artwork and regional light must animate before the mission drawer");
            Capture("chapter-"+chapter+"-reveal.png");
            yield return AwaitButton("Stage"+stage);
            Require(ButtonNamed("Stage"+stage) && Saved().landingMap==LandingMap.Chapter && Saved().mapChapter==chapter &&
                Saved().openChapterAnnouncement==0 && Saved().chapterAnnouncementsThrough==chapter,
                "Show must focus the world map, open the right mission list and consume the alert once");
            yield return new WaitForEndOfFrame(); Capture("chapter-"+chapter+"-stages.png");
            if(chapter==24)
            {
                yield return PressVisibleWindowButton("StageTrophy"+stage+"_0");
                yield return new WaitForSecondsRealtime(.34f);
                Require(GameObject.Find("ItemLevel") && GameObject.Find("Owned").GetComponent<Text>().text.Contains("/") &&
                    GameObject.Find("ItemDescription"),"Fragment inspection must show level, live stock and recipe requirement");
                Capture("chapter-24-map-trophy.png");
                yield return PressVisibleWindowButton("DismissTooltip");
            }
            Click("Stage"+stage); yield return AwaitButton("EpisodeSelectSquad");
            Require(GameObject.Find("ChapterLabel").GetComponent<Text>().text=="Глава "+chapter+":","Wrong chapter label");
            yield return new WaitForEndOfFrame(); Capture("chapter-"+chapter+"-mission.png");
            Click("EpisodeSelectSquad"); yield return AwaitButton("StartBattle");
            Require(ButtonNamed("StartBattle"),"Mission did not reach party selection");
            Click("Back"); yield return AwaitButton("Close"); Click("Close"); yield return AwaitButton("Stage"+stage);
            Require(!ButtonNamed("ShowChapter") && Saved().openChapterAnnouncement==0,"Notice repeated");
        }
    }
}
#endif
