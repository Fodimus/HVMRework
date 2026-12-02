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
    internal sealed class CampaignChapterNoticeCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignChapterNoticeCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareChapterNotice()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            int chapter=core.checkMode.Contains("-24-") ? 24 : 2;
            var entry=CampaignChapterNotices.Load().For(chapter);
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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
                p.landingMap=core.checkMode.EndsWith("-map",StringComparison.Ordinal) ? LandingMap.World : LandingMap.City;
            });
        }

        internal IEnumerator ChapterNoticeScenario()
        {
            int chapter=core.checkMode.Contains("-24-") ? 24 : 2;
            var data=CampaignChapterNotices.Load();
            var stages=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(data.Chapters.Length==24,"Expected 24 regions.");
            for (int n=2;n<=24;n++)
            {
                var entry=data.For(n);
                CampaignPlayerCheck.Require(entry!=null && stages.TryGetStage(entry.FirstStage,out var first) && first.ChapterId==n &&
                    first.Level==1 && first.RequiredStageId==entry.RequiredStage && entry.TeamLevel>0 &&
                    GameAssets.Load<Texture2D>("BattleArena/Presentation/ChapterNotices/Chapter"+n),"Chapter link or icon "+n);
            }
            int stage=data.For(chapter).FirstStage;
            if(core.checkMode.EndsWith("-map",StringComparison.Ordinal))
            {
                yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+chapter);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("WorldChapter"+chapter) && !GameObject.Find("ChapterUnlockLock") &&
                    !GameObject.Find("ChapterLock"+chapter) && !CampaignPlayerCheck.ButtonNamed("ShowChapter") && !CampaignPlayerCheck.ButtonNamed("Stage"+stage) &&
                    core.Saved().landingMap==LandingMap.World && core.Saved().chapterAnnouncementsThrough==chapter,
                    "An already open map must unlock the chapter without an announcement or a forced selection");
                CampaignPlayerCheck.Click("WorldChapter"+chapter);
                yield return CampaignPlayerCheck.AwaitButton("Stage"+stage);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage"+stage),"A silently unlocked chapter must accept normal map input");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("ShowChapter");
            var banner=CampaignPlayerCheck.ButtonNamed("ShowChapter")?.transform.parent;
            CampaignPlayerCheck.Require(banner && banner.Find("ChapterIcon").GetComponent<RawImage>().texture &&
                banner.Find("Description").GetComponent<Text>().text.Contains("глава "+chapter) &&
                core.Saved().openChapterAnnouncement==chapter && core.Saved().chapterAnnouncementsThrough==chapter-1,"Chapter notice did not restore");
            var icon=banner.Find("ChapterIcon").GetComponent<RawImage>();
            var iconSize=icon.rectTransform.rect.size;
            CampaignPlayerCheck.Require(Mathf.Abs(iconSize.x/iconSize.y-(float)icon.texture.width/icon.texture.height)<.001f &&
                iconSize.x<=200.01f && iconSize.y<=136.01f,"Chapter art must preserve its source aspect ratio");
            yield return new WaitForEndOfFrame();
            core.Capture("chapter-"+chapter+"-notice.png");
            if(core.checkMode.EndsWith("-open",StringComparison.Ordinal)) yield break;
            CampaignPlayerCheck.Click("ShowChapter");
            var scroll=GameObject.Find("CampaignAtlas").GetComponent<ScrollRect>();
            var fog=GameObject.Find("CampaignFog").GetComponent<RawImage>().material;
            var island=GameObject.Find("Island"+chapter).GetComponent<RawImage>();
            var openingLock=GameObject.Find("ChapterUnlockLock").GetComponent<RawImage>();
            float startX=scroll.content.anchoredPosition.x;
            CampaignPlayerCheck.Require(!scroll.horizontal && island.color.a==0 && openingLock.color.a==1 &&
                fog.IsKeywordEnabled("CHAPTER_REVEAL") && fog.GetTexture("_PreviousReveal") &&
                !GameObject.Find("Region"+chapter+"Star0"),"The reveal must start with a locked island under its own fog");
            float until=Time.realtimeSinceStartup+7;
            while(openingLock && island.color.a<.1f && Time.realtimeSinceStartup<until) yield return null;
            CampaignPlayerCheck.Require(openingLock && openingLock.rectTransform.localScale.x>1 && openingLock.color.a>0 && island.color.a>0 &&
                island.enabled && island.texture && fog.GetVector("_ChapterLight").y>0 &&
                Mathf.Abs(startX-scroll.content.anchoredPosition.x)>2 && !CampaignPlayerCheck.ButtonNamed("Stage"+stage),
                "Camera, lock, island artwork and regional light must animate before the mission drawer");
            core.Capture("chapter-"+chapter+"-reveal.png");
            yield return CampaignPlayerCheck.AwaitButton("Stage"+stage);
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage"+stage) && core.Saved().landingMap==LandingMap.Chapter && core.Saved().mapChapter==chapter &&
                core.Saved().openChapterAnnouncement==0 && core.Saved().chapterAnnouncementsThrough==chapter,
                "Show must focus the world map, open the right mission list and consume the alert once");
            yield return new WaitForEndOfFrame(); core.Capture("chapter-"+chapter+"-stages.png");
            if(chapter==24)
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StageTrophy"+stage+"_0");
                yield return new WaitForSecondsRealtime(.34f);
                CampaignPlayerCheck.Require(GameObject.Find("ItemLevel") && GameObject.Find("Owned").GetComponent<Text>().text.Contains("/") &&
                    GameObject.Find("ItemDescription"),"Fragment inspection must show level, live stock and recipe requirement");
                core.Capture("chapter-24-map-trophy.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissTooltip");
            }
            CampaignPlayerCheck.Click("Stage"+stage); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(GameObject.Find("ChapterLabel").GetComponent<Text>().text=="Глава "+chapter+":","Wrong chapter label");
            yield return new WaitForEndOfFrame(); core.Capture("chapter-"+chapter+"-mission.png");
            CampaignPlayerCheck.Click("EpisodeSelectSquad"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle"),"Mission did not reach party selection");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("Close"); CampaignPlayerCheck.Click("Close"); yield return CampaignPlayerCheck.AwaitButton("Stage"+stage);
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ShowChapter") && core.Saved().openChapterAnnouncement==0,"Notice repeated");
        }
    }
}
#endif
