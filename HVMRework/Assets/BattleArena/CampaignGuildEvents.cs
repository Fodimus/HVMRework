using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Presentation;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool guildEventChild;

        void BindGuildEvents()
        {
            view.GuildEventsView.ReadGuildEvents = ReadGuildEvents;
            view.GuildEventsView.GuildEventSelected += OpenGuildEventAction;
        }

        async Task<HydraState> ReadGuildEvents(bool first)
        {
            var state=await OnlineClient.Hydra();
            if(first && progress.Profile.teamLevel>=state.requiredTeamLevel &&
               (state.status=="idle" || (state.status=="active" && !state.eligible && state.members?.Any(m=>m.isSelf)==true)))
                return await OnlineClient.PublishHydraRoster(progress.Profile.teamLevel,
                    progress.Profile.heroes.Select(h=>NetworkArenaHero.FromProfile(h,PetBondFor(h.unitId))).ToArray());
            return state;
        }

        void ReturnToGuildEvents()
        {
            guildEventChild = false;
            current = Screen.HydraHub;
            ShowGuilds();
        }

        void OpenGuildEventAction(HydraState state, GuildHydraAction action)
        {
            if (current != Screen.Guilds || state == null || string.IsNullOrEmpty(state.eventId)) return;
            guilds?.Close();
            hydraGeneration++;
            hydraGuildLookup++;
            hydraBusy = false;
            hydraNotice = "";
            hydra = state;
            hydraReadAt = Time.realtimeSinceStartup;
            guildEventChild = true;
            current = Screen.HydraRanking;
            switch (action)
            {
                case GuildHydraAction.Group:
                    ShowHydraRanking();
                    break;
                case GuildHydraAction.Members:
                    view.GuildHydraRankings.ShowHydraMembers(state,ReturnToGuildEvents);
                    break;
                case GuildHydraAction.Claim:
                    RequestHydra(() => OnlineClient.ClaimHydraChest(state.eventId), _ => ReturnToGuildEvents());
                    break;
                case GuildHydraAction.Battle when state.active?.status == "active":
                    guildEventChild = false;
                    LaunchHydra(state.active);
                    break;
                case GuildHydraAction.Battle when state.eligible && state.attemptsLeft > 0 && AvailableHydraFighters().Any():
                    guildEventChild = false;
                    SelectHydraTeam();
                    break;
                default:
                    view.GuildEventsView.ShowGuildEventAttempts(state,ReturnToGuildEvents,() =>
                    {
                        if (state.arenaChestMatchIds?.Length > 0)
                            RequestHydra(() => OnlineClient.OpenHydraArenaChest(state.eventId,state.arenaChestMatchIds[0]),
                                _ => ReturnToGuildEvents());
                        else
                        {
                            guildEventChild = false;
                            hydraGeneration++;
                            tournamentOpen = false;
                            OpenArena();
                        }
                    });
                    break;
            }
        }
    }
}
