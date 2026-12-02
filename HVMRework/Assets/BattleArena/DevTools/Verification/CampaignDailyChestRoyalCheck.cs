#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Arena.Training;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Portals;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static readonly int[] SundayPreparedQuests = { 10, 11, 13, 21, 22, 23, 24, 25, 26, 27 };

        void PrepareDailyChestRoyal()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var stages = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(stages, 30, BattleArena.Infrastructure.ProfileStores.Now));
            int[] party = { 1, 2, 45, 4, 593 };
            store.Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 290;
                p.energy = 500; p.coins = 5000000; p.skillPoints = 10;
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(new[] { 1, 18, 1018 });
                foreach (int id in party)
                {
                    if (p.Hero(id) == null) p.heroes.Add(new HeroProgress { unitId = id });
                    var hero = p.Hero(id);
                    hero.level = 290; hero.rank = 12; hero.stars = 9;
                }
                p.Hero(1).equipment = new[] { 102 };
                p.heroes.Add(new HeroProgress { unitId = 8, level = 1, rank = 1, stars = 1 });
                p.heroes.Add(new HeroProgress { unitId = 10, level = 21, rank = 2, stars = 1 });
                p.AddItem(181,1);
                p.AddItem(368,2);
                p.SetTeam(new[] { 8 });
            });
            var service = ProfileStores.OpenProgress(stages, folder);
            var camp = ArenaTrainingCatalog.Load();
            var enemy = camp.Opponents[0];
            var bots = new ArenaParty { IsBot = true, Members = enemy.Heroes.Select(h => new ArenaMember {
                UnitId = h.UnitId, Level = h.Level, Stars = h.Stars, Rank = h.Rank }).ToArray() };
            for (int i = 0; i < 10; i++)
            {
                var attempt = service.EnterArenaTraining(enemy.Id);
                var hero = service.Profile.Hero(attempt.team.Single());
                var own = new ArenaParty { Members = new[] { new ArenaMember {
                    UnitId = hero.unitId, Level = hero.level, Stars = hero.stars, Rank = hero.rank, Equipment = hero.equipment } } };
                var fight = BattleSession.CreateArena(FighterCatalog.Load(), own, bots,
                    Convert.ToUInt32(attempt.token.Substring(0, 8), 16), camp.TimeoutSeconds, camp.LeagueHpMultiplier);
                while (fight.Status == BattleStatus.Running) fight.Tick(.25f);
                Require(fight.ArenaResult == ArenaBattleResult.RightVictory, "Practice opponent failed to defeat the lone level-one hero.");
                service.FinishArenaTraining(attempt.token, false);
            }
            service.Select(party);
            foreach (int id in new[] { 1, 1, 1001, 1001, 1001, 1001, 1001, 2001, 2001, 2001 })
            {
                Require(stages.TryGetStage(id, out var stage), "Missing campaign stage " + id);
                var attempt = service.Enter(stage);
                int alive = CompleteSundayBattle(stages, stage, attempt, service.Profile);
                service.Finish(stage, attempt.token, true, alive);
            }
            for (int i = 0; i < 10; i++) service.Train(1, 0);
            service.Equip(10,3);
            var enchant = service.EnchantEquipment(service.GetEquipmentEnchantment(10,3,368,2));
            Require(enchant.ItemId == 181 && enchant.NewStars == 1 && enchant.Gold == 11200, "Missing paid equipment star.");
            var iron = service.GetWorkshop(DateTimeOffset.UtcNow.ToUnixTimeSeconds()).Single(c => c.Offer.ChestId == 1);
            int price = iron.Offer.Price(iron.Level,false);
            for (int i = 0; i < 5; i++)
            {
                string request = Guid.NewGuid().ToString("N");
                var paid = service.OpenWorkshopChest(1,1,false,price,iron.Level,request);
                Require(!paid.free && paid.price == price && paid.rewards.Count > 0 &&
                    service.OpenWorkshopChest(1,1,false,price,iron.Level,request).id == request, "Invalid iron chest receipt.");
            }
            for (int id = 20001; id <= 20005; id++)
            {
                var attempt = id <= 20002 ? service.EnterTimePortal(id) : service.EnterTrial(id);
                CompleteSundayBattle(stages, IslandBattleCatalog.GetStage(id), attempt, service.Profile);
                if (id <= 20002) service.FinishTimePortal(id, attempt.token, true);
                else service.FinishTrial(id, attempt.token, true);
            }
            var board = service.GetDailyChestBoard();
            Require(board.Day == 20786 && board.SetId == 5 && board.Points == 0 && board.Receipts.Length == 0 &&
                service.GetDailyQuests(out _).Count(q => q.Claimable &&
                    (SundayPreparedQuests.Contains(q.Quest.Id) || q.Quest.Id == 15 || q.Quest.Id == 17)) == 12 &&
                service.Profile.dailyQuests.Progress(17) == 5, "Real Sunday preparation did not produce twelve unpaid tasks.");
            Debug.Log("DAILY_ROYAL_PREP Sunday level 290, ten paid campaign attempts (5 hard and 3 expert), " +
                "ten skill purchases, five active island wins, ten real training losses, one paid enchantment star, " +
                "five paid iron workshop chests. No quest rewards accepted.");
        }

        static int CompleteSundayBattle(CampaignCatalog catalog, CampaignStage stage, StageAttempt ticket, PlayerJourney p)
        {
            var fight = new BattleSession(FighterCatalog.Load(), catalog, stage, ticket.team,
                id => p.Hero(id).level, id => p.Hero(id).equipment, id => p.Hero(id).rank,
                (id, skill) => p.Hero(id).SkillLevelOverride(skill), id => p.Hero(id).stars);
            for (int tick = 0; tick < 9000 && fight.Status == BattleStatus.Running; tick++)
            {
                if (tick % 15 == 0) foreach (int hero in ticket.team) fight.TryUseUltimate(hero);
                fight.Tick(1f / 30);
            }
            Require(fight.Status == BattleStatus.Victory, "Prepared party failed its real battle " + stage.Id + ": " + fight.Status);
            return fight.Heroes.Count(h => h.IsAlive && !h.IsSummon);
        }

        IEnumerator ClaimRoyalDaily(int id)
        {
            var row = GameObject.Find("Quest" + id);
            Require(row && ButtonNamed("ClaimQuest" + id), "Daily objective was not claimable: " + id);
            ScrollToDailyChestRow(row);
            Click("ClaimQuest" + id); yield return null;
            while (ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
        }

        IEnumerator CollectRoyalMilestone(CampaignProgress service,int slot,int threshold,int chestId)
        {
            var board = service.GetDailyChestBoard();
            Require(board.Points == threshold && GameObject.Find("DailyChestProgress").GetComponent<Text>().text
                .EndsWith(threshold + "/14"), "Incorrect progress at threshold " + threshold);
            CheckDailyChestSlot(slot,"Открыть",true);
            yield return new WaitForEndOfFrame(); Capture("daily-royal-ready-" + threshold + ".png");
            var before = Saved();
            Click("DailyChestSlot" + slot); yield return AwaitButton("DailyChestDone");
            var receipt = service.GetDailyChestBoard().Receipts.Single(r => r.slot == slot);
            Require(receipt.chestId == chestId, "Incorrect chest at threshold " + threshold);
            DailyChestWalletCheck.Paid(before,Saved(),receipt);
            CheckRenderedDailyChest(receipt);
            yield return new WaitForEndOfFrame(); Capture("daily-royal-loot-" + threshold + ".png");
            Click("DailyChestDone"); yield return null;
        }

        IEnumerator SyncSundayLeagueChests(CampaignProgress service)
        {
            var args = Environment.GetCommandLineArgs();
            int arg = Array.IndexOf(args,"-royal-service-port");
            int port = 5184;
            if (arg >= 0 && (arg + 1 >= args.Length || !int.TryParse(args[arg + 1],out port)))
                throw new ArgumentException("Expected a loopback port after -royal-service-port.");
            using (var client = new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local(port)))
            {
                Require(client.HasIdentity,"Expected a bound guest with two earned and opened silver league chests.");
                var me = client.Me();
                var chests = client.ArenaChests();
                yield return ArenaWait(() => me.IsCompleted && chests.IsCompleted,15);
                string guest = me.GetAwaiter().GetResult().id;
                var receipts = chests.GetAwaiter().GetResult().claims;
                Require(receipts?.Length == 2 && receipts.Select(r => r.chestId).Distinct().Count() == 2 &&
                    receipts.All(r => r.guestId == guest && r.claimedAtUnixSeconds / 86400 == 20786),
                    "Expected two separate authenticated league chest claims from this Sunday.");
                service.ApplyArenaChestClaims(receipts,guest);
                var proof = DailyChestWalletCheck.Proof(Saved(),service.GetDailyChestBoard());
                service.ApplyArenaChestClaims(receipts.Reverse().ToArray(),guest);
                Require(Saved().dailyQuests.Progress(18) == 2 &&
                    DailyChestWalletCheck.Proof(Saved(),service.GetDailyChestBoard()) == proof,
                    "Re-reading the league chests paid or advanced the objective twice.");
                Debug.Log("DAILY_ROYAL_LEAGUE guest " + guest + ", chest ids " + string.Join(",", receipts.Select(r => r.chestId)));
            }
        }

        IEnumerator DailyChestRoyalScenario(string mode)
        {
            var service = ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            string proofFile = Path.Combine(folder,"daily-royal-proof.txt");
            yield return AwaitButton("Quests"); Click("Quests"); yield return AwaitButton("DailyQuestTab");
            Click("DailyQuestTab"); yield return null;
            if (mode == "daily-chest-royal")
            {
                foreach (int id in SundayPreparedQuests) yield return ClaimRoyalDaily(id);
                yield return CollectRoyalMilestone(service,3,10,4);
                yield return ClaimRoyalDaily(15); yield return ClaimRoyalDaily(17);

                ScrollToDailyChestRow(GameObject.Find("Quest31")); Click("GoToDailyQuest31");
                yield return AwaitButton("GuardianSquad20008"); Click("GuardianSquad20008");
                yield return AwaitButton("StartBattle"); Click("StartBattle");
                yield return ArenaWait(() => GameObject.Find("Enemy0"),15);
                Require(Saved().attempt?.stageId == 20008 && Saved().attempt.Kind == StageAttemptKind.GuardianIsland,
                    "Wrong active guardian.");
                yield return new WaitForEndOfFrame(); Capture("daily-royal-sunday-guardian.png");
                float limit = Time.realtimeSinceStartup + 120;
                Time.timeScale = 5;
                try
                {
                    while (!ButtonNamed("Campaign") && Time.realtimeSinceStartup < limit)
                    {
                        foreach (var hero in new[] { 1, 2, 45, 4, 593 })
                            if (ButtonNamed("Ultimate" + hero)) Click("Ultimate" + hero);
                        yield return null;
                    }
                }
                finally { Time.timeScale = 1; }
                Require(ButtonNamed("Campaign") && Saved().GuardianWinCount(20008) == 1 && !CampaignProgress.Pending(Saved()),
                    "Sunday guardian battle was not won and settled.");
                Click("Campaign"); yield return null;
                if (!ButtonNamed("DailyQuestTab") && ButtonNamed("Back")) { Click("Back"); yield return null; }
                yield return AwaitButton("DailyQuestTab");
                yield return ClaimRoyalDaily(31);
                yield return CollectRoyalMilestone(service,4,13,47);
                yield return SyncSundayLeagueChests(service);
                Click("DailyQuestTab"); yield return null;
                yield return ClaimRoyalDaily(18);
                yield return CollectRoyalMilestone(service,5,14,5);
                File.WriteAllText(proofFile,DailyChestWalletCheck.Proof(Saved(),service.GetDailyChestBoard()));
            }
            else yield return SyncSundayLeagueChests(service);

            var final = service.GetDailyChestBoard();
            var actual = Saved();
            var signReceipt = final.Receipts.Single(r => r.chestId == 47);
            var signs = signReceipt.rewards.Where(r => r.type == 29).ToArray();
            var royal = final.Receipts.Single(r => r.chestId == 5);
            Require(final.Day == 20786 && final.SetId == 5 && final.Points == 14 && final.Receipts.Length == 3 &&
                actual.dailyQuests.claimed.Distinct().Count() == 14 && actual.dailyQuests.Progress(18) == 2 &&
                actual.dailyQuests.Progress(17) == 5 && actual.dailyQuests.Progress(15) == 1 &&
                signs.Length == 3 && signs.Select(r => r.itemId).Distinct().Count() == 3 &&
                signs.All(r => r.amount == 80 && r.itemId >= 22 && r.itemId <= 26) &&
                royal.rewards.Single(r => r.type == 10).amount == 8, "Upper Sunday rewards or original actions differ.");
            foreach (int slot in new[] { 4,5 })
            {
                CheckDailyChestSlot(slot,"Получено",true);
                Click("DailyChestSlot" + slot); yield return AwaitButton("DailyChestDone");
                CheckRenderedDailyChest(final.Receipts.Single(r => r.slot == slot));
                Click("DailyChestDone"); yield return null;
            }
            Require(DailyChestWalletCheck.Proof(Saved(),service.GetDailyChestBoard()) == File.ReadAllText(proofFile),
                "Viewing a paid reward changed the journal, backpack or wallets.");
            yield return new WaitForEndOfFrame(); Capture(mode + "-journal.png");
            Debug.Log("DAILY_ROYAL_FULL live journal 14/14, two authenticated receipts, signs " +
                string.Join(",",signs.Select(s => s.itemId + "=" + s.amount)) + ", royal gems 8.");
        }
    }
}
#endif
