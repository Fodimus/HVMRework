using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Tournaments
{
    // Published tournament_battle_state enum.
    public enum TournamentBattleState { None = 0, Started = 1, Finished = 2 }

    [Serializable]
    public sealed class TournamentOpeningQuest
    {
        public int Id, LineId, RewardType, RewardAmount;
        public string Title, Description, RewardKey;
    }

    [Serializable]
    public sealed class TournamentTicketWindow
    {
        public int Id, RequiredTeamLevel, StartSecond, EndSecond;
        public string Title, Description;
        public bool RequiresAvailableTournament, HasConfirmedRewardAmount;
        public int RewardAmount;
    }

    public sealed class TournamentCatalog
    {
        [Serializable]
        private sealed class Content
        {
            public int BuildingId, RequiredTeamLevel;
            public string UnlockKey;
            public TournamentOpeningQuest OpeningQuest;
            public TournamentTicketWindow[] TicketWindows;
        }

        private static TournamentCatalog instance;
        private readonly Content content;

        private TournamentCatalog(Content content) { this.content = content; }

        public int BuildingId => content.BuildingId;
        public string UnlockKey => content.UnlockKey;
        public int RequiredTeamLevel => content.RequiredTeamLevel;
        public TournamentOpeningQuest OpeningQuest => content.OpeningQuest;
        public IReadOnlyList<TournamentTicketWindow> TicketWindows => content.TicketWindows;

        // Unlocks the building. Joining a tournament also requires an available event.
        public bool IsUnlocked(int teamLevel) => teamLevel >= RequiredTeamLevel;

        public static TournamentCatalog Load()
        {
            if (instance != null) return instance;
            var asset = Resources.Load<TextAsset>("BattleArena/TournamentCatalog");
            if (asset == null) throw new InvalidOperationException("Не найден каталог турнира.");
            var data = JsonUtility.FromJson<Content>(asset.text);
            if (data?.OpeningQuest == null || data.TicketWindows == null || data.RequiredTeamLevel <= 0)
                throw new InvalidOperationException("Каталог турнира не содержит условий доступа или награды.");
            instance = new TournamentCatalog(data);
            return instance;
        }
    }
}
