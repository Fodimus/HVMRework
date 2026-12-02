using System;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Tables;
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
        public static CampaignChapterNotices Load() => instance ??= GameData.Read<CampaignChapterNotices>("BattleArena/CampaignChapterNotices");

        public CampaignChapterRequirement For(int id)
            => id>0 && id<=Chapters.Length && Chapters[id-1].Id==id ? Chapters[id-1] : null;
    }
}
