#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator RunGuildEventsCheck()
        {
            yield return PressVisibleWindowButton("CityBuilding6");
            yield return PressVisibleWindowButton("GuildEventsTab");
            using var observer=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var fetch=observer.Hydra();
            yield return ArenaWait(()=>fetch.IsCompleted,15);
            var state=fetch.GetAwaiter().GetResult();
            yield return ArenaWait(()=>GameObject.Find("EmptyEventList") || GameObject.Find("GuildBossEvent"),15);
            var cups=GameObject.Find("GuildEventAllCups").GetComponent<Button>();
            Require(!cups.interactable && HydraLabel("GuildEventNoCups").Contains("кубков"),"Incorrect empty trophy shelf");
            if(checkMode.EndsWith("-idle"))
            {
                Require(state.status=="idle" && GameObject.Find("EmptyEventList") && !GameObject.Find("GuildBossEvent"),
                    "A fictitious event was displayed for an idle guild");
                yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-idle.png");
                yield return PressVisibleWindowButton("GuildRecruitTab");
                yield return AwaitButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return ArenaWait(()=>GameObject.Find("EmptyEventList"),15);
                yield return PressVisibleWindowButton("GuildHydra");
                yield return AwaitButton("HydraStartEvent");
                yield return PressVisibleWindowButton("Back");
                yield return ArenaWait(()=>GameObject.Find("EmptyEventList"),15);
            }
            else
            {
                var own=state.rankings.Single(r=>r.guildId==state.guildId);
                var expectedPlace=state.souls>0 ? own.place.ToString() : "—";
                Require(HydraLabel("GuildEventPlace")=="Место: "+expectedPlace && HydraLabel("GuildEventSouls")=="Души: "+state.souls,
                    "Card and authenticated event standings differ");
                if(checkMode.EndsWith("-late"))
                {
                    Require(!state.eligible && state.souls==0 && !ButtonNamed("GuildEventBattle") && !ButtonNamed("GuildEventAddAttempts") &&
                        !string.IsNullOrEmpty(HydraLabel("GuildEventStatus")),"Late joiner can act as a round participant");
                    yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-late.png");
                }
                else if(checkMode.EndsWith("-active"))
                {
                    Require(state.status=="active" && state.eligible && state.attemptsLeft==0 &&
                        state.arenaChestMatchIds.Length==1 && HydraLabel("GuildEventTickets")=="0","Invalid active fixture or wallet");
                    yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-active.png");
                    yield return PressVisibleWindowButton("GuildEventBattle");
                    yield return AwaitButton("GuildEventAttemptSource");
                    yield return PressVisibleWindowButton("Back");
                    yield return PressVisibleWindowButton("GuildEventAddAttempts");
                    Require(HydraLabel("GuildEventAttemptSourceLabel")=="Открыть сундук","Earned arena chest was missing");
                    yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-attempts.png");
                    yield return PressVisibleWindowButton("GuildEventAttemptSource");
                    yield return ArenaWait(()=>HydraLabel("GuildEventTickets")=="1",15);
                    var granted=observer.Hydra();
                    yield return ArenaWait(()=>granted.IsCompleted,15);
                    Require(granted.Result.attemptsLeft==1 && granted.Result.arenaChestMatchIds.Length==0,"Chest did not credit one attack");
                    yield return PressVisibleWindowButton("GuildEventBattle");
                    yield return AwaitButton("StartBattle");
                    Require(ButtonNamed("StartBattle").interactable,"Credited attack did not open playable Hydra squad");
                    yield return PressVisibleWindowButton("Back");
                    yield return AwaitButton("HydraRanking");
                    yield return PressVisibleWindowButton("Back");
                    yield return AwaitButton("GuildEventGroup");
                }
                else
                {
                    Require(state.status=="finished" && state.canClaim,"Closed round fixture did not have an earned chest");
                    yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-finished.png");
                    yield return PressVisibleWindowButton("GuildEventClaim");
                    yield return ArenaWait(()=>HydraLabel("GuildEventStatus")=="Награда получена",15);
                    Require(!ButtonNamed("GuildEventClaim"),"Claim was still available after payout");
                    var claimed=observer.Hydra();
                    yield return ArenaWait(()=>claimed.IsCompleted,15);
                    Require(claimed.Result.chestClaimed && claimed.Result.prizes.Count(x=>x.eventId==state.eventId)==1,
                        "Service does not confirm a single reward");
                    yield return new WaitForSecondsRealtime(.4f); CaptureHydraRanking("guild-events-claimed.png");
                }
                yield return PressVisibleWindowButton("GuildEventGroup");
                yield return AwaitButton("HydraRankingRules");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("GuildEventMembers");
                Require(GameObject.Find("HydraParticipants/Window"),"Direct participants link opened a different screen");
                yield return PressVisibleWindowButton("HydraMemberInfo0");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("HydraMemberInfo0");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("GuildEventMembers");
            }
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBuilding6");
        }
    }
}
#endif
