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

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        NetworkArenaChestState leagueChestState;
        int leagueChestPage;
        bool leagueChestBusy;
        bool showingSoulChest;
        int selectedChestSlot;
        NetworkArenaChest selectedChest;
        NetworkArenaChestClaim shownChestClaim;

        float nextSoulRefresh;
        double leagueChestFetchedAt;
        string leagueChestNotice="";

        async Task SyncArenaChestClaims(int generation)
        {
            string guest=arenaGuest?.id;
            if (string.IsNullOrEmpty(guest)) return;
            var state=await ReconcileArenaChestPayment(guest);
            if (InArena(generation) && arenaGuest?.id==guest)
            {
                progress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
            }
        }

        async Task<NetworkArenaChestState> ReconcileArenaChestPayment(string guest)
        {
            var pending=progress.Profile.arenaChestPayment;
            if (pending?.guest==guest && !string.IsNullOrEmpty(pending.order))
            {
                try { return await SendChestPayment(pending); }
                catch (GuildServiceFailure e) when (RejectedChestQuote(e)) { progress.ReleaseArenaChestReservation(pending.order); }
            }
            return await OnlineClient.ArenaChests();
        }

        static bool RejectedChestQuote(GuildServiceFailure error) =>
            error.Code is "chest_quote_invalid" or "chest_start_available" or "chest_quote_expired" or "chest_missing";

        Task<NetworkArenaChestState> SendChestPayment(ArenaChestPayment order) => OnlineClient.RushArenaChest(order.chest,
            new ArenaChestRushRequest {order=order.order,maxGems=order.reserved});

        void OpenArenaChests()
        {
            var chest=leagueChestState?.chests?.Where(c=>c!=null).OrderBy(c=>c.slot).FirstOrDefault();
            if(chest!=null) OpenArenaChestSlot(chest.slot);
            else OpenArena();
        }

        void OpenArenaChests(bool soul)
        {
            showingSoulChest=soul;
            BeginChestPage();
            if (arenaGuest!=null) RequestArenaChests(()=>ReconcileArenaChestPayment(arenaGuest.id));
            else DrawArenaChests();
        }

        void BeginChestPage()
        {
            arenaGeneration++;
            arenaBusy=false;
            current=Screen.ArenaChests;
            leagueChestPage++;
            leagueChestBusy=false;
            leagueChestNotice="";
            shownChestClaim=null;
            StartCoroutine(LeagueChestClock(leagueChestPage));
        }

        void OpenArenaChestSlot(int slot)
        {
            if(slot<0 || slot>4 || current!=Screen.Arena && current!=Screen.Quests) return;
            var status=ArenaChestSlots.Read(leagueChestState,slot,LeagueChestNow);
            if(status==ChestSlotState.Empty) return;
            selectedChestSlot=slot;
            selectedChest=ArenaChestSlots.At(leagueChestState,slot);
            showingSoulChest=false;
            BeginChestPage();
            if(status==ChestSlotState.Ready) CollectArenaChest();
            else DrawArenaChests();
        }

        void ToggleArenaChestAuto(bool enabled)
        {
            if(current!=Screen.Arena || arenaBusy || leagueChestState?.autoAvailable!=true || arenaGuest==null) return;
            RunArenaRequest(async ()=>
            {
                int generation=arenaGeneration;
                string guest=arenaGuest.id;
                var state=await OnlineClient.SetArenaChestAuto(enabled);
                if(!InArena(generation)) return;
                progress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
            });
        }

        void CollectArenaChest()
        {
            string id=selectedChest.id;
            RequestArenaChests(()=>OnlineClient.ClaimArenaChest(id),state=>ShowClaim(state,id));
        }

        void ShowClaim(NetworkArenaChestState state,string id)
        {
            shownChestClaim=state.claims?.FirstOrDefault(c=>c.guestId==arenaGuest.id && c.chestId==id);
        }

        void AcceptArenaChest(int quote)
        {
            if(leagueChestBusy || selectedChest==null || arenaGuest==null) return;
            string id=selectedChest.id;
            var status=ArenaChestSlots.Read(leagueChestState,selectedChestSlot,LeagueChestNow);
            if(status==ChestSlotState.Ready) { CollectArenaChest(); return; }
            if(status==ChestSlotState.Sealed)
            {
                RequestArenaChests(()=>OnlineClient.StartArenaChest(id),_=>LeaveArenaChests());
                return;
            }
            if(status!=ChestSlotState.Opening && status!=ChestSlotState.Waiting) return;
            var existing=progress.Profile.arenaChestPayment;
            if(existing?.guest==arenaGuest.id && existing.chest==id && !string.IsNullOrEmpty(existing.order))
            {
                RequestArenaChests(()=>ReconcileArenaChestPayment(arenaGuest.id),state=>ShowClaim(state,id));
                return;
            }
            ArenaChestPayment payment;
            try { payment=progress.ReserveArenaChest(arenaGuest.id,id,quote); }
            catch(InvalidOperationException e) { leagueChestNotice=e.Message; DrawArenaChests(); return; }
            RequestArenaChests(async ()=>
            {
                try { return await SendChestPayment(payment); }
                catch(GuildServiceFailure e) when (RejectedChestQuote(e))
                {
                    progress.ReleaseArenaChestReservation(payment.order);
                    throw;
                }
            },state=>ShowClaim(state,id));
        }

        void LeaveArenaChests()
        {
            leagueChestPage++;
            OpenArena();
        }

        long LeagueChestNow => leagueChestState==null ? 0 : leagueChestState.serverNowUnixSeconds+
            (long)Math.Max(0,Time.realtimeSinceStartupAsDouble-leagueChestFetchedAt);

        async void RequestArenaChests(Func<Task<NetworkArenaChestState>> request,Action<NetworkArenaChestState> complete=null)
        {
            if (leagueChestBusy || current!=Screen.ArenaChests || arenaGuest==null) return;
            int page=leagueChestPage;
            string guest=arenaGuest.id;
            leagueChestBusy=true;
            leagueChestNotice="";
            DrawArenaChests();
            try
            {
                var state=await request();
                if (!this || page!=leagueChestPage || current!=Screen.ArenaChests) return;
                progress.ApplyArenaChestClaims(state.claims,guest);
                leagueChestState=state;
                leagueChestFetchedAt=Time.realtimeSinceStartupAsDouble;
                complete?.Invoke(state);
            }
            catch(Exception failure)
            {
                if (this && page==leagueChestPage && current==Screen.ArenaChests)
                    leagueChestNotice=failure is GuildServiceFailure ? failure.Message : "Не удалось обновить сундуки. Повторите запрос.";
            }
            finally
            {
                if (this && page==leagueChestPage && current==Screen.ArenaChests)
                {
                    leagueChestBusy=false;
                    DrawArenaChests();
                }
            }
        }

        IEnumerator LeagueChestClock(int page)
        {
            double retryAfter=0;
            while(page==leagueChestPage && current==Screen.ArenaChests)
            {
                yield return new WaitForSecondsRealtime(.25f);
                if (page!=leagueChestPage || current!=Screen.ArenaChests) yield break;
                if (leagueChestState==null) continue;
                long now=LeagueChestNow;
                var soul=leagueChestState.souls;
                if(showingSoulChest)
                {
                    view.ArenaChestView.UpdateSoulChestTimer(soul,now);
                    if (!leagueChestBusy && soul?.nextAtUnixSeconds>0 && now>=soul.nextAtUnixSeconds &&
                        Time.realtimeSinceStartupAsDouble>=retryAfter)
                    {
                        retryAfter=Time.realtimeSinceStartupAsDouble+5;
                        RequestArenaChests(OnlineClient.ArenaChests);
                    }
                    continue;
                }
                if(view.ArenaChestView.UpdateChestDock(leagueChestState,now) && !leagueChestBusy) DrawArenaChests();
                if(string.IsNullOrEmpty(leagueChestNotice)) view.ArenaChestView.UpdateChestCard(now,leagueChestBusy);
                if (leagueChestState.autoEnabled && !leagueChestBusy && Time.realtimeSinceStartupAsDouble>=retryAfter &&
                    leagueChestState.chests?.Any(c=>c.startedAtUnixSeconds>0 && c.readyAtUnixSeconds<=now)==true)
                {
                    retryAfter=Time.realtimeSinceStartupAsDouble+5;
                    RequestArenaChests(OnlineClient.ArenaChests);
                }
            }
        }

        string LeagueChestPrizeName(NetworkArenaChestReward r)
        {
            string name=r.type switch
            {
                1 when ItemCatalog.Load().TryGetItem(r.itemId,out var item) => item.Category==4 ? "Квант «"+item.Name+"»" : item.Name,
                3=>"Золото", 6=>"Монеты Арены", 10=>"Кристаллы", 12=>"Монеты реликвий", _=>"Награда "+r.type
            };
            return name;
        }

        void DrawArenaChests()
        {
            if(showingSoulChest)
            {
                var soul=leagueChestState?.souls;
                DrawArenaHub();
                view.ArenaChestView.ShowArenaSoulChest(soul,LeagueChestNow,leagueChestNotice,leagueChestBusy,
                    ()=>RequestArenaChests(OnlineClient.ArenaChests),
                    ()=>RequestArenaChests(()=>OnlineClient.ReserveSoulChest((soul.reserved?.Length??0)+1)));
                return;
            }
            DrawArenaHub();
            if(shownChestClaim!=null)
            {
                var items=shownChestClaim.rewards.Select(r=>
                {
                    ItemDefinition item=null;
                    if(r.type==1) ItemCatalog.Load().TryGetItem(r.itemId,out item);
                    var icon=r.type switch
                    {
                        1 when item!=null => ItemIcon(item),
                        6 => GameAssets.Load<Texture2D>("BattleArena/Presentation/ArenaMap/Coin"),
                        12 => GameAssets.Load<Texture2D>("BattleArena/Presentation/ArenaMap/RelicCoin"),
                        3 => GameAssets.Load<Texture2D>("BattleArena/ChestDock/gold"),
                        10 => GameAssets.Load<Texture2D>("BattleArena/ChestDock/gems"),
                        _ => null
                    };
                    return (LeagueChestPrizeName(r),r.amount,icon,item);
                }).ToArray();
                view.ArenaChestView.ShowChestReceipt(selectedChestSlot,selectedChest.typeId,selectedChest.level,items,progress.Profile.coins,
                    progress.Profile.gems,progress.Profile.arenaCoins,LeaveArenaChests);
                return;
            }
            if(selectedChest==null) { view.ArenaChestView.ShowChestPrivilege(LeaveArenaChests); return; }
            var status=ArenaChestSlots.Read(leagueChestState,selectedChestSlot,LeagueChestNow);
            var active=ArenaChestSlots.At(leagueChestState,selectedChestSlot);
            if(active?.id!=selectedChest.id)
            {
                ShowClaim(leagueChestState,selectedChest.id);
                if(shownChestClaim!=null) DrawArenaChests(); else LeaveArenaChests();
                return;
            }
            selectedChest=active;
            view.ArenaChestView.ShowChestCard(active,status,LeagueChestNow,progress.Profile.gems,leagueChestBusy,leagueChestNotice,
                LeaveArenaChests,AcceptArenaChest,()=>RequestArenaChests(()=>ReconcileArenaChestPayment(arenaGuest.id)));
        }
    }
}
