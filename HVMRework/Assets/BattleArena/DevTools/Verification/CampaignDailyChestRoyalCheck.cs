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
    internal sealed class CampaignDailyChestRoyalCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDailyChestRoyalCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareDailyChestRoyal()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var stages = CampaignCatalog.Load();
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(stages, 30, BattleArena.Infrastructure.ProfileStores.Now));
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
            var service = ProfileStores.OpenProgress(stages, core.folder);
            var camp = ArenaTrainingCatalog.Load();
            var enemy = camp.Opponents[0];
            var bots = new ArenaParty { IsBot = true, Members = enemy.Heroes.Select(h => new ArenaMember {
                UnitId = h.UnitId, Level = h.Level, Stars = h.Stars, Rank = h.Rank }).ToArray() };
            for (int i = 0; i < 10; i++)
            {
                var attempt = service.ArenaTrainingProgress.EnterArenaTraining(enemy.Id);
                var hero = service.Profile.Hero(attempt.team.Single());
                var own = new ArenaParty { Members = new[] { new ArenaMember {
                    UnitId = hero.unitId, Level = hero.level, Stars = hero.stars, Rank = hero.rank, Equipment = hero.equipment } } };
                var fight = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), own, bots,
                    Convert.ToUInt32(attempt.token.Substring(0, 8), 16), camp.TimeoutSeconds, camp.LeagueHpMultiplier);
                while (fight.Status == BattleStatus.Running) fight.Tick(.25f);
                CampaignPlayerCheck.Require(fight.ArenaBattle.ArenaResult == ArenaBattleResult.RightVictory, "Practice opponent failed to defeat the lone level-one hero.");
                service.ArenaTrainingProgress.FinishArenaTraining(attempt.token, false);
            }
            service.Select(party);
            foreach (int id in new[] { 1, 1, 1001, 1001, 1001, 1001, 1001, 2001, 2001, 2001 })
            {
                CampaignPlayerCheck.Require(stages.TryGetStage(id, out var stage), "Missing campaign stage " + id);
                var attempt = service.Enter(stage);
                int alive = CompleteSundayBattle(stages, stage, attempt, service.Profile);
                service.Finish(stage, attempt.token, true, alive);
            }
            for (int i = 0; i < 10; i++) service.Train(1, 0);
            service.Equip(10,3);
            var enchant = service.EquipmentEnchanting.EnchantEquipment(service.EquipmentEnchanting.GetEquipmentEnchantment(10,3,368,2));
            CampaignPlayerCheck.Require(enchant.ItemId == 181 && enchant.NewStars == 1 && enchant.Gold == 11200, "Missing paid equipment star.");
            var iron = service.WorkshopProgress.GetWorkshop(DateTimeOffset.UtcNow.ToUnixTimeSeconds()).Single(c => c.Offer.ChestId == 1);
            int price = iron.Offer.Price(iron.Level,false);
            for (int i = 0; i < 5; i++)
            {
                string request = Guid.NewGuid().ToString("N");
                var paid = service.WorkshopProgress.OpenWorkshopChest(1,1,false,price,iron.Level,request);
                CampaignPlayerCheck.Require(!paid.free && paid.price == price && paid.rewards.Count > 0 &&
                    service.WorkshopProgress.OpenWorkshopChest(1,1,false,price,iron.Level,request).id == request, "Invalid iron chest receipt.");
            }
            for (int id = 20001; id <= 20005; id++)
            {
                var attempt = id <= 20002 ? service.TimePortalProgress.EnterTimePortal(id) : service.TrialPortalProgress.EnterTrial(id);
                CompleteSundayBattle(stages, IslandBattleCatalog.GetStage(id), attempt, service.Profile);
                if (id <= 20002) service.TimePortalProgress.FinishTimePortal(id, attempt.token, true);
                else service.TrialPortalProgress.FinishTrial(id, attempt.token, true);
            }
            var board = service.DailyChestProgress.GetDailyChestBoard();
            CampaignPlayerCheck.Require(board.Day == 20786 && board.SetId == 5 && board.Points == 0 && board.Receipts.Length == 0 &&
                service.DailyQuestProgress.GetDailyQuests(out _).Count(q => q.Claimable &&
                    (CampaignPlayerCheck.SundayPreparedQuests.Contains(q.Quest.Id) || q.Quest.Id == 15 || q.Quest.Id == 17)) == 12 &&
                service.Profile.dailyQuests.Progress(17) == 5, "Real Sunday preparation did not produce twelve unpaid tasks.");
            Debug.Log("DAILY_ROYAL_PREP Sunday level 290, ten paid campaign attempts (5 hard and 3 expert), " +
                "ten skill purchases, five active island wins, ten real training losses, one paid enchantment star, " +
                "five paid iron workshop chests. No quest rewards accepted.");
        }

        internal 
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
            CampaignPlayerCheck.Require(fight.Status == BattleStatus.Victory, "Prepared party failed its real battle " + stage.Id + ": " + fight.Status);
            return fight.Heroes.Count(h => h.IsAlive && !h.IsSummon);
        }

        internal IEnumerator ClaimRoyalDaily(int id)
        {
            var row = GameObject.Find("Quest" + id);
            CampaignPlayerCheck.Require(row && CampaignPlayerCheck.ButtonNamed("ClaimQuest" + id), "Daily objective was not claimable: " + id);
            CampaignDailyChestPlayerCheck.ScrollToDailyChestRow(row);
            CampaignPlayerCheck.Click("ClaimQuest" + id); yield return null;
            while (CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
        }

        internal IEnumerator CollectRoyalMilestone(CampaignProgress service,int slot,int threshold,int chestId)
        {
            var board = service.DailyChestProgress.GetDailyChestBoard();
            CampaignPlayerCheck.Require(board.Points == threshold && GameObject.Find("DailyChestProgress").GetComponent<Text>().text
                .EndsWith(threshold + "/14"), "Incorrect progress at threshold " + threshold);
            CampaignDailyChestPlayerCheck.CheckDailyChestSlot(slot,"Открыть",true);
            yield return new WaitForEndOfFrame(); core.Capture("daily-royal-ready-" + threshold + ".png");
            var before = core.Saved();
            CampaignPlayerCheck.Click("DailyChestSlot" + slot); yield return CampaignPlayerCheck.AwaitButton("DailyChestDone");
            var receipt = service.DailyChestProgress.GetDailyChestBoard().Receipts.Single(r => r.slot == slot);
            CampaignPlayerCheck.Require(receipt.chestId == chestId, "Incorrect chest at threshold " + threshold);
            DailyChestWalletCheck.Paid(before,core.Saved(),receipt);
            CampaignDailyChestPlayerCheck.CheckRenderedDailyChest(receipt);
            yield return new WaitForEndOfFrame(); core.Capture("daily-royal-loot-" + threshold + ".png");
            CampaignPlayerCheck.Click("DailyChestDone"); yield return null;
        }

        internal IEnumerator SyncSundayLeagueChests(CampaignProgress service)
        {
            var args = Environment.GetCommandLineArgs();
            int arg = Array.IndexOf(args,"-royal-service-port");
            int port = 5184;
            if (arg >= 0 && (arg + 1 >= args.Length || !int.TryParse(args[arg + 1],out port)))
                throw new ArgumentException("Expected a loopback port after -royal-service-port.");
            using (var client = new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local(port)))
            {
                CampaignPlayerCheck.Require(client.HasIdentity,"Expected a bound guest with two earned and opened silver league chests.");
                var me = client.Me();
                var chests = client.ArenaServiceClient.ArenaChests();
                yield return CampaignArenaCheck.ArenaWait(() => me.IsCompleted && chests.IsCompleted,15);
                string guest = me.GetAwaiter().GetResult().id;
                var receipts = chests.GetAwaiter().GetResult().claims;
                CampaignPlayerCheck.Require(receipts?.Length == 2 && receipts.Select(r => r.chestId).Distinct().Count() == 2 &&
                    receipts.All(r => r.guestId == guest && r.claimedAtUnixSeconds / 86400 == 20786),
                    "Expected two separate authenticated league chest claims from this Sunday.");
                service.ArenaChestProgress.ApplyArenaChestClaims(receipts,guest);
                var proof = DailyChestWalletCheck.Proof(core.Saved(),service.DailyChestProgress.GetDailyChestBoard());
                service.ArenaChestProgress.ApplyArenaChestClaims(receipts.Reverse().ToArray(),guest);
                CampaignPlayerCheck.Require(core.Saved().dailyQuests.Progress(18) == 2 &&
                    DailyChestWalletCheck.Proof(core.Saved(),service.DailyChestProgress.GetDailyChestBoard()) == proof,
                    "Re-reading the league chests paid or advanced the objective twice.");
                Debug.Log("DAILY_ROYAL_LEAGUE guest " + guest + ", chest ids " + string.Join(",", receipts.Select(r => r.chestId)));
            }
        }

        internal IEnumerator DailyChestRoyalScenario(string mode)
        {
            var service = ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            string proofFile = Path.Combine(core.folder,"daily-royal-proof.txt");
            yield return CampaignPlayerCheck.AwaitButton("Quests"); CampaignPlayerCheck.Click("Quests"); yield return CampaignPlayerCheck.AwaitButton("DailyQuestTab");
            CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
            if (mode == "daily-chest-royal")
            {
                foreach (int id in CampaignPlayerCheck.SundayPreparedQuests) yield return ClaimRoyalDaily(id);
                yield return CollectRoyalMilestone(service,3,10,4);
                yield return ClaimRoyalDaily(15); yield return ClaimRoyalDaily(17);

                CampaignDailyChestPlayerCheck.ScrollToDailyChestRow(GameObject.Find("Quest31")); CampaignPlayerCheck.Click("GoToDailyQuest31");
                yield return CampaignPlayerCheck.AwaitButton("GuardianSquad20008"); CampaignPlayerCheck.Click("GuardianSquad20008");
                yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
                yield return CampaignArenaCheck.ArenaWait(() => GameObject.Find("Enemy0"),15);
                CampaignPlayerCheck.Require(core.Saved().attempt?.stageId == 20008 && core.Saved().attempt.Kind == StageAttemptKind.GuardianIsland,
                    "Wrong active guardian.");
                yield return new WaitForEndOfFrame(); core.Capture("daily-royal-sunday-guardian.png");
                float limit = Time.realtimeSinceStartup + 120;
                Time.timeScale = 5;
                try
                {
                    while (!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup < limit)
                    {
                        foreach (var hero in new[] { 1, 2, 45, 4, 593 })
                            if (CampaignPlayerCheck.ButtonNamed("Ultimate" + hero)) CampaignPlayerCheck.Click("Ultimate" + hero);
                        yield return null;
                    }
                }
                finally { Time.timeScale = 1; }
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && core.Saved().GuardianIslandProgressComponent.GuardianWinCount(20008) == 1 && !CampaignProgress.Pending(core.Saved()),
                    "Sunday guardian battle was not won and settled.");
                CampaignPlayerCheck.Click("Campaign"); yield return null;
                if (!CampaignPlayerCheck.ButtonNamed("DailyQuestTab") && CampaignPlayerCheck.ButtonNamed("Back")) { CampaignPlayerCheck.Click("Back"); yield return null; }
                yield return CampaignPlayerCheck.AwaitButton("DailyQuestTab");
                yield return ClaimRoyalDaily(31);
                yield return CollectRoyalMilestone(service,4,13,47);
                yield return SyncSundayLeagueChests(service);
                CampaignPlayerCheck.Click("DailyQuestTab"); yield return null;
                yield return ClaimRoyalDaily(18);
                yield return CollectRoyalMilestone(service,5,14,5);
                File.WriteAllText(proofFile,DailyChestWalletCheck.Proof(core.Saved(),service.DailyChestProgress.GetDailyChestBoard()));
            }
            else yield return SyncSundayLeagueChests(service);

            var final = service.DailyChestProgress.GetDailyChestBoard();
            var actual = core.Saved();
            var signReceipt = final.Receipts.Single(r => r.chestId == 47);
            var signs = signReceipt.rewards.Where(r => r.type == 29).ToArray();
            var royal = final.Receipts.Single(r => r.chestId == 5);
            CampaignPlayerCheck.Require(final.Day == 20786 && final.SetId == 5 && final.Points == 14 && final.Receipts.Length == 3 &&
                actual.dailyQuests.claimed.Distinct().Count() == 14 && actual.dailyQuests.Progress(18) == 2 &&
                actual.dailyQuests.Progress(17) == 5 && actual.dailyQuests.Progress(15) == 1 &&
                signs.Length == 3 && signs.Select(r => r.itemId).Distinct().Count() == 3 &&
                signs.All(r => r.amount == 80 && r.itemId >= 22 && r.itemId <= 26) &&
                royal.rewards.Single(r => r.type == 10).amount == 8, "Upper Sunday rewards or original actions differ.");
            foreach (int slot in new[] { 4,5 })
            {
                CampaignDailyChestPlayerCheck.CheckDailyChestSlot(slot,"Получено",true);
                CampaignPlayerCheck.Click("DailyChestSlot" + slot); yield return CampaignPlayerCheck.AwaitButton("DailyChestDone");
                CampaignDailyChestPlayerCheck.CheckRenderedDailyChest(final.Receipts.Single(r => r.slot == slot));
                CampaignPlayerCheck.Click("DailyChestDone"); yield return null;
            }
            CampaignPlayerCheck.Require(DailyChestWalletCheck.Proof(core.Saved(),service.DailyChestProgress.GetDailyChestBoard()) == File.ReadAllText(proofFile),
                "Viewing a paid reward changed the journal, backpack or wallets.");
            yield return new WaitForEndOfFrame(); core.Capture(mode + "-journal.png");
            Debug.Log("DAILY_ROYAL_FULL live journal 14/14, two authenticated receipts, signs " +
                string.Join(",",signs.Select(s => s.itemId + "=" + s.amount)) + ", royal gems 8.");
        }
    }
}
#endif
