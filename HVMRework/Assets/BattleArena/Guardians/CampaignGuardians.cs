using System;
using BattleArena.Guardians;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignGuardians
    {

        readonly CampaignScene core;
        internal CampaignGuardians(CampaignScene core) => this.core = core;
        internal int selectedGuardian;
        internal void BindGuardians()
        {
            core.view.GuardianIslandView.GuardianIslandRequested += ShowGuardianIsland;
            core.view.GuardianIslandView.GuardianLocationSelected += node => { selectedGuardian = node; ShowGuardianIsland(); };
            core.view.GuardianIslandView.GuardianBattleSelected += ShowGuardianSquad;
        }

        internal void ShowGuardianIsland()
        {
            core.current = CampaignScreen.GuardianIsland;
            var catalog = GuardianIslandCatalog.Load();
            if (!catalog.TryGetBattle(selectedGuardian,out var island,out _)) island = catalog.Islands[0];
            selectedGuardian = island.NodeId;
            core.view.GuardianIslandView.ShowGuardians(core.CampaignFlow.ProfileText(),core.progress.Profile,catalog,island,core.HeroCards.Portrait(island.BossId));
        }

        internal void ShowGuardianSquad(int battleId)
        {
            if (!global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(core.progress.Profile,battleId) ||
                !GuardianIslandCatalog.Load().TryGetBattle(battleId,out var island,out core.stage)) return;
            selectedGuardian = island.NodeId;
            core.current = CampaignScreen.GuardianSquad;
            var enemy = core.stage.Waves[0].Enemies[0];
            core.view.CampaignMenuView.ShowSquad(new SquadPage {StageName = $"{island.Name} · {island.BossName}", Profile = core.CampaignFlow.ProfileText(),
                Capacity = 5, Boss = core.CampaignArena.ArenaCard(island.BossId,enemy.Level), Fighters = core.SquadScreen.SquadCards(core.progress.Profile),
                CanFight = core.progress.Profile.team.Length > 0});
        }

        internal void ResumeGuardian()
        {
            if (!GuardianIslandCatalog.Load().TryGetBattle(core.progress.Profile.attempt.stageId,out var island,out core.stage))
                throw new InvalidOperationException("Не найден сохранённый бой на Острове стражей.");
            selectedGuardian = island.NodeId;
            core.current = CampaignScreen.GuardianSquad;
            core.BattleFlow.StartBattle();
        }

        internal void ConcludeGuardian(bool won)
        {
            int gold = core.progress.GuardianIslandProgress.FinishGuardian(core.stage.Id,core.attemptToken,won);
            core.current = CampaignScreen.GuardianResult;
            if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound,.5f);
            string text = gold > 0 ? $"Первая победа   +{gold:N0} золота" :
                won ? $"Побед в этом испытании: {core.progress.Profile.GuardianIslandProgressComponent.GuardianWinCount(core.stage.Id)}" : "Можно выбрать другой отряд.";
            core.view.CampaignMenuView.ShowResult(new ResultPage {Victory = won,StageName = core.stage.Name, Summary = "Остров стражей",
                Reward = text,BackText = "К стражам"});
        }
    }
}
