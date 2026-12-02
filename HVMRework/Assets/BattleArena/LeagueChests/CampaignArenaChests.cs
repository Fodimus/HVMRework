using System;
using System.Collections;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Arena;
using BattleArena.Items;
using BattleArena.Progression;
using BattleArena.Online;
using UnityEngine;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;
using System.Threading;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    internal sealed class CampaignArenaChests
    {

        readonly CampaignGame core;
        internal CampaignArenaChests(CampaignGame core) => this.core = core;
        internal NetworkArenaChestState leagueChestState;
        internal int leagueChestPage;
        internal bool leagueChestBusy;
        internal bool showingSoulChest;
        internal int selectedChestSlot;
        internal NetworkArenaChest selectedChest;
        internal NetworkArenaChestClaim shownChestClaim;

        internal float nextSoulRefresh;
        internal double leagueChestFetchedAt;
        internal string leagueChestNotice="";

        internal 
        async Task SyncArenaChestClaims(int generation)
        {
            string guest=core.CampaignArena.arenaGuest?.id;
            if (string.IsNullOrEmpty(guest)) return;
            var state=await ReconcileArenaChestPayment(guest);
            if (core.CampaignArenaNetwork.InArena(generation) && core.CampaignArena.arenaGuest?.id==guest)
            {
                core.progress.ArenaChestProgress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
            }
        }

        internal 
        async Task<NetworkArenaChestState> ReconcileArenaChestPayment(string guest)
        {
            var pending=core.progress.Profile.arenaChestPayment;
            if (pending?.guest==guest && !string.IsNullOrEmpty(pending.order))
            {
                try { return await SendChestPayment(pending); }
                catch (GuildServiceFailure e) when (RejectedChestQuote(e)) { core.progress.ArenaChestProgress.ReleaseArenaChestReservation(pending.order); }
            }
            return await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaChests();
        }

        internal 
        static bool RejectedChestQuote(GuildServiceFailure error) =>
            error.Code is "chest_quote_invalid" or "chest_start_available" or "chest_quote_expired" or "chest_missing";

        internal Task<NetworkArenaChestState> SendChestPayment(ArenaChestPayment order) => core.CampaignArena.OnlineClient.ArenaServiceClient.RushArenaChest(order.chest,
            new ArenaChestRushRequest {order=order.order,maxGems=order.reserved});

        internal void OpenArenaChests()
        {
            var chest=leagueChestState?.chests?.Where(c=>c!=null).OrderBy(c=>c.slot).FirstOrDefault();
            if(chest!=null) OpenArenaChestSlot(chest.slot);
            else core.CampaignArena.OpenArena();
        }

        internal void OpenArenaChests(bool soul)
        {
            showingSoulChest=soul;
            BeginChestPage();
            if (core.CampaignArena.arenaGuest!=null) RequestArenaChests(()=>ReconcileArenaChestPayment(core.CampaignArena.arenaGuest.id)).Forget();
            else DrawArenaChests();
        }

        internal void BeginChestPage()
        {
            core.CampaignArena.arenaGeneration++;
            core.CampaignArena.arenaBusy=false;
            core.current=CampaignGameScreen.ArenaChests;
            leagueChestPage++;
            leagueChestBusy=false;
            leagueChestNotice="";
            shownChestClaim=null;
            LeagueChestClock(leagueChestPage, cancel: core.destroyCancellationToken).Forget();
        }

        internal void OpenArenaChestSlot(int slot)
        {
            if(slot<0 || slot>4 || core.current!=CampaignGameScreen.Arena && core.current!=CampaignGameScreen.Quests) return;
            var status=ArenaChestSlots.Read(leagueChestState,slot,LeagueChestNow);
            if(status==ChestSlotState.Empty) return;
            selectedChestSlot=slot;
            selectedChest=ArenaChestSlots.At(leagueChestState,slot);
            showingSoulChest=false;
            BeginChestPage();
            if(status==ChestSlotState.Ready) CollectArenaChest();
            else DrawArenaChests();
        }

        internal void ToggleArenaChestAuto(bool enabled)
        {
            if(core.current!=CampaignGameScreen.Arena || core.CampaignArena.arenaBusy || leagueChestState?.autoAvailable!=true || core.CampaignArena.arenaGuest==null) return;
            core.CampaignArenaNetwork.RunArenaRequest(async ()=>
            {
                int generation=core.CampaignArena.arenaGeneration;
                string guest=core.CampaignArena.arenaGuest.id;
                var state=await core.CampaignArena.OnlineClient.ArenaServiceClient.SetArenaChestAuto(enabled);
                if(!core.CampaignArenaNetwork.InArena(generation)) return;
                core.progress.ArenaChestProgress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
            }).Forget();
        }

        internal void CollectArenaChest()
        {
            string id=selectedChest.id;
            RequestArenaChests(()=>core.CampaignArena.OnlineClient.ArenaServiceClient.ClaimArenaChest(id),state=>ShowClaim(state,id)).Forget();
        }

        internal void ShowClaim(NetworkArenaChestState state,string id)
        {
            shownChestClaim=state.claims?.FirstOrDefault(c=>c.guestId==core.CampaignArena.arenaGuest.id && c.chestId==id);
        }

        internal void AcceptArenaChest(int quote)
        {
            if(leagueChestBusy || selectedChest==null || core.CampaignArena.arenaGuest==null) return;
            string id=selectedChest.id;
            var status=ArenaChestSlots.Read(leagueChestState,selectedChestSlot,LeagueChestNow);
            if(status==ChestSlotState.Ready) { CollectArenaChest(); return; }
            if(status==ChestSlotState.Sealed)
            {
                RequestArenaChests(()=>core.CampaignArena.OnlineClient.ArenaServiceClient.StartArenaChest(id),_=>LeaveArenaChests()).Forget();
                return;
            }
            if(status!=ChestSlotState.Opening && status!=ChestSlotState.Waiting) return;
            var existing=core.progress.Profile.arenaChestPayment;
            if(existing?.guest==core.CampaignArena.arenaGuest.id && existing.chest==id && !string.IsNullOrEmpty(existing.order))
            {
                RequestArenaChests(()=>ReconcileArenaChestPayment(core.CampaignArena.arenaGuest.id),state=>ShowClaim(state,id)).Forget();
                return;
            }
            ArenaChestPayment payment;
            try { payment=core.progress.ArenaChestProgress.ReserveArenaChest(core.CampaignArena.arenaGuest.id,id,quote); }
            catch(InvalidOperationException e) { leagueChestNotice=e.Message; DrawArenaChests(); return; }
            RequestArenaChests(async ()=>
            {
                try { return await SendChestPayment(payment); }
                catch(GuildServiceFailure e) when (RejectedChestQuote(e))
                {
                    core.progress.ArenaChestProgress.ReleaseArenaChestReservation(payment.order);
                    throw;
                }
            },state=>ShowClaim(state,id)).Forget();
        }

        internal void LeaveArenaChests()
        {
            leagueChestPage++;
            core.CampaignArena.OpenArena();
        }

        internal long LeagueChestNow => leagueChestState==null ? 0 : leagueChestState.serverNowUnixSeconds+
            (long)Math.Max(0,Time.realtimeSinceStartupAsDouble-leagueChestFetchedAt);

        internal 
        async UniTaskVoid RequestArenaChests(Func<Task<NetworkArenaChestState>> request,Action<NetworkArenaChestState> complete=null)
        {
            if (leagueChestBusy || core.current!=CampaignGameScreen.ArenaChests || core.CampaignArena.arenaGuest==null) return;
            int page=leagueChestPage;
            string guest=core.CampaignArena.arenaGuest.id;
            leagueChestBusy=true;
            leagueChestNotice="";
            DrawArenaChests();
            try
            {
                var state=await request();
                if (!core || page!=leagueChestPage || core.current!=CampaignGameScreen.ArenaChests) return;
                core.progress.ArenaChestProgress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
                complete?.Invoke(state);
            }
            catch(Exception failure)
            {
                if (core && page==leagueChestPage && core.current==CampaignGameScreen.ArenaChests)
                    leagueChestNotice=failure is GuildServiceFailure ? failure.Message : "Не удалось обновить сундуки. Повторите запрос.";
            }
            finally
            {
                if (core && page==leagueChestPage && core.current==CampaignGameScreen.ArenaChests)
                {
                    leagueChestBusy=false;
                    DrawArenaChests();
                }
            }
        }

        internal async UniTask LeagueChestClock(int page, CancellationToken cancel)
        {
            double retryAfter=0;
            while(page==leagueChestPage && core.current==CampaignGameScreen.ArenaChests)
            {
                await Frames.Realtime(.25f, cancel);
                if (page!=leagueChestPage || core.current!=CampaignGameScreen.ArenaChests) return;
                if (leagueChestState==null) continue;
                long now=LeagueChestNow;
                var soul=leagueChestState.souls;
                if(showingSoulChest)
                {
                    core.view.ArenaChestView.UpdateSoulChestTimer(soul,now);
                    if (!leagueChestBusy && soul?.nextAtUnixSeconds>0 && now>=soul.nextAtUnixSeconds &&
                        Time.realtimeSinceStartupAsDouble>=retryAfter)
                    {
                        retryAfter=Time.realtimeSinceStartupAsDouble+5;
                        RequestArenaChests(core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaChests).Forget();
                    }
                    continue;
                }
                if(core.view.ArenaChestView.UpdateChestDock(leagueChestState,now) && !leagueChestBusy) DrawArenaChests();
                if(string.IsNullOrEmpty(leagueChestNotice)) core.view.ArenaChestView.UpdateChestCard(now,leagueChestBusy);
                if (leagueChestState.autoEnabled && !leagueChestBusy && Time.realtimeSinceStartupAsDouble>=retryAfter &&
                    leagueChestState.chests?.Any(c=>c.startedAtUnixSeconds>0 && c.readyAtUnixSeconds<=now)==true)
                {
                    retryAfter=Time.realtimeSinceStartupAsDouble+5;
                    RequestArenaChests(core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaChests).Forget();
                }
            }
        }

        internal string LeagueChestPrizeName(NetworkArenaChestReward r)
        {
            string name=r.type switch
            {
                1 when ItemCatalog.Load().TryGetItem(r.itemId,out var item) => item.Category==4 ? "Квант «"+item.Name+"»" : item.Name,
                3=>"Золото", 6=>"Монеты Арены", 10=>"Кристаллы", 12=>"Монеты реликвий", _=>"Награда "+r.type
            };
            return name;
        }

        internal void DrawArenaChests()
        {
            if(showingSoulChest)
            {
                var soul=leagueChestState?.souls;
                core.CampaignArena.DrawArenaHub();
                core.view.ArenaChestView.ShowArenaSoulChest(soul,LeagueChestNow,leagueChestNotice,leagueChestBusy,
                    ()=>RequestArenaChests(core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaChests).Forget(),
                    ()=>RequestArenaChests(()=>core.CampaignArena.OnlineClient.ArenaServiceClient.ReserveSoulChest((soul.reserved?.Length??0)+1,core.progress.Now.Offset)).Forget());
                return;
            }
            core.CampaignArena.DrawArenaHub();
            if(shownChestClaim!=null)
            {
                var items=shownChestClaim.rewards.Select(r=>
                {
                    ItemDefinition item=null;
                    if(r.type==1) ItemCatalog.Load().TryGetItem(r.itemId,out item);
                    var icon=r.type switch
                    {
                        1 when item!=null => core.ItemIcon(item),
                        6 => GameAssets.Load<Texture2D>("BattleArena/Presentation/ArenaMap/Coin"),
                        12 => GameAssets.Load<Texture2D>("BattleArena/Presentation/ArenaMap/RelicCoin"),
                        3 => GameAssets.Load<Texture2D>("BattleArena/ChestDock/gold"),
                        10 => GameAssets.Load<Texture2D>("BattleArena/ChestDock/gems"),
                        _ => null
                    };
                    return (LeagueChestPrizeName(r),r.amount,icon,item);
                }).ToArray();
                core.view.ArenaChestView.ShowChestReceipt(selectedChestSlot,selectedChest.typeId,selectedChest.level,items,core.progress.Profile.coins,
                    core.progress.Profile.gems,core.progress.Profile.arenaCoins,LeaveArenaChests);
                return;
            }
            if(selectedChest==null) { core.view.ArenaChestView.ShowChestPrivilege(LeaveArenaChests); return; }
            var status=ArenaChestSlots.Read(leagueChestState,selectedChestSlot,LeagueChestNow);
            var active=ArenaChestSlots.At(leagueChestState,selectedChestSlot);
            if(active?.id!=selectedChest.id)
            {
                ShowClaim(leagueChestState,selectedChest.id);
                if(shownChestClaim!=null) DrawArenaChests(); else LeaveArenaChests();
                return;
            }
            selectedChest=active;
            core.view.ArenaChestView.ShowChestCard(active,status,LeagueChestNow,core.progress.Profile.gems,leagueChestBusy,leagueChestNotice,
                LeaveArenaChests,AcceptArenaChest,()=>RequestArenaChests(()=>ReconcileArenaChestPayment(core.CampaignArena.arenaGuest.id)).Forget());
        }
    }
}
