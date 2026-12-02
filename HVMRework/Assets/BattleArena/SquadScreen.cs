using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Ports;
using BattleArena.Progression;
using UnityEngine;
using Zenject;

namespace BattleArena
{
    internal sealed class SquadScreen
    {

        readonly CampaignScene core;
        internal SquadScreen(CampaignScene core) => this.core = core;
        internal void ShowSquad(int id)
        {
            if (!core.campaign.TryGetStage(id, out var chosen) || !core.progress.IsUnlocked(chosen)) return;
            core.stage = chosen;
            core.progress.NavigationMapsComponent.RememberMap(LandingMap.Chapter,core.stage.ChapterId,core.stage.Level);
            core.view.CampaignMenuView.FocusCampaignStage(core.stage.ChapterId,core.stage.Level);
            core.current = CampaignScreen.Squad;
            core.CampaignFirstEpisode.ShowEpisodeCard();
        }
        internal FighterCard[] SquadCards(PlayerJourney p) => p.heroes.Select(h =>
        {
            if (!core.fighters.TryGetFighter(h.unitId, out var unit))
                throw new InvalidDataException($"Не найден герой {h.unitId}.");
            return new FighterCard { Id = h.unitId, Name = unit.DisplayName, Portrait = core.CampaignCollection.OwnedHeroPortrait(h.unitId),StarterCostume=core.CampaignCollection.UsesStarterAppearance(h.unitId),
                Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = p.team.Contains(h.unitId) };
        }).ToArray();
        internal void Toggle(int id)
        {
            if (core.current == CampaignScreen.DungeonSquad) { core.CampaignDungeon.ToggleDungeonHero(id); return; }
            if (core.current == CampaignScreen.HydraSquad) { core.CampaignGuildHydra.ToggleHydraHero(id); return; }
            if (core.current != CampaignScreen.Squad && core.current != CampaignScreen.ArenaSquad && core.current != CampaignScreen.PortalSquad && core.current != CampaignScreen.BossRaidSquad && core.current != CampaignScreen.GuardianSquad && core.current != CampaignScreen.TrialSquad && core.current != CampaignScreen.SpaceportSquad) return;
            bool tournamentTeam = core.current == CampaignScreen.ArenaSquad && core.CampaignTournament.tournamentOpen;
            var team = (tournamentTeam ? core.progress.TournamentProgress.GetTournamentTeam() : core.progress.Profile.team).ToList();
            if (!team.Remove(id))
            {
                if (team.Count >= 5) return;
                team.Add(id);
            }
            try
            {
                if (tournamentTeam) core.progress.TournamentProgress.SelectTournamentTeam(team.ToArray());
                else core.progress.Select(team);
                if (core.current == CampaignScreen.ArenaSquad) core.CampaignArena.ShowArenaSquad();
                else if (core.current == CampaignScreen.SpaceportSquad) core.CampaignEventNavigation.DrawPortSquad();
                else if (core.current == CampaignScreen.BossRaidSquad) core.CampaignBossRaid.ShowBossRaidSquad(core.stage.Id);
                else if (core.current == CampaignScreen.TrialSquad) core.CampaignTrials.ShowTrialSquad(core.stage.Id);
                else if (core.current == CampaignScreen.GuardianSquad) core.CampaignGuardians.ShowGuardianSquad(core.stage.Id);
                else if (core.current == CampaignScreen.PortalSquad) core.CampaignTimePortal.ShowPortalSquad(core.stage.Id);
                else ShowSquad(core.stage.Id);
            }
            catch (Exception e) { core.CampaignFlow.ShowError(e); }
        }
    }
}
