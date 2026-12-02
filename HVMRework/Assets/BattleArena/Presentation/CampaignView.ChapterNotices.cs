using System;
using System.Collections;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ChapterNoticesPart
    {

        readonly CampaignView core;
        internal ChapterNoticesPart(CampaignView core) => this.core = core;
        public void ShowChapterAnnouncement(int chapter,Action close,Action show)
        {
            var copy=CampaignChapterNotices.Load();
            var panel=core.GameWindowsPart.OpenGameWindow("ChapterNotice","ChapterNotice",360,269,close);
            core.FirstEpisodePart.EpisodeModalText(panel,"Heading",copy.Heading,14,1,318,27,15);
            var icon=core.Art("ChapterNotices/Chapter"+chapter);
            float fit=Mathf.Min(200f/icon.width,136f/icon.height);
            float w=icon.width*fit,h=icon.height*fit;
            CampaignView.Picture(panel,"ChapterIcon",180-w/2,108-h/2,w,h,icon);
            core.FirstEpisodePart.EpisodeModalText(panel,"Description",copy.Description.Replace("${stage}",chapter.ToString()),
                30,176,300,46,13,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            core.GameWindowsPart.WindowButton(panel,"ShowChapter",copy.Show,"Green",120,228,120,28,show);
        }

        public void HighlightCampaignChapter(int chapter,Action after)
        {
            var scroll=core.screen ? core.screen.GetComponentInChildren<ScrollRect>() : null;
            var title=scroll ? scroll.content.Find("WorldChapter"+chapter) as RectTransform : null;
            var island=scroll ? scroll.content.Find("Island"+chapter)?.GetComponent<RawImage>() : null;
            var fog=scroll ? scroll.content.GetComponentInChildren<CampaignAtlasFog>() : null;
            if (!title || !island || !fog) { after(); return; }

            var content=scroll.content;
            var lockIcon=CampaignView.Picture(content,"ChapterUnlockLock",0,0,18,20,core.Art("City/ChapterLock"));
            var lockRect=lockIcon.rectTransform;
            float focus=title.anchoredPosition.x+title.rect.width/2;
            lockRect.pivot=new Vector2(.5f,.5f);
            lockRect.anchoredPosition=new Vector2(focus,title.anchoredPosition.y-7);
            var stars=new Transform[3];
            for(int i=0;i<stars.Length;i++)
            {
                stars[i]=content.Find("Region"+chapter+"Star"+i);
                if(stars[i]) stars[i].gameObject.SetActive(false);
            }
            var controls=scroll.transform.parent.gameObject.AddComponent<CanvasGroup>();
            controls.interactable=controls.blocksRaycasts=false;
            scroll.horizontal=false;
            island.color=new Color(1,1,1,0);
            fog.BeginChapterReveal(chapter);
            ShowOpening(cancel: core.destroyCancellationToken).Forget();

            async UniTask ShowOpening(CancellationToken cancel)
            {
                float halfWidth=scroll.viewport.rect.width/2;
                float start=-content.anchoredPosition.x+halfWidth;
                float finish=Mathf.Clamp(focus+132,halfWidth,content.rect.width-halfWidth);
                // The source camera uses a cosine interpolation and travels any distance in 480/400 seconds.
                if(!Mathf.Approximately(start,finish))
                {
                    for(float t=0;t<1.2f;t+=Time.unscaledDeltaTime)
                    {
                        if(!scroll || !scroll.gameObject.activeInHierarchy) return;
                        float blend=(1-Mathf.Cos(Mathf.PI*t/1.2f))*.5f;
                        NavigationMapView.CenterMap(scroll,Mathf.Lerp(start,finish,blend));
                        await Frames.Next(cancel);
                    }
                }
                if(!scroll || !scroll.gameObject.activeInHierarchy) return;
                NavigationMapView.CenterMap(scroll,finish);
                const float lightDuration=.85f, ramp=lightDuration/4;
                for(float t=0;t<lightDuration+ramp;t+=Time.unscaledDeltaTime)
                {
                    if(!scroll || !scroll.gameObject.activeInHierarchy) return;
                    float blend=Mathf.Clamp01(t/.5f);
                    island.color=new Color(1,1,1,blend);
                    lockIcon.color=new Color(1,1,1,1-blend);
                    lockRect.localScale=Vector3.one*(1+blend);
                    float light=Mathf.Clamp01(Mathf.Min(t/ramp,(lightDuration+ramp-t)/ramp));
                    fog.SetChapterReveal(Mathf.Clamp01(t/lightDuration),light,t);
                    await Frames.Next(cancel);
                }
                if(!scroll || !scroll.gameObject.activeInHierarchy) return;
                island.color=Color.white;
                lockIcon.gameObject.SetActive(false);
                foreach(var star in stars) if(star) star.gameObject.SetActive(true);
                fog.EndChapterReveal();
                await Frames.Realtime(.4f, cancel);
                if(!scroll || !scroll.gameObject.activeInHierarchy) return;
                scroll.horizontal=true;
                controls.interactable=controls.blocksRaycasts=true;
                after();
            }
        }
    }
}
