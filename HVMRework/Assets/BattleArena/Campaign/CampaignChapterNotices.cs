using System;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Campaign
{
    [Serializable] public sealed class CampaignChapterRequirement
    {
        public int Id, TeamLevel, RequiredStage, FirstStage;
    }

    [Serializable] public sealed class CampaignChapterNotices
    {
        public CampaignChapterRequirement[] Chapters;
        public string Heading, Description, Show;
        static CampaignChapterNotices instance;
        public static CampaignChapterNotices Load() => instance ??= JsonUtility.FromJson<CampaignChapterNotices>(
            Resources.Load<TextAsset>("BattleArena/CampaignChapterNotices").text);

        public CampaignChapterRequirement For(int id)
            => id>0 && id<=Chapters.Length && Chapters[id-1].Id==id ? Chapters[id-1] : null;
    }
}

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public int chapterAnnouncementsThrough, openChapterAnnouncement;
    }

    public sealed partial class CampaignProgress
    {
        void InitializeChapterAnnouncements()
        {
            if (Profile.chapterAnnouncementsThrough!=0) return;
            Profile=store.Change(p=>
            {
                if (p.chapterAnnouncementsThrough!=0) return;
                p.chapterAnnouncementsThrough=1;
                // Versions predating notices already displayed unlocked regions on the map.
                foreach (var chapter in CampaignChapterNotices.Load().Chapters)
                    if (chapter.RequiredStage>0 && p.completedStages.Contains(chapter.RequiredStage))
                        p.chapterAnnouncementsThrough=chapter.Id;
            });
        }

        static int NextChapterNotice(PlayerJourney p)
        {
            var next=CampaignChapterNotices.Load().For(Math.Max(1,p.chapterAnnouncementsThrough)+1);
            return next!=null && p.teamLevel>=next.TeamLevel && p.completedStages.Contains(next.RequiredStage)
                ? next.Id : 0;
        }

        public int PendingChapterAnnouncement => NextChapterNotice(Profile);

        internal bool PresentChapterAnnouncement(int chapter)
        {
            if(chapter<=0 || chapter!=PendingChapterAnnouncement) return false;
            if(Profile.openChapterAnnouncement!=chapter)
                Profile=store.Change(p=>{ if(NextChapterNotice(p)==chapter) p.openChapterAnnouncement=chapter; });
            return Profile.openChapterAnnouncement==chapter;
        }

        internal bool ReadChapterAnnouncement(int chapter,bool showOnMap)
        {
            bool accepted=false;
            Profile=store.Change(p=>
            {
                if (chapter<=0 || NextChapterNotice(p)!=chapter) return;
                p.chapterAnnouncementsThrough=chapter;
                p.openChapterAnnouncement=0;
                if(showOnMap)
                {
                    p.landingMap=LandingMap.Chapter;
                    p.mapChapter=chapter;
                    p.mapDifficulty=1;
                }
                accepted=true;
            });
            return accepted;
        }
    }
}

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        Action dismissChapterNotice;

        bool ShowChapterAnnouncement(Action dismissed)
        {
            int chapter=progress.PendingChapterAnnouncement;
            if (!progress.PresentChapterAnnouncement(chapter)) return false;
            current=Screen.ChapterNotice;
            void Close(bool enter)
            {
                if (current!=Screen.ChapterNotice || !progress.ReadChapterAnnouncement(chapter,enter)) return;
                dismissChapterNotice=null;
                if (enter)
                {
                    current=Screen.World;
                    DrawWorldMap();
                    view.HighlightCampaignChapter(chapter,()=>{ if(current==Screen.World) SelectWorldChapter(chapter); });
                }
                else dismissed();
            }
            dismissChapterNotice=()=>Close(false);
            view.ShowChapterAnnouncement(chapter,dismissChapterNotice,()=>Close(true));
            return true;
        }

        void NoticeOnCampaignMap()
        {
            int chapter=progress.PendingChapterAnnouncement;
            if (chapter>0) progress.ReadChapterAnnouncement(chapter,false);
        }
    }
}
