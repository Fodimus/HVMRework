#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Market;
using BattleArena.Progression;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareGuildExpeditionShopCheck()
        {
            if(!guildMode.StartsWith("guild-shop-",StringComparison.Ordinal) || guildMode=="guild-shop-restore") return;
            string file=Path.Combine(folder,"campaign-v1.json");
            var fixture=JObject.Parse(File.ReadAllText(file));
            fixture.Remove("guildExpeditionShop");
            fixture.Remove("shop_guild_expedition");
            fixture.Remove("markets");
            fixture["teamLevel"]=guildMode=="guild-shop-44" ? 44 : 45;
            fixture["user"]=new JObject {["resources"]=new JObject {["expedition_coins"]=40}};
            ((JArray)fixture["items"]).RemoveAll();
            // A control snapshot of issued rows and slot rules, never a production loot table.
            JObject Row(int group,int item,int quantity)=>new JObject {["slot_id"]=group,["id"]=item,["type"]=0,
                ["count"]=quantity,["buy_price"]=30,["currency"]=7,["buy_count"]=0,["discount"]=0};
            if(guildMode!="guild-shop-empty")
            {
                fixture["shop_guild_expedition"]=new JObject {
                    ["config"]=new JObject {["level"]=1,["line"]=1,["new_level"]=guildMode=="guild-shop-pending"?2:0},
                    ["1"]=Row(1,101,1), ["2"]=Row(1,102,2), ["3"]=Row(2,116,1), ["4"]=Row(3,101,1) };
                fixture["markets"]=new JArray(new JObject {["name"]="guild_expedition",["slots"]=new JArray(
                    new JObject{["id"]=1,["unlock_level"]=1},new JObject{["id"]=2,["unlock_level"]=2},
                    new JObject{["id"]=3})});
            }
            File.WriteAllText(file,fixture.ToString(Formatting.None));
        }

        IEnumerator GuildExpeditionShopScenario()
        {
            yield return ArenaWait(()=>ButtonNamed("GuestLogin") || ButtonNamed("GuildExpeditionMarket"),12);
            if(ButtonNamed("GuestLogin"))
            {
                EnterText("GuestName","Купец"); Click("GuestLogin");
                yield return PressVisibleWindowButton("GuildCreateTab");
                EnterText("GuildQuery",guildName); EnterText("GuildDescription","Рейд");
                yield return PressVisibleWindowButton("Create");
            }
            yield return PressVisibleWindowButton("GuildExpeditionMarket");
            if(guildMode is "guild-shop-44" or "guild-shop-empty")
            {
                var tip=EntryText("GuildShopHintText");
                Require(tip && tip.text.Contains(guildMode=="guild-shop-44" ? "45" : "этапа рейда") &&
                    !ButtonNamed("GuildShopOffer1"),"Shop did not distinguish an early team from a team with no raid stock");
                var edit=ButtonNamed("GuildEdit");
                Require(!edit || tip.transform.parent.GetSiblingIndex()>edit.transform.GetSiblingIndex(),
                    "The leader's Edit control overlaid the shop hint");
                yield return new WaitForEndOfFrame();Capture(guildMode+".png");
                yield return PressVisibleWindowButton("DismissGuildShopHint");
                Require(ButtonNamed("GuildOrderRating") && !EntryText("GuildShopHintText"),"Shop hint did not close to the roster");
                yield break;
            }
            yield return ArenaWait(()=>EntryText("GuildShopWallet"),8);
            yield return new WaitForSecondsRealtime(.36f);
            if(guildMode=="guild-shop-pending")
            {
                Require(EntryText("GuildShopPending") && !ButtonNamed("GuildShopOffer1") &&
                    !ButtonNamed("GuildShopRefresh"),"An unfinished restock offered old stock or charged for refresh");
                yield return new WaitForEndOfFrame();Capture(guildMode+".png");yield break;
            }
            if(guildMode=="guild-shop-restore")
            {
                var p=Saved();
                Require(p.GetItemCount(101)==1 && p.expeditionCoins==10 && !ButtonNamed("GuildShopOffer1") &&
                    EntryText("GuildShopWallet").text=="10","Cold restart lost the purchase, wallet, or sold state");
                yield break;
            }
            Require(!ButtonNamed("GuildShopRefresh") && !ButtonNamed("GuildShopOffer3") && !ButtonNamed("GuildShopOffer4"),
                "Missing slot rules or raid rank granted purchase access");
            RectTransform Cell(int n)=>(RectTransform)GameObject.Find("GuildShopCell"+n).transform;
            Require(Mathf.Abs(Cell(2).anchoredPosition.x-Cell(1).anchoredPosition.x-(447f-14)/3-7)<.03f &&
                Mathf.Abs(Cell(4).anchoredPosition.y-Cell(1).anchoredPosition.y+105)<.03f,
                "The archived market frame uses three columns separated by seven pixels and a 105-pixel row step");
            yield return new WaitForEndOfFrame();Capture("guild-shop-rows.png");
            yield return PressVisibleWindowButton("GuildShopOffer2");
            Require(EntryText("PurchaseStatus") && !ButtonNamed("GuildShopBuy"),"Insufficient expedition coins allowed purchase");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("GuildShopOffer1");
            yield return new WaitForSecondsRealtime(.36f);
            yield return new WaitForEndOfFrame();Capture("guild-shop-purchase.png");
            var progress=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            var stock=progress.Profile.guildExpeditionShop;
            var quote=stock.rows[0].Quote(stock.level,out _,out _);
            long gems=progress.Profile.gems,gold=progress.Profile.coins;
            yield return PressVisibleWindowButton("GuildShopBuy");
            var saved=Saved();
            Require(!ButtonNamed("GuildShopOffer1") && saved.GetItemCount(101)==1 && saved.expeditionCoins==10 &&
                saved.gems==gems && saved.coins==gold && !progress.BuyGuildExpeditionOffer(stock.batch,quote),
                "Duplicate grant, wrong currency, or lost sale");
            yield return new WaitForEndOfFrame();Capture("guild-shop-sold.png");
            yield return PressVisibleWindowButton("Back");
            Require(ButtonNamed("GuildExpeditionMarket") && ButtonNamed("GuildOrderRating"),"Shop did not restore the roster");
        }
    }
}
#endif
