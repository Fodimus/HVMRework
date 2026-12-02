#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Online;
using BattleArena.Arena;
using BattleArena.Arena.Training;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignArenaChestCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignArenaChestCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareArenaChestCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=30;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.AddRange(new[]{1,2,3});
                p.chapterAnnouncementsThrough=1;
                p.Hero(1).equipment=new[]{102};
                p.gems=200;
                p.arenaTrainingWins=ArenaTrainingCatalog.Load().Opponents.Select(o=>new ArenaTrainingReceipt
                    {opponentId=o.Id,victory=true,token="training-"+o.Id}).ToList();
            });
        }

        internal 
        async Task<NetworkArenaChestState> ReadLeagueChestState()
        {
            using(var observer=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local())) return await observer.ArenaServiceClient.ArenaChests();
        }

        internal IEnumerator ArenaSoulScenario()
        {
            string path=Path.Combine(core.folder,"soul-reservations.json");
            yield return CampaignPlayerCheck.AwaitButton("Arena"); CampaignPlayerCheck.Click("Arena"); yield return CampaignPlayerCheck.AwaitButton("ArenaSoulChest");
            CampaignPlayerCheck.Click("ArenaSoulChest"); yield return CampaignPlayerCheck.AwaitButton("SoulRefresh");
            CampaignPlayerCheck.Require(GameObject.Find("SoulHelp") && !GameObject.Find("ArenaChestDetail"),"The soul card opened the ordinary chest slots.");
            var read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
            var state=read.GetAwaiter().GetResult().souls;
            var before=core.Saved();
            if(core.checkMode=="arena-souls-progress")
            {
                CampaignPlayerCheck.Require(state.progress>0 && state.progress<35 && !CampaignPlayerCheck.ButtonNamed("SoulReserve") &&
                    GameObject.Find("SoulHelp").GetComponent<Text>().text.Contains("Побеждайте"),"Missing partial progress and original hint.");
                core.Capture("arena-souls-progress.png");
            }
            else
            {
                if(core.checkMode=="arena-souls")
                {
                    CampaignPlayerCheck.Require(state.progress==70 && state.available==2 && state.reserved.Length==0,"Expected two earned chests.");
                    for(int n=1;n<=2;n++)
                    {
                        yield return CampaignPlayerCheck.AwaitButton("SoulReserve");
                        if(n==1){yield return new WaitForEndOfFrame();core.Capture("arena-souls-ready.png");}
                        CampaignPlayerCheck.Click("SoulReserve"); yield return CampaignPlayerCheck.AwaitButton("SoulRefresh");
                        read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
                        state=read.GetAwaiter().GetResult().souls;
                        CampaignPlayerCheck.Require(state.reserved.Length==n && state.progress==70-n*35 && state.available==2-n &&
                            state.reserved[n-1].sequence==n && state.reserved[n-1].chestType==18 && state.reserved[n-1].level==1,
                            "Reservation lost a chest, level or soul balance.");
                    }
                    File.WriteAllText(path,JsonUtility.ToJson(state));
                }
                CampaignPlayerCheck.Require(state.progress==0 && state.available==0 && state.reserved.Length==2 && state.nextAtUnixSeconds>0 &&
                    !CampaignPlayerCheck.ButtonNamed("SoulReserve") && GameObject.Find("SoulSealed").GetComponent<Text>().text.Contains("Предметы ещё не выданы"),
                    "The cooldown, sealed chest notice or daily stock is wrong.");
                CampaignPlayerCheck.Click("SoulRefresh"); yield return CampaignPlayerCheck.AwaitButton("SoulRefresh");
                read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
                CampaignPlayerCheck.Require(JsonUtility.ToJson(read.GetAwaiter().GetResult().souls)==File.ReadAllText(path),"Reservation changed after reloading.");
                yield return new WaitForEndOfFrame();core.Capture("arena-souls-sealed.png");
            }
            var after=core.Saved();
            CampaignPlayerCheck.Require(before.coins==after.coins && before.gems==after.gems && before.arenaCoins==after.arenaCoins &&
                before.relicCoins==after.relicCoins && ChestInventory(before.items).OrderBy(x=>x.Key).SequenceEqual(
                    ChestInventory(after.items).OrderBy(x=>x.Key)),"A sealed chest was incorrectly paid as loose loot.");
            CampaignPlayerCheck.Click("SoulClose"); yield return CampaignPlayerCheck.AwaitButton("ArenaSoulChest");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ArenaChestSlot4");
            CampaignPlayerCheck.Require(GameObject.Find("ChestPrivilege") && !GameObject.Find("SoulChestDetail"),"Return to the ordinary chest dock failed.");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChestPrivilegeOk");
        }

        internal 
        static Dictionary<int,long> ChestInventory(IEnumerable<ItemQuantity> items) =>
            items.Where(i=>i.count>0).GroupBy(i=>i.id).ToDictionary(g=>g.Key,g=>g.Sum(i=>i.count));

        internal 
        static void CheckLeagueChestDeposit(PlayerJourney p,NetworkArenaChestClaim claim,LeagueChestProof proof)
        {
            long Amount(int type) => claim.rewards.Where(r=>r.type==type).Sum(r=>(long)r.amount);
            CampaignPlayerCheck.Require(claim.chestId==proof.id && Amount(6)==30 && p.arenaCoins==proof.arena+30 &&
                p.coins==proof.gold+Amount(3) && p.gems==proof.gems+Amount(10)-claim.gemsSpent && p.relicCoins==proof.relic+Amount(12),
                "Server receipt and actual wallet deltas disagree.");
            var expected=ChestInventory(proof.bag);
            foreach (var r in claim.rewards.Where(r=>r.type==1))
                expected[r.itemId]=(expected.TryGetValue(r.itemId,out var count) ? count : 0)+r.amount;
            var actual=ChestInventory(p.items);
            CampaignPlayerCheck.Require(claim.rewards.Any(r=>r.type==1) && actual.Count==expected.Count &&
                expected.All(e=>actual.TryGetValue(e.Key,out var n) && n==e.Value),
                "Unexpected drops or inventory quantities for the silver chest.");
            CampaignPlayerCheck.Require(p.arenaChestReceipts?.Count==1 && p.arenaChestReceipts[0]==claim.id &&
                (p.introQuests?.arenaChestsOpened ?? 0)==proof.opened+(proof.questAvailable?1:0),
                "Chest receipt or introductory quest counter changed more than once.");
        }

        internal IEnumerator AwaitChestDock()
        {
            bool Ready() => CampaignPlayerCheck.ButtonNamed("ArenaQueue") && !GameObject.Find("ArenaChestDetail") &&
                !GameObject.Find("ArenaChestReceipt") && !GameObject.Find("ChestPrivilege");
            yield return CampaignArenaCheck.ArenaWait(Ready,15);
            CampaignPlayerCheck.Require(Ready(),"Ranked chest dock did not return to the foreground.");
        }

        internal IEnumerator ArenaChestScenario()
        {
            string proofFile=Path.Combine(core.folder,"league-chest-proof.json");
            yield return CampaignPlayerCheck.AwaitButton("Arena"); CampaignPlayerCheck.Click("Arena"); yield return AwaitChestDock();
            CampaignPlayerCheck.Require(GameObject.Find("ChestSlot3") && GameObject.Find("ChestSlot4/ShadowChest") &&
                !CampaignPlayerCheck.ButtonNamed("ArenaChests"),"The ordinary dock must have independent slots and the champion privilege silhouette.");
            var read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
            var state=read.GetAwaiter().GetResult();
            CampaignPlayerCheck.Require(state.capacity==4 && !state.autoAvailable && !CampaignPlayerCheck.ButtonNamed("ChestAuto"),"First league should use manual opening.");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ArenaChestSlot4");
            CampaignPlayerCheck.Require(GameObject.Find("PrivilegeHelp"),"The fifth slot must explain champion privileges.");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChestPrivilegeOk");
            yield return AwaitChestDock();
            if(core.checkMode=="arena-chest-peer")
            {
                CampaignPlayerCheck.Require(state.chests.Length==0 && state.claims.Length==0 && !CampaignPlayerCheck.ButtonNamed("ArenaChestSlot0"),
                    "An ordinary empty slot must remain passive.");
                yield return new WaitForEndOfFrame(); core.Capture("league-chest-00-peer.png");
                yield break;
            }
            bool rush=core.checkMode.Contains("-rush");
            if(core.checkMode=="arena-chest-start" || core.checkMode=="arena-chest-rush")
            {
                var chest=state.chests.Single(c=>c.slot==0);
                CampaignPlayerCheck.Require(chest.typeId==1 && chest.level==1 && chest.startedAtUnixSeconds==0 &&
                    GameObject.Find("ChestSlot0/ChestModel").GetComponent<Presentation.IllustrationMotionGraphic>().ClipName=="Static",
                    "The sealed silver chest does not have its static model.");
                yield return new WaitForEndOfFrame(); core.Capture("league-chest-01-sealed.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ArenaChestSlot0");
                yield return CampaignPlayerCheck.AwaitButton("ChestAccept");
                CampaignPlayerCheck.Require(GameObject.Find("ArenaChestDetail") && GameObject.Find("Guaranteed6").GetComponent<Text>().text=="30",
                    "The detail does not show the selected chest and its level-one guaranteed coins.");
                yield return new WaitForEndOfFrame(); core.Capture("league-chest-01-details.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChestAccept");
                yield return AwaitChestDock();
                read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
                var fresh=read.GetAwaiter().GetResult();
                var timed=fresh.chests.Single(c=>c.id==chest.id);
                CampaignPlayerCheck.Require(timed.readyAtUnixSeconds-timed.startedAtUnixSeconds==3600 && GameObject.Find("TimerAnimation") &&
                    GameObject.Find("PanelGlint") && GameObject.Find("ChestTime0").GetComponent<Text>().text.Contains(":"),
                    "Silver countdown or authored timer animation is missing.");
                yield return new WaitForSecondsRealtime(.3f); core.Capture("league-chest-02-timer.png");
                var target=rush?fresh.chests.Single(c=>c.slot==1):timed;
                var p=core.Saved();
                var proof=new LeagueChestProof { id=target.id,arena=p.arenaCoins,gold=p.coins,gems=p.gems,relic=p.relicCoins,
                    started=timed.startedAtUnixSeconds,ready=timed.readyAtUnixSeconds,bag=p.items.ToArray(),
                    opened=p.introQuests?.arenaChestsOpened??0,questAvailable=p.IntroQuestProgressComponent.OpenIntroGroup()>=3 };
                File.WriteAllText(proofFile,JsonUtility.ToJson(proof));
                if(!rush) yield break;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ArenaChestSlot1");
                yield return CampaignPlayerCheck.AwaitButton("ChestAccept");
                int price=ArenaChestSlots.RushCost(target,fresh.serverNowUnixSeconds);
                CampaignPlayerCheck.Require(price==28 && GameObject.Find("ChestAcceptLabel").GetComponent<Text>().text.Contains(price.ToString()),
                    "The waiting chest did not quote the full source cost.");
                core.Capture("league-chest-06-rush.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChestAccept");
            }
            var savedProof=JsonUtility.FromJson<LeagueChestProof>(File.ReadAllText(proofFile));
            if(core.checkMode=="arena-chest-claim")
            {
                var held=state.chests.Single(c=>c.id==savedProof.id);
                CampaignPlayerCheck.Require(held.startedAtUnixSeconds==savedProof.started && held.readyAtUnixSeconds==savedProof.ready &&
                    state.serverNowUnixSeconds>=savedProof.ready &&
                    GameObject.Find("ChestSlot0/ChestModel").GetComponent<Presentation.IllustrationMotionGraphic>().ClipName=="Ready",
                    "The completed timer did not restore the ready animation.");
                yield return new WaitForEndOfFrame(); core.Capture("league-chest-03-ready.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ArenaChestSlot0");
            }
            if(!core.checkMode.EndsWith("restore",StringComparison.Ordinal))
            {
                yield return CampaignPlayerCheck.AwaitButton("ChestDone");
                CampaignPlayerCheck.Require(GameObject.Find("ChestLoot") && GameObject.Find("Reward0") && GameObject.Find("ArenaCoins") &&
                    GameObject.Find("OpeningBackdrop").GetComponent<RawImage>().texture.name=="Opening" &&
                    GameObject.Find("OpenedChest").GetComponent<Presentation.IllustrationMotionGraphic>().ClipName=="Opened",
                    "Opening must show the chest animation and actual awarded contents.");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("InspectChestReward0");
                CampaignPlayerCheck.Require(!string.IsNullOrWhiteSpace(GameObject.Find("RewardLabel").GetComponent<Text>().text),
                    "A visible reward must reveal its own name.");
                yield return new WaitForSecondsRealtime(.35f); core.Capture("league-chest-04-loot.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChestDone");
                yield return AwaitChestDock();
            }
            read=ReadLeagueChestState(); yield return CampaignArenaCheck.ArenaWait(()=>read.IsCompleted,12);
            var final=read.GetAwaiter().GetResult();
            int slot=rush?1:0;
            CampaignPlayerCheck.Require(final.chests.All(c=>c.slot!=slot) && final.claims.Length==1 && !CampaignPlayerCheck.ButtonNamed("ArenaChestSlot"+slot),
                "Collected chest still occupies its slot.");
            var receipt=final.claims.Single();
            CampaignPlayerCheck.Require(receipt.gemsSpent==(rush?28:0) && string.IsNullOrEmpty(core.Saved().arenaChestPayment?.order),
                "The paid order has an unexpected settlement.");
            CheckLeagueChestDeposit(core.Saved(),receipt,savedProof);
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode.EndsWith("restore",StringComparison.Ordinal)?"league-chest-05-restored.png":"league-chest-04-dock.png");
            Debug.Log("ARENA_CHEST_CHECK "+savedProof.id+" "+JsonUtility.ToJson(receipt));
        }
    }

    [Serializable] internal sealed class LeagueChestProof
        {
            public string id;
            public long arena, gold, gems, relic, started, ready;
            public int opened;
            public bool questAvailable;
            public ItemQuantity[] bag;
        }
}
#endif
