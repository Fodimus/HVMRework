using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Presentation;
using UnityEngine;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignGuildEvents
    {

        readonly CampaignGame core;
        internal CampaignGuildEvents(CampaignGame core) => this.core = core;
        internal bool guildEventChild;

        internal void BindGuildEvents()
        {
            core.view.GuildEventsView.ReadGuildEvents = ReadGuildEvents;
            core.view.GuildEventsView.GuildEventSelected += OpenGuildEventAction;
        }

        internal 
        async Task<HydraState> ReadGuildEvents(bool first)
        {
            var state=await core.CampaignArena.OnlineClient.HydraClient.Hydra();
            if(first && core.progress.Profile.teamLevel>=state.requiredTeamLevel &&
               (state.status=="idle" || (state.status=="active" && !state.eligible && state.members?.Any(m=>m.isSelf)==true)))
                return await core.CampaignArena.OnlineClient.HydraClient.PublishHydraRoster(core.progress.Profile.teamLevel,
                    core.progress.Profile.heroes.Select(h=>NetworkArenaHero.FromProfile(h,core.CampaignArena.PetBondFor(h.unitId))).ToArray());
            return state;
        }

        internal void ReturnToGuildEvents()
        {
            guildEventChild = false;
            core.current = CampaignGameScreen.HydraHub;
            core.CampaignGuildHydra.ShowGuilds();
        }

        internal void OpenGuildEventAction(HydraState state, GuildHydraAction action)
        {
            if (core.current != CampaignGameScreen.Guilds || state == null || string.IsNullOrEmpty(state.eventId)) return;
            core.guilds?.Close();
            core.CampaignGuildHydra.hydraGeneration++;
            core.CampaignGuildHydra.hydraGuildLookup++;
            core.CampaignGuildHydra.hydraBusy = false;
            core.CampaignGuildHydra.hydraNotice = "";
            core.CampaignGuildHydra.hydra = state;
            core.CampaignGuildHydra.hydraReadAt = Time.realtimeSinceStartup;
            guildEventChild = true;
            core.current = CampaignGameScreen.HydraRanking;
            switch (action)
            {
                case GuildHydraAction.Group:
                    core.CampaignGuildHydra.ShowHydraRanking();
                    break;
                case GuildHydraAction.Members:
                    core.view.GuildHydraRankings.ShowHydraMembers(state,ReturnToGuildEvents);
                    break;
                case GuildHydraAction.Claim:
                    core.CampaignGuildHydra.RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.ClaimHydraChest(state.eventId), _ => ReturnToGuildEvents()).Forget();
                    break;
                case GuildHydraAction.Battle when state.active?.status == "active":
                    guildEventChild = false;
                    core.CampaignGuildHydra.LaunchHydra(state.active);
                    break;
                case GuildHydraAction.Battle when state.eligible && state.attemptsLeft > 0 && core.CampaignGuildHydra.AvailableHydraFighters().Any():
                    guildEventChild = false;
                    core.CampaignGuildHydra.SelectHydraTeam();
                    break;
                default:
                    core.view.GuildEventsView.ShowGuildEventAttempts(state,ReturnToGuildEvents,() =>
                    {
                        if (state.arenaChestMatchIds?.Length > 0)
                            core.CampaignGuildHydra.RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.OpenHydraArenaChest(state.eventId,state.arenaChestMatchIds[0]),
                                _ => ReturnToGuildEvents()).Forget();
                        else
                        {
                            guildEventChild = false;
                            core.CampaignGuildHydra.hydraGeneration++;
                            core.CampaignTournament.tournamentOpen = false;
                            core.CampaignArena.OpenArena();
                        }
                    });
                    break;
            }
        }
    }
}
