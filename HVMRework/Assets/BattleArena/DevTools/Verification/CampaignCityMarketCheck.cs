#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Market;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        [Serializable]
        sealed class MarketReceipt
        {
            public string batch;
            public long period, gold, gems, potions, stones;
            public int stoneItem;
        }

        void PrepareCityMarketCheck()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=13;
                p.coins=40000; p.gems=500;
                p.completedStages.Add(1); p.RecordStageStars(1,3);
                p.introductoryBattleWon=true;
            });
        }

        static void RevealMarketOffer(int slot)
        {
            var scroll=GameObject.Find("MarketGoods").GetComponent<ScrollRect>();
            var card=(RectTransform)GameObject.Find("MarketLot"+slot).transform;
            Canvas.ForceUpdateCanvases();
            float excess=scroll.content.rect.height-scroll.viewport.rect.height;
            float center=-card.anchoredPosition.y+(card.rect.height-scroll.viewport.rect.height)*0.5f;
            scroll.verticalNormalizedPosition=excess<=0 ? 1f : 1f-Mathf.Clamp01(center/excess);
            scroll.StopMovement();
        }

        IEnumerator CityMarketScenario()
        {
            var receiptFile=Path.Combine(folder,"market-check-receipt.json");
            yield return AwaitButton("CityBuilding9"); Click("CityBuilding9");
            yield return AwaitButton("MarketRefresh");
            Require(ButtonNamed("MarketRefresh"),"Market did not open from building 9.");
            var profile=Saved();
            if (checkMode=="city-market-restore")
            {
                var receipt=JsonUtility.FromJson<MarketReceipt>(File.ReadAllText(receiptFile));
                Require(profile.coins==receipt.gold && profile.gems==receipt.gems &&
                    profile.GetItemCount(218)==receipt.potions && profile.GetItemCount(receipt.stoneItem)==receipt.stones,
                    "Market purchases or wallet balances changed on restart.");
                if (profile.cityMarket.period==receipt.period)
                    Require(profile.cityMarket.batch==receipt.batch && !ButtonNamed("MarketOffer600") &&
                        !ButtonNamed("MarketOffer100") && profile.cityMarket.paidRefreshes==1,
                        "The stock or purchase limit changed before the next reset.");
                else
                    Require(profile.cityMarket.period>receipt.period && profile.cityMarket.offers.All(o=>!o.sold),
                        "Natural rotation restored the wrong stock.");
                RevealMarketOffer(100);
                yield return new WaitForEndOfFrame(); Capture("market-04-restored.png");
                Click("Back"); yield return AwaitButton("CityBuilding9");
                Require(ButtonNamed("CityBuilding9"),"Back did not return to the city.");
                yield break;
            }

            var initial=profile.cityMarket;
            Require(initial.offers.Length==15 && initial.offers.Select(o=>o.slot).Distinct().Count()==15,
                "Expected fifteen separate offers.");
            yield return new WaitForEndOfFrame(); Capture("market-00-goods.png");
            RevealMarketOffer(700); Click("MarketOffer700");
            Require(!ButtonNamed("MarketConfirm") && GameObject.Find("MarketFunds").GetComponent<Text>().text.Contains("золота"),
                "Offer for 70,000 gold allowed a purchase with only 40,000 gold.");
            Click("Back"); yield return AwaitButton("MarketRefresh");
            Require(Saved().coins==40000 && Saved().GetItemCount(218)==profile.GetItemCount(218),
                "Opening an unaffordable offer charged for it.");
            Click("MarketRefresh"); yield return AwaitButton("MarketConfirmRefresh"); Click("MarketConfirmRefresh");
            yield return AwaitButton("MarketRefresh");
            var refreshed=Saved();
            Require(refreshed.cityMarket.batch!=initial.batch && refreshed.cityMarket.paidRefreshes==1 &&
                refreshed.gems==450 && refreshed.coins==40000 && refreshed.cityMarket.offers.Length==15 &&
                CampaignProgress.CityMarketRefreshCost(refreshed.cityMarket,DateTimeOffset.UtcNow.ToUnixTimeSeconds())==80,
                "Manual refresh did not charge 50 crystals or advance the next price to 80.");

            var potion=refreshed.cityMarket.offers.Single(o=>o.slot==600);
            Require(potion.item==218 && potion.currency==1 && potion.total==35000 && potion.quantity==10,
                "Ten medium experience potions must cost 35,000 gold at team level 13.");
            RevealMarketOffer(600); Click("MarketOffer600"); yield return AwaitButton("MarketConfirm");
            yield return new WaitForEndOfFrame(); Capture("market-01-potion.png");
            Click("MarketConfirm"); yield return AwaitButton("MarketRefresh");
            var afterGold=Saved();
            Require(!ButtonNamed("MarketOffer600") && afterGold.coins==5000 &&
                afterGold.GetItemCount(218)==refreshed.GetItemCount(218)+10 && afterGold.gems==450,
                "Gold offer did not settle exactly once.");
            var stone=afterGold.cityMarket.offers.Single(o=>o.slot==100);
            Require(stone.currency==2 && stone.quantity==1 && stone.total>0 && stone.total<=450,
                "Slot 1 must sell a personal quantum for crystals.");
            RevealMarketOffer(100); Click("MarketOffer100"); yield return AwaitButton("MarketConfirm");
            var portrait=GameObject.Find("MarketConfirmation").transform.Find("Icon").GetComponent<RawImage>();
            Require(portrait.enabled && portrait.texture,"Personal quantum does not show its hero portrait.");
            yield return new WaitForEndOfFrame(); Capture("market-02-quantum.png");
            Click("MarketConfirm");
            yield return AwaitButton("MarketRefresh");
            var final=Saved();
            Require(final.coins==afterGold.coins && final.gems==afterGold.gems-stone.total &&
                final.GetItemCount(stone.item)==afterGold.GetItemCount(stone.item)+1 && !ButtonNamed("MarketOffer100") &&
                !ButtonNamed("MarketOffer600") && final.cityMarket.offers.Count(o=>o.sold)==2,
                "Crystal offer changed the wrong wallet, item, or stock limit.");
            File.WriteAllText(receiptFile,JsonUtility.ToJson(new MarketReceipt { batch=final.cityMarket.batch,
                period=final.cityMarket.period, gold=final.coins, gems=final.gems, potions=final.GetItemCount(218),
                stoneItem=stone.item, stones=final.GetItemCount(stone.item) }));
            RevealMarketOffer(600);
            yield return new WaitForEndOfFrame(); Capture("market-03-purchases.png");
            Debug.Log($"MARKET_CHECK gold={final.coins} gems={final.gems} potion=218x10 stone={stone.item}x1 sold=2");
        }
    }
}
#endif
