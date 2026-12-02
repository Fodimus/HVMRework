#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignGuildEventsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignGuildEventsCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator RunGuildEventsCheck()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBuilding6");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventsTab");
            using var observer=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var fetch=observer.HydraClient.Hydra();
            yield return CampaignArenaCheck.ArenaWait(()=>fetch.IsCompleted,15);
            var state=fetch.GetAwaiter().GetResult();
            yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("EmptyEventList") || GameObject.Find("GuildBossEvent"),15);
            var cups=GameObject.Find("GuildEventAllCups").GetComponent<Button>();
            CampaignPlayerCheck.Require(!cups.interactable && CampaignHydraCheck.HydraLabel("GuildEventNoCups").Contains("кубков"),"Incorrect empty trophy shelf");
            if(core.checkMode.EndsWith("-idle"))
            {
                CampaignPlayerCheck.Require(state.status=="idle" && GameObject.Find("EmptyEventList") && !GameObject.Find("GuildBossEvent"),
                    "A fictitious event was displayed for an idle guild");
                yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-idle.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildRecruitTab");
                yield return CampaignPlayerCheck.AwaitButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("EmptyEventList"),15);
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildHydra");
                yield return CampaignPlayerCheck.AwaitButton("HydraStartEvent");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignArenaCheck.ArenaWait(()=>GameObject.Find("EmptyEventList"),15);
            }
            else
            {
                var own=state.rankings.Single(r=>r.guildId==state.guildId);
                var expectedPlace=state.souls>0 ? own.place.ToString() : "—";
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("GuildEventPlace")=="Место: "+expectedPlace && CampaignHydraCheck.HydraLabel("GuildEventSouls")=="Души: "+state.souls,
                    "Card and authenticated event standings differ");
                if(core.checkMode.EndsWith("-late"))
                {
                    CampaignPlayerCheck.Require(!state.eligible && state.souls==0 && !CampaignPlayerCheck.ButtonNamed("GuildEventBattle") && !CampaignPlayerCheck.ButtonNamed("GuildEventAddAttempts") &&
                        !string.IsNullOrEmpty(CampaignHydraCheck.HydraLabel("GuildEventStatus")),"Late joiner can act as a round participant");
                    yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-late.png");
                }
                else if(core.checkMode.EndsWith("-active"))
                {
                    CampaignPlayerCheck.Require(state.status=="active" && state.eligible && state.attemptsLeft==0 &&
                        state.arenaChestMatchIds.Length==1 && CampaignHydraCheck.HydraLabel("GuildEventTickets")=="0","Invalid active fixture or wallet");
                    yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-active.png");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventBattle");
                    yield return CampaignPlayerCheck.AwaitButton("GuildEventAttemptSource");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventAddAttempts");
                    CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("GuildEventAttemptSourceLabel")=="Открыть сундук","Earned arena chest was missing");
                    yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-attempts.png");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventAttemptSource");
                    yield return CampaignArenaCheck.ArenaWait(()=>CampaignHydraCheck.HydraLabel("GuildEventTickets")=="1",15);
                    var granted=observer.HydraClient.Hydra();
                    yield return CampaignArenaCheck.ArenaWait(()=>granted.IsCompleted,15);
                    CampaignPlayerCheck.Require(granted.Result.attemptsLeft==1 && granted.Result.arenaChestMatchIds.Length==0,"Chest did not credit one attack");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventBattle");
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle").interactable,"Credited attack did not open playable Hydra squad");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                    yield return CampaignPlayerCheck.AwaitButton("HydraRanking");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                    yield return CampaignPlayerCheck.AwaitButton("GuildEventGroup");
                }
                else
                {
                    CampaignPlayerCheck.Require(state.status=="finished" && state.canClaim,"Closed round fixture did not have an earned chest");
                    yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-finished.png");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventClaim");
                    yield return CampaignArenaCheck.ArenaWait(()=>CampaignHydraCheck.HydraLabel("GuildEventStatus")=="Награда получена",15);
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("GuildEventClaim"),"Claim was still available after payout");
                    var claimed=observer.HydraClient.Hydra();
                    yield return CampaignArenaCheck.ArenaWait(()=>claimed.IsCompleted,15);
                    CampaignPlayerCheck.Require(claimed.Result.chestClaimed && claimed.Result.prizes.Count(x=>x.eventId==state.eventId)==1,
                        "Service does not confirm a single reward");
                    yield return new WaitForSecondsRealtime(.4f); core.CampaignHydraRankingCheck.CaptureHydraRanking("guild-events-claimed.png");
                }
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventGroup");
                yield return CampaignPlayerCheck.AwaitButton("HydraRankingRules");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildEventMembers");
                CampaignPlayerCheck.Require(GameObject.Find("HydraParticipants/Window"),"Direct participants link opened a different screen");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraMemberInfo0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("HydraMemberInfo0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("GuildEventMembers");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding6");
        }
    }
}
#endif
