using System;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Tables;
namespace BattleArena
{
    internal sealed class CampaignChapterNoticesComponent
    {

        readonly CampaignGame core;
        internal CampaignChapterNoticesComponent(CampaignGame core) => this.core = core;
        internal Action dismissChapterNotice;

        internal bool ShowChapterAnnouncement(Action dismissed)
        {
            int chapter=core.progress.PendingChapterAnnouncement;
            if (!core.progress.PresentChapterAnnouncement(chapter)) return false;
            core.current=CampaignGameScreen.ChapterNotice;
            void Close(bool enter)
            {
                if (core.current!=CampaignGameScreen.ChapterNotice || !core.progress.ReadChapterAnnouncement(chapter,enter)) return;
                dismissChapterNotice=null;
                if (enter)
                {
                    core.current=CampaignGameScreen.World;
                    core.CampaignNavigation.DrawWorldMap();
                    core.view.ChapterNoticesPart.HighlightCampaignChapter(chapter,()=>{ if(core.current==CampaignGameScreen.World) core.CampaignNavigation.SelectWorldChapter(chapter); });
                }
                else dismissed();
            }
            dismissChapterNotice=()=>Close(false);
            core.view.ChapterNoticesPart.ShowChapterAnnouncement(chapter,dismissChapterNotice,()=>Close(true));
            return true;
        }

        internal void NoticeOnCampaignMap()
        {
            int chapter=core.progress.PendingChapterAnnouncement;
            if (chapter>0) core.progress.ReadChapterAnnouncement(chapter,false);
        }
    }
}
