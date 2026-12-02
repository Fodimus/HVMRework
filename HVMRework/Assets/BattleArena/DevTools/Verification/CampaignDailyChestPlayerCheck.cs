#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareDailyChestPlayerCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            Require(catalog.TryGetStage(1, out var stage), "Missing first campaign stage.");
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 25;
                p.coins = 500000;
                p.introductoryBattleWon = true;
                p.sideIntroductionLinesRead = 2;
                p.completedStages.Add(1);
                p.Hero(1).level = 15;
                p.Hero(1).equipment = new[] { 102 };
                p.bossRaidChests = new List<BossRaidChest> {
                    new BossRaidChest { chestId=2, count=2 }, new BossRaidChest { chestId=3, count=3 }
                };
            });
            var service = ProfileStores.OpenProgress(catalog, folder);
            for (int i = 0; i < 10; i++)
            {
                var fight = service.Enter(stage);
                service.Finish(stage, fight.token, true);
                if (i < 9) service.Train(1, 0);
            }
            foreach (int id in new[] { 20001, 20002 })
            {
                var ticket = service.EnterTimePortal(id);
                service.FinishTimePortal(id, ticket.token, true);
            }
            foreach (int id in new[] { 20003, 20004, 20005 })
            {
                var ticket = service.EnterTrial(id);
                service.FinishTrial(id, ticket.token, true);
            }
        }

        IEnumerator RunDailyChestPlayerCheck()
        {
            bool opening = checkMode == "daily-chest-open";
            var service = ProfileStores.OpenProgress(CampaignCatalog.Load(), folder);
            string proof = Path.Combine(folder, "daily-chest-paid.txt");
            yield return AwaitButton("Quests");
            if (opening)
            {
                yield return PressVisibleWindowButton("Collection");
                yield return PressVisibleWindowButton("CollectionHero1");
                yield return PressVisibleWindowButton("TrainHeroSkill10");
                Require(Saved().dailyQuests.skillPurchases == 10, "Tenth paid skill purchase was not saved.");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("Quests");
            }
            Click("Quests"); yield return AwaitButton("DailyQuestTab");
            Click("DailyQuestTab"); yield return null;
            var board = service.GetDailyChestBoard();
            Require(board.SetId == 3 && board.Day == 20786 && board.Milestones.Length == 3,
                "Expected the level 25 board for the Sunday test date.");
            if (opening)
            {
                Require(board.Points == 0 && board.Receipts.Length == 0, "Completed, unpaid quests granted points.");
                CheckDailyChestSlot(1, "За 4 задан", false);
                int[] ids = { 10, 23, 24, 25, 26, 27, 13 };
                for (int n = 0; n < ids.Length; n++)
                {
                    int id = ids[n];
                    var quest = GameObject.Find("Quest" + id);
                    Require(quest && ButtonNamed("ClaimQuest" + id), "Missing earned daily reward " + id);
                    ScrollToDailyChestRow(quest);
                    Click("ClaimQuest" + id); yield return null;
                    while (ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
                    board = service.GetDailyChestBoard();
                    int points = n + 1;
                    Require(board.Points == points && Saved().dailyQuests.claimed.Contains(id) &&
                        GameObject.Find("DailyChestProgress").GetComponent<Text>().text.Contains(points + "/10"),
                        "The player-visible progress did not track claim " + id);
                    if (points == 3) CheckDailyChestSlot(1, "За 4 задан", false);
                    if (points == 6) CheckDailyChestSlot(2, "За 7 задан", false);
                    if (points != 4 && points != 7) continue;
                    int slot = points == 4 ? 1 : 2;
                    CheckDailyChestSlot(slot, "Открыть", true);
                    yield return new WaitForEndOfFrame();
                    Capture("daily-chest-ready-" + slot + ".png");
                    var before = Saved();
                    Click("DailyChestSlot" + slot); yield return AwaitButton("DailyChestDone");
                    board = service.GetDailyChestBoard();
                    var receipt = board.Receipts.Single(r => r.slot == slot);
                    Require(board.Points == points && board.Receipts.Length == slot &&
                        receipt.day == board.Day && receipt.level == 1 && receipt.setId == 3 &&
                        receipt.chestId == slot + 1, "Wrong day, change in points or unrelated receipt.");
                    DailyChestWalletCheck.Paid(before, Saved(), receipt);
                    CheckRenderedDailyChest(receipt);
                    yield return new WaitForEndOfFrame();
                    Capture("daily-chest-loot-" + slot + ".png");
                    Click("DailyChestDone"); yield return null;
                    CheckDailyChestSlot(slot, "Получено", true);
                }
                File.WriteAllText(proof, DailyChestWalletCheck.Proof(Saved(), board));
            }
            Require(board.Points == 7 && board.Receipts.Length == 2 &&
                board.Milestones.All(m => m.Claimed == (m.Slot <= 2) && !m.Claimable) &&
                File.ReadAllText(proof) == DailyChestWalletCheck.Proof(Saved(), board), "Saved totals or payouts changed.");
            foreach (var receipt in board.Receipts.OrderBy(r => r.slot))
            {
                CheckDailyChestSlot(receipt.slot, "Получено", true);
                Click("DailyChestSlot" + receipt.slot); yield return AwaitButton("DailyChestDone");
                CheckRenderedDailyChest(receipt);
                Click(receipt.slot == 1 ? "Back" : "DailyChestDone"); yield return null;
                Require(File.ReadAllText(proof) == DailyChestWalletCheck.Proof(Saved(), service.GetDailyChestBoard()),
                    "Reviewing an old receipt changed rewards or the wallet.");
            }
            CheckDailyChestSlot(3, "За 10 задан", false);
            yield return new WaitForEndOfFrame(); Capture(checkMode + "-journal.png");
            Click("Back"); yield return AwaitButton("Inventory");
            yield return PressVisibleWindowButton("Inventory");
            if (!ButtonNamed("BagTabEquipment")) yield return PressVisibleWindowButton("OpenBag");
            int[] received = board.Receipts.SelectMany(r => r.rewards).Where(r => r.type == 1)
                .Select(r => r.itemId).Distinct().ToArray();
            Require(received.Length > 0, "Both chests lacked a guaranteed item.");
            foreach (int id in received)
            {
                Require(ItemCatalog.Load().TryGetItem(id,out var item),"Missing payout definition "+id);
                yield return PressVisibleWindowButton("BagTab"+InventoryCategories.Of(item));
                var tile = GameObject.Find("BagStack" + id);
                Require(tile, "Payout missing from backpack: " + id);
                ScrollToDailyChestRow(tile);
                Click("BagStack" + id); yield return null;
                var count = tile.transform.Find("Count");
                long owned = Saved().GetItemCount(id);
                Require(SkillDetailText("Owned") == owned.ToString() &&
                    (owned == 1 ? !count : count && count.GetComponent<Text>().text == "x"+owned),
                    "Wrong inventory count for " + id);
            }
            yield return new WaitForEndOfFrame(); Capture(checkMode + "-backpack.png");
        }

        static void ScrollToDailyChestRow(GameObject row)
        {
            Canvas.ForceUpdateCanvases();
            var scroll = row.GetComponentInParent<ScrollRect>();
            if (!scroll || !scroll.viewport || scroll.content.rect.height <= scroll.viewport.rect.height) return;
            var rect = (RectTransform)row.transform;
            float distance = -rect.anchoredPosition.y - (scroll.viewport.rect.height - rect.rect.height) / 2;
            scroll.verticalNormalizedPosition = 1 - Mathf.Clamp01(distance / (scroll.content.rect.height - scroll.viewport.rect.height));
            Canvas.ForceUpdateCanvases();
        }

        static void CheckDailyChestSlot(int slot, string prefix, bool available)
        {
            string id = "DailyChestSlot" + slot;
            var tile = GameObject.Find(id);
            var state = tile ? tile.GetComponentsInChildren<Text>().FirstOrDefault(t => t.name == "DailyChestState") : null;
            Require(state && state.text.StartsWith(prefix, StringComparison.Ordinal) &&
                (ButtonNamed(id) != null) == available, "Incorrect journal state or interactivity for " + id);
        }

        static void CheckRenderedDailyChest(DailyChestReceipt receipt)
        {
            Require(GameObject.Find("DailyChestLoot") && GameObject.Find("ChestName").GetComponent<Text>().text.Length > 0,
                "Receipt screen has no heading.");
            for (int i = 0; i < receipt.rewards.Count; i++)
            {
                var tile = GameObject.Find("Loot" + i);
                Require(tile && tile.transform.Find("Name").GetComponent<Text>().text.Length > 0 &&
                    new string(tile.transform.Find("Amount").GetComponent<Text>().text.Where(char.IsDigit).ToArray()) ==
                    receipt.rewards[i].amount.ToString(), "Displayed reward differs from receipt at row " + i);
            }
            Require(!GameObject.Find("Loot" + receipt.rewards.Count), "Receipt contains an uncredited reward row.");
        }
    }

    public static class DailyChestWalletCheck
    {
        public static void Paid(PlayerJourney before, PlayerJourney after, DailyChestReceipt receipt)
        {
            var expected = JsonUtility.FromJson<PlayerJourney>(JsonUtility.ToJson(before));
            foreach (var reward in receipt.rewards)
            {
                if (reward.amount <= 0) throw new Exception("Nonpositive chest reward.");
                if (reward.type == 10) expected.gems = checked(expected.gems + reward.amount);
                else if (reward.type is 1 or 29)
                {
                    var stacks = reward.type == 1 ? expected.items : (expected.signs ??= new List<ItemQuantity>());
                    stacks.Add(new ItemQuantity { id = reward.itemId, count = reward.amount });
                }
                else throw new Exception("Unexpected daily chest reward type " + reward.type);
            }
            if (Wallet(expected) != Wallet(after)) throw new Exception("Chest payout did not match saved balances.");
        }

        public static string Proof(PlayerJourney p, DailyChestBoard b) => Wallet(p) + "|" + b.Day + "|" +
            b.Points + "|" + b.SetId + "|" + string.Join("|", b.Receipts.OrderBy(r => r.slot).Select(r => JsonUtility.ToJson(r)));

        static string Wallet(PlayerJourney p)
        {
            string Stacks(List<ItemQuantity> stacks) => string.Join(",", (stacks ?? new List<ItemQuantity>())
                .GroupBy(x => x.id).OrderBy(g => g.Key).Select(g => g.Key + "=" + g.Sum(v => v.count)));
            return p.coins + "|" + p.gems + "|" + Stacks(p.items) + "|" + Stacks(p.signs) + "|" +
                string.Join(",", p.bossRaidChests?.Select(r => r.chestId + "=" + r.count) ?? Array.Empty<string>()) + "|" +
                string.Join(",", p.bossRaidChestReceipts?.Select(r => r.requestId) ?? Array.Empty<string>()) + "|" +
                string.Join(",", p.arenaChestReceipts ?? new List<string>()) + "|" + (p.introQuests?.arenaChestsOpened ?? 0);
        }
    }
}
#endif
