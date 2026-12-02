#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        [Serializable] sealed class ArenaShopProof
        {
            public int item;
            public long count, balance, period;
            public string batch;
        }

        IEnumerator ArenaEconomyScenario()
        {
            bool peer=checkMode=="arena-economy-peer", restore=checkMode=="arena-economy-restore";
            var proofFile=Path.Combine(folder,"arena-economy-purchase.json");
            yield return AwaitButton("Arena"); Click("Arena");
            yield return AwaitButton("ArenaPrevious");
            Require(ButtonNamed("ArenaPrevious") && ButtonNamed("ArenaMarket"),"Ranked guest has no finished match.");
            NetworkArenaHistory journal;
            using (var observer=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local()))
            {
                var task=observer.ArenaHistory();
                yield return ArenaWait(()=>task.IsCompleted,15);
                Require(task.IsCompleted,"Timed out reading ranked receipts.");
                journal=task.GetAwaiter().GetResult();
            }
            var opening=journal.receipts.Single(r=>string.IsNullOrEmpty(r.matchId));
            var matchReceipt=journal.receipts.Single(r=>!string.IsNullOrEmpty(r.matchId));
            Require(journal.paidWinLimit==40 && journal.paidWinsToday==(peer ? 0 : 1) && journal.nextLeagueRating==400 &&
                GameObject.Find("PaidWins")?.GetComponent<Text>()?.text.EndsWith(journal.paidWinsToday+" / 40")==true &&
                GameObject.Find("NextLeague")?.GetComponent<Text>()?.text.Contains("400")==true,
                "Missing daily reward count or next league threshold in the arena hub.");
            Require(journal.self.league==1 && journal.receipts.Length==2 && opening.openingCoins==500 &&
                matchReceipt.guestId==opening.guestId && matchReceipt.arenaCoins==(peer ? 0 : 1) &&
                matchReceipt.teamExp==(peer ? 0 : 4) && matchReceipt.paidWinNumber==(peer ? 0 : 1),
                "Unexpected league-opening, winner, loser, or paid-win receipt.");
            var profile=Saved();
            Require(profile.arenaEconomyReceipts!=null && profile.arenaEconomyReceipts.Count==2 &&
                journal.receipts.All(r=>profile.arenaEconomyReceipts.Contains(r.id)) &&
                profile.teamExperience==matchReceipt.teamExp,
                "Authenticated receipt IDs or the team's XP did not reach the clean fixture.");
            long earned=opening.openingCoins+matchReceipt.arenaCoins;
            Require(profile.arenaCoins==earned-(restore ? 60 : 0),"Wrong arena wallet before opening match history.");
            yield return new WaitForEndOfFrame();
            if (!restore) Capture(peer ? "arena-economy-01-peer.png" : "arena-economy-01-winner.png");
            Click("ArenaLadder"); yield return null;
            var board=GameObject.Find("Standings")?.GetComponent<ScrollRect>();
            var firstRow=board ? board.content.Find("Player1") : null;
            var firstRating=firstRow ? firstRow.Find("Rating")?.GetComponent<Text>()?.text : null;
            var self=board ? board.transform.parent.Find("Self")?.GetComponent<Text>()?.text : null;
            Require(firstRating==journal.leaders[0].rating.ToString() &&
                self==$"Ваше место: {journal.self.place}    Рейтинг: {journal.self.rating}",
                $"Arena ladder did not display the server standings. Top='{firstRating}', self='{self}'.");
            if (!peer && !restore) Capture("arena-ranked-ladder.png");
            Click("Back"); yield return AwaitButton("ArenaPrevious");
            Click("ArenaPrevious"); yield return AwaitButton("ArenaReturn"); Click("ArenaReturn");
            yield return AwaitButton("ArenaPrevious");
            Require(Saved().arenaCoins==profile.arenaCoins && Saved().teamExperience==profile.teamExperience &&
                Saved().arenaEconomyReceipts.Count==2,"Reopening the fight applied its rewards again.");
            if (peer) yield break;

            Click("ArenaMarket"); yield return AwaitButton("MarketRefresh");
            Require(ButtonNamed("MarketRefresh") && !ButtonNamed("MarketOffer200") && !ButtonNamed("MarketOffer300"),
                "First league did not lock the higher league quantum offers.");
            profile=Saved();
            var offer=profile.arenaMarket.offers.Single(o=>o.slot==100);
            if (restore)
            {
                var proof=JsonUtility.FromJson<ArenaShopProof>(File.ReadAllText(proofFile));
                Require(profile.arenaCoins==proof.balance && profile.GetItemCount(proof.item)==proof.count &&
                    (profile.arenaMarket.period>proof.period || (offer.sold && offer.item==proof.item &&
                    profile.arenaMarket.batch==proof.batch && !ButtonNamed("MarketOffer100"))),
                    "Arena shop stock, coins or personal quantum changed on restart.");
                RevealMarketOffer(100); yield return new WaitForEndOfFrame(); Capture("arena-economy-04-restored.png");
                yield break;
            }
            Require(offer.currency==4 && offer.total==60 && offer.quantity==1 && offer.requiredArenaLeague==1,
                "The first league must offer one personal quantum for 60 arena coins.");
            RevealMarketOffer(100); Click("MarketOffer100"); yield return AwaitButton("MarketConfirm");
            var panel=GameObject.Find("MarketConfirmation");
            Require(panel && panel.transform.Find("Icon").GetComponent<RawImage>().texture,"Missing hero portrait on the quantum.");
            yield return new WaitForEndOfFrame(); Capture("arena-economy-02-quantum.png");
            Click("MarketConfirm"); yield return AwaitButton("MarketRefresh");
            var after=Saved();
            Require(after.arenaCoins==earned-60 && after.GetItemCount(offer.item)==profile.GetItemCount(offer.item)+1 &&
                after.gems==profile.gems && after.coins==profile.coins && !ButtonNamed("MarketOffer100"),
                "Arena purchase did not debit the arena wallet and deliver the quantum exactly once.");
            File.WriteAllText(proofFile,JsonUtility.ToJson(new ArenaShopProof {item=offer.item,
                count=after.GetItemCount(offer.item),balance=after.arenaCoins,batch=after.arenaMarket.batch,period=after.arenaMarket.period}));
            Capture("arena-economy-03-purchased.png");
            Debug.Log($"ARENA_ECONOMY_WIN guest={opening.guestId} match={matchReceipt.matchId} opening={opening.openingCoins} "+
                $"win={matchReceipt.arenaCoins} xp={matchReceipt.teamExp} item={offer.item} price={offer.total} remaining={after.arenaCoins}");
        }
    }
}
#endif
