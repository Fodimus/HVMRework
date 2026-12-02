using System;
using System.Collections.Generic;
using BattleArena.Guardians;
namespace BattleArena.Progression
{

    internal sealed class GuardianIslandProgressComponent
    {

        readonly PlayerJourney core;
        internal GuardianIslandProgressComponent(PlayerJourney core) => this.core = core;
        public int GuardianWinCount(int id) => core.guardianWins?.Find(x => x.battleId == id)?.count ?? 0;
    }

    internal sealed class GuardianIslandProgress
    {

        readonly CampaignProgress core;
        internal GuardianIslandProgress(CampaignProgress core) => this.core = core;
        public static bool CanEnterGuardian(PlayerJourney p, int id)
        {
            var catalog = GuardianIslandCatalog.Load();
            return catalog.TryGetBattle(id,out var island,out _) && p.teamLevel >= catalog.RequiredTeamLevel &&
                (island.NodeId == id || p.GuardianIslandProgressComponent.GuardianWinCount(island.NodeId) > 0);
        }

        public StageAttempt EnterGuardian(int id)
        {
            core.Profile = core.store.Change(p =>
            {
                if (CampaignProgress.Pending(p))
                {
                    if (p.attempt.Kind == StageAttemptKind.GuardianIsland && p.attempt.stageId == id) return;
                    throw new InvalidOperationException("Сначала завершите начатый бой.");
                }
                if (!CanEnterGuardian(p,id) || p.team.Length == 0) throw new InvalidOperationException("Этот бой со стражем пока недоступен.");
                p.attempt = new StageAttempt {kind = StageAttemptKind.GuardianIsland, stageId = id, trialDay = core.DailyQuestProgress.CurrentQuestDay,
                    token = Guid.NewGuid().ToString("N"), team = (int[])p.team.Clone()};
            });
            return core.Profile.attempt;
        }

        public int FinishGuardian(int id, string token, bool won)
        {
            if (!GuardianIslandCatalog.Load().TryGetBattle(id,out var island,out _))
                throw new InvalidOperationException("Неизвестный страж.");
            int earned = 0;
            core.Profile = core.store.Change(p =>
            {
                if (!CampaignProgress.Pending(p) || p.attempt.Kind != StageAttemptKind.GuardianIsland ||
                    p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Эта попытка боя со стражем уже закрыта.");
                if (won)
                {
                    p.guardianWins ??= new List<GuardianWin>();
                    var win = p.guardianWins.Find(x => x.battleId == id);
                    if (win == null) p.guardianWins.Add(win = new GuardianWin {battleId = id});
                    if (win.count == 0) earned = GuardianIslandCatalog.FirstClearGold(island,id);
                    p.coins = checked(p.coins + earned);
                    win.count = checked(win.count + 1);
                    p.DailyQuestProgressComponent.RecordDailyQuestEvent(core.DailyQuestProgress.CurrentQuestDay, island.QuestId, expectedDay:p.attempt.trialDay);
                }
                p.attempt = null;
            });
            return earned;
        }
    }
}
