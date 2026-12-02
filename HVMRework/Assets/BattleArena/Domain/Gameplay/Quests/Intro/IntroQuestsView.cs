using System;
using BattleArena.Quests;
namespace BattleArena.Presentation
{
    public sealed class IntroQuestCard
    {
        public IntroQuest Quest;
        public int Progress;
        public bool Claimed, CanVisitDungeon;
    }
}
