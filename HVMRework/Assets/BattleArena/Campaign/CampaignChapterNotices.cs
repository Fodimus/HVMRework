using System;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Tables;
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
                    view.ChapterNoticesPart.HighlightCampaignChapter(chapter,()=>{ if(current==Screen.World) SelectWorldChapter(chapter); });
                }
                else dismissed();
            }
            dismissChapterNotice=()=>Close(false);
            view.ChapterNoticesPart.ShowChapterAnnouncement(chapter,dismissChapterNotice,()=>Close(true));
            return true;
        }

        void NoticeOnCampaignMap()
        {
            int chapter=progress.PendingChapterAnnouncement;
            if (chapter>0) progress.ReadChapterAnnouncement(chapter,false);
        }
    }
}
