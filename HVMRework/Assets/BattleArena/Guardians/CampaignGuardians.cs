using System;
using BattleArena.Guardians;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int selectedGuardian;
        void BindGuardians()
        {
            view.GuardianIslandView.GuardianIslandRequested += ShowGuardianIsland;
            view.GuardianIslandView.GuardianLocationSelected += node => { selectedGuardian = node; ShowGuardianIsland(); };
            view.GuardianIslandView.GuardianBattleSelected += ShowGuardianSquad;
        }

        void ShowGuardianIsland()
        {
            current = Screen.GuardianIsland;
            var catalog = GuardianIslandCatalog.Load();
            if (!catalog.TryGetBattle(selectedGuardian,out var island,out _)) island = catalog.Islands[0];
            selectedGuardian = island.NodeId;
            view.GuardianIslandView.ShowGuardians(ProfileText(),progress.Profile,catalog,island,Portrait(island.BossId));
        }

        void ShowGuardianSquad(int battleId)
        {
            if (!CampaignProgress.CanEnterGuardian(progress.Profile,battleId) ||
                !GuardianIslandCatalog.Load().TryGetBattle(battleId,out var island,out stage)) return;
            selectedGuardian = island.NodeId;
            current = Screen.GuardianSquad;
            var enemy = stage.Waves[0].Enemies[0];
            view.CampaignMenuView.ShowSquad(new SquadPage {StageName = $"{island.Name} · {island.BossName}", Profile = ProfileText(),
                Capacity = 5, Boss = ArenaCard(island.BossId,enemy.Level), Fighters = SquadCards(progress.Profile),
                CanFight = progress.Profile.team.Length > 0});
        }

        void ResumeGuardian()
        {
            if (!GuardianIslandCatalog.Load().TryGetBattle(progress.Profile.attempt.stageId,out var island,out stage))
                throw new InvalidOperationException("Не найден сохранённый бой на Острове стражей.");
            selectedGuardian = island.NodeId;
            current = Screen.GuardianSquad;
            StartBattle();
        }

        void ConcludeGuardian(bool won)
        {
            int gold = progress.FinishGuardian(stage.Id,attemptToken,won);
            current = Screen.GuardianResult;
            if (won && rewardSound) sound.PlayOneShot(rewardSound,.5f);
            string text = gold > 0 ? $"Первая победа   +{gold:N0} золота" :
                won ? $"Побед в этом испытании: {progress.Profile.GuardianWinCount(stage.Id)}" : "Можно выбрать другой отряд.";
            view.CampaignMenuView.ShowResult(new ResultPage {Victory = won,StageName = stage.Name, Summary = "Остров стражей",
                Reward = text,BackText = "К стражам"});
        }
    }
}
