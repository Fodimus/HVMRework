using System;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Tables;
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
