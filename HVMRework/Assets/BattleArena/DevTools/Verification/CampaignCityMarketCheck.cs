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
    internal sealed class CampaignCityMarketCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCityMarketCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareCityMarketCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=13;
                p.coins=40000; p.gems=500;
                p.completedStages.Add(1); p.CampaignStageStars.RecordStageStars(1,3);
                p.introductoryBattleWon=true;
            });
        }

        internal 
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

        internal IEnumerator CityMarketScenario()
        {
            var receiptFile=Path.Combine(core.folder,"market-check-receipt.json");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding9"); CampaignPlayerCheck.Click("CityBuilding9");
            yield return CampaignPlayerCheck.AwaitButton("MarketRefresh");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("MarketRefresh"),"Market did not open from building 9.");
            var profile=core.Saved();
            if (core.checkMode=="city-market-restore")
            {
                var receipt=JsonUtility.FromJson<MarketReceipt>(File.ReadAllText(receiptFile));
                CampaignPlayerCheck.Require(profile.coins==receipt.gold && profile.gems==receipt.gems &&
                    profile.GetItemCount(218)==receipt.potions && profile.GetItemCount(receipt.stoneItem)==receipt.stones,
                    "Market purchases or wallet balances changed on restart.");
                if (profile.cityMarket.period==receipt.period)
                    CampaignPlayerCheck.Require(profile.cityMarket.batch==receipt.batch && !CampaignPlayerCheck.ButtonNamed("MarketOffer600") &&
                        !CampaignPlayerCheck.ButtonNamed("MarketOffer100") && profile.cityMarket.paidRefreshes==1,
                        "The stock or purchase limit changed before the next reset.");
                else
                    CampaignPlayerCheck.Require(profile.cityMarket.period>receipt.period && profile.cityMarket.offers.All(o=>!o.sold),
                        "Natural rotation restored the wrong stock.");
                RevealMarketOffer(100);
                yield return new WaitForEndOfFrame(); core.Capture("market-04-restored.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding9");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CityBuilding9"),"Back did not return to the city.");
                yield break;
            }

            var initial=profile.cityMarket;
            CampaignPlayerCheck.Require(initial.offers.Length==15 && initial.offers.Select(o=>o.slot).Distinct().Count()==15,
                "Expected fifteen separate offers.");
            yield return new WaitForEndOfFrame(); core.Capture("market-00-goods.png");
            RevealMarketOffer(700); CampaignPlayerCheck.Click("MarketOffer700");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("MarketConfirm") && GameObject.Find("MarketFunds").GetComponent<Text>().text.Contains("золота"),
                "Offer for 70,000 gold allowed a purchase with only 40,000 gold.");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("MarketRefresh");
            CampaignPlayerCheck.Require(core.Saved().coins==40000 && core.Saved().GetItemCount(218)==profile.GetItemCount(218),
                "Opening an unaffordable offer charged for it.");
            CampaignPlayerCheck.Click("MarketRefresh"); yield return CampaignPlayerCheck.AwaitButton("MarketConfirmRefresh"); CampaignPlayerCheck.Click("MarketConfirmRefresh");
            yield return CampaignPlayerCheck.AwaitButton("MarketRefresh");
            var refreshed=core.Saved();
            CampaignPlayerCheck.Require(refreshed.cityMarket.batch!=initial.batch && refreshed.cityMarket.paidRefreshes==1 &&
                refreshed.gems==450 && refreshed.coins==40000 && refreshed.cityMarket.offers.Length==15 &&
                global::BattleArena.Progression.CityMarketProgress.CityMarketRefreshCost(refreshed.cityMarket,DateTimeOffset.UtcNow.ToUnixTimeSeconds())==80,
                "Manual refresh did not charge 50 crystals or advance the next price to 80.");

            var potion=refreshed.cityMarket.offers.Single(o=>o.slot==600);
            CampaignPlayerCheck.Require(potion.item==218 && potion.currency==1 && potion.total==35000 && potion.quantity==10,
                "Ten medium experience potions must cost 35,000 gold at team level 13.");
            RevealMarketOffer(600); CampaignPlayerCheck.Click("MarketOffer600"); yield return CampaignPlayerCheck.AwaitButton("MarketConfirm");
            yield return new WaitForEndOfFrame(); core.Capture("market-01-potion.png");
            CampaignPlayerCheck.Click("MarketConfirm"); yield return CampaignPlayerCheck.AwaitButton("MarketRefresh");
            var afterGold=core.Saved();
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("MarketOffer600") && afterGold.coins==5000 &&
                afterGold.GetItemCount(218)==refreshed.GetItemCount(218)+10 && afterGold.gems==450,
                "Gold offer did not settle exactly once.");
            var stone=afterGold.cityMarket.offers.Single(o=>o.slot==100);
            CampaignPlayerCheck.Require(stone.currency==2 && stone.quantity==1 && stone.total>0 && stone.total<=450,
                "Slot 1 must sell a personal quantum for crystals.");
            RevealMarketOffer(100); CampaignPlayerCheck.Click("MarketOffer100"); yield return CampaignPlayerCheck.AwaitButton("MarketConfirm");
            var portrait=GameObject.Find("MarketConfirmation").transform.Find("Icon").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(portrait.enabled && portrait.texture,"Personal quantum does not show its hero portrait.");
            yield return new WaitForEndOfFrame(); core.Capture("market-02-quantum.png");
            CampaignPlayerCheck.Click("MarketConfirm");
            yield return CampaignPlayerCheck.AwaitButton("MarketRefresh");
            var final=core.Saved();
            CampaignPlayerCheck.Require(final.coins==afterGold.coins && final.gems==afterGold.gems-stone.total &&
                final.GetItemCount(stone.item)==afterGold.GetItemCount(stone.item)+1 && !CampaignPlayerCheck.ButtonNamed("MarketOffer100") &&
                !CampaignPlayerCheck.ButtonNamed("MarketOffer600") && final.cityMarket.offers.Count(o=>o.sold)==2,
                "Crystal offer changed the wrong wallet, item, or stock limit.");
            File.WriteAllText(receiptFile,JsonUtility.ToJson(new MarketReceipt { batch=final.cityMarket.batch,
                period=final.cityMarket.period, gold=final.coins, gems=final.gems, potions=final.GetItemCount(218),
                stoneItem=stone.item, stones=final.GetItemCount(stone.item) }));
            RevealMarketOffer(600);
            yield return new WaitForEndOfFrame(); core.Capture("market-03-purchases.png");
            Debug.Log($"MARKET_CHECK gold={final.coins} gems={final.gems} potion=218x10 stone={stone.item}x1 sold=2");
        }
    }

    [Serializable]
internal         sealed class MarketReceipt
        {
            public string batch;
            public long period, gold, gems, potions, stones;
            public int stoneItem;
        }
}
#endif
