#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.GuildBosses;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        [Serializable] sealed class HydraCheckReceipt
        {
            public string eventId, attemptId, guestId;
            public int enterProcess, attemptsBefore, soulsBefore, damage, souls, level, chest;
            public long damageBefore, coins;
            public int[] heroes;
        }

        string HydraProofFile => Path.Combine(folder, "hydra-check.json");
        void WriteHydraProof(HydraCheckReceipt proof) => File.WriteAllText(HydraProofFile, JsonUtility.ToJson(proof));
        static int HydraProcess => System.Diagnostics.Process.GetCurrentProcess().Id;
        static string HydraLabel(string name) => GameObject.Find(name)?.GetComponent<Text>()?.text ?? "";

        IEnumerator RunHydraCheck()
        {
            Application.runInBackground = true;
            bool resume = checkMode == "hydra-finish";
            // All profiles are isolated verification fixtures already enrolled under two distinct guest identities.
            using var observer = new LocalGuildClient(folder);
            Require(observer.HasIdentity && File.Exists(Path.Combine(folder, "campaign-v1.json")), "Missing prepared guild guest/profile.");
            var me = observer.Me();
            yield return ArenaWait(() => me.IsCompleted, 15);
            string guest = me.GetAwaiter().GetResult().id;
            if (!resume)
            {
                yield return AwaitButton("Guilds"); Click("Guilds");
                yield return AwaitButton("GuildHydra"); Click("GuildHydra");
            }
            yield return AwaitButton(resume ? "HydraResume" : "HydraRefresh");
            Require(ButtonNamed(resume ? "HydraResume" : "HydraRefresh") && GameObject.Find("ChestInventory"), "Hydra hub not ready.");
            var lookup = observer.Hydra();
            yield return ArenaWait(() => lookup.IsCompleted, 15);
            var state = lookup.GetAwaiter().GetResult();
            HydraCheckReceipt proof = File.Exists(HydraProofFile)
                ? JsonUtility.FromJson<HydraCheckReceipt>(File.ReadAllText(HydraProofFile))
                : new HydraCheckReceipt { guestId = guest, coins = Saved().coins };
            Require(proof.guestId == guest, "QA guest changed between processes.");

            if (checkMode == "hydra-start")
            {
                if (state.status == "idle")
                {
                    Require(state.leader && ButtonNamed("HydraStartEvent"), "Only the leader opens the test event.");
                    Click("HydraStartEvent");
                    yield return ArenaWait(() => ButtonNamed("HydraVisitArena") || ButtonNamed("HydraOpenArenaChest"), 15);
                    lookup = observer.Hydra(); yield return ArenaWait(() => lookup.IsCompleted, 15);
                    state = lookup.GetAwaiter().GetResult();
                }
                Require(state.status == "active" && state.eligible && state.members.Length >= 2 &&
                    state.members.Any(m => m.guestId == guest) && state.bossId == 15001 && state.maxHealth == 60000 &&
                    state.attemptsLeft == 0 && !ButtonNamed("HydraPickSquad"), "Initial event, roster or attack balance.");
                proof.eventId = state.eventId;
                WriteHydraProof(proof);
                yield return new WaitForEndOfFrame(); Capture("hydra-01-open.png");
                Debug.Log($"HYDRA_OPEN event={state.eventId} guest={guest} members={state.members.Length} chest={state.chestLevel}");
                yield break;
            }
            if (string.IsNullOrEmpty(proof.eventId) && (checkMode == "hydra-enter" || checkMode == "hydra-claim"))
                proof.eventId = state.eventId;
            Require(!string.IsNullOrEmpty(proof.eventId) && proof.eventId == state.eventId, "Wrong or missing event.");
            var member = state.members.Single(m => m.guestId == guest);

            if (checkMode == "hydra-enter")
            {
                Require(state.status == "active" && state.eligible && state.attemptsLeft == 0 && state.arenaChestMatchIds.Length > 0 &&
                    state.active?.status != "active", "Expected an unspent arena chest and no initial Hydra attempts.");
                yield return AwaitButton("HydraOpenArenaChest"); Click("HydraOpenArenaChest");
                yield return AwaitButton("HydraPickSquad");
                lookup = observer.Hydra(); yield return ArenaWait(() => lookup.IsCompleted, 15);
                var wallet = lookup.GetAwaiter().GetResult();
                Require(wallet.attemptsLeft == 1 && !wallet.arenaChestMatchIds.Contains(state.arenaChestMatchIds[0]), "Arena chest was not redeemed once.");
                Click("HydraPickSquad"); yield return AwaitButton("StartBattle");
                if (wallet.leader && !Saved().hydraAutoUltimates) Click("HydraAutoUltimates");
                Require(Saved().hydraAutoUltimates == wallet.leader, "Personal auto mode did not persist.");
                Click("StartBattle");
                yield return ArenaWait(HasArenaHud, 15);
                var battle = FindFirstObjectByType<CampaignGame>()?.CampaignCombatEnergyCheck.CombatCheckBattle;
                var pending = Saved().PendingHydra;
                Require(battle != null && !battle.IsArena && pending?.eventId == proof.eventId && battle.WaveNumber == 1 &&
                    battle.Enemies.Count == 1 && battle.Enemies[0].UnitId == 15001 && battle.Enemies[0].MaxHealth == 60000,
                    "Initial encounter or local attempt identity.");
                lookup = observer.Hydra(); yield return ArenaWait(() => lookup.IsCompleted, 15);
                var reserved = lookup.GetAwaiter().GetResult();
                Require(reserved.active?.id == pending.attemptId && reserved.attemptsLeft == 0 &&
                    reserved.active.heroIds.SequenceEqual(battle.Heroes.Select(h => h.UnitId)) &&
                    reserved.active.heroIds.All(id => reserved.usedHeroIds.Contains(id)), "Snapshot, used heroes or attempt debit.");
                proof.attemptId = pending.attemptId; proof.enterProcess = HydraProcess; proof.heroes = reserved.active.heroIds;
                proof.attemptsBefore = member.attempts; proof.damageBefore = member.damage; proof.soulsBefore = member.souls;
                WriteHydraProof(proof);
                yield return ArenaWait(() => battle.WaveNumber > 1 || battle.Enemies[0].Health < 60000, 20);
                Require(battle.Status == BattleStatus.Running && (battle.WaveNumber > 1 || battle.Enemies[0].Health < 60000),
                    "Expected a partially played encounter before exiting.");
                yield return new WaitForEndOfFrame(); Capture("hydra-02-interrupt.png");
                Debug.Log($"HYDRA_INTERRUPTED event={proof.eventId} attempt={proof.attemptId} guest={guest} tick={battle.CurrentTick} heroes={string.Join(",", proof.heroes)}");
                yield break;
            }

            if (resume)
            {
                Require(proof.enterProcess != HydraProcess && Saved().PendingHydra?.attemptId == proof.attemptId &&
                    state.active?.id == proof.attemptId && state.attemptsLeft == 0 && state.active.heroIds.SequenceEqual(proof.heroes) &&
                    member.attempts == proof.attemptsBefore + 1, "Restart changed the pending attempt or charged again.");
                int cap = state.active.damageCap;
                Click("HydraResume"); yield return ArenaWait(HasArenaHud, 15);
                var battle = FindFirstObjectByType<CampaignGame>()?.CampaignCombatEnergyCheck.CombatCheckBattle;
                Require(battle != null && battle.Enemies[0].UnitId == 15001 && battle.WaveNumber == 1 &&
                    battle.Heroes.Select(h => h.UnitId).SequenceEqual(proof.heroes) &&
                    battle.AutoPartyUltimates == state.leader, "Wrong resumed battle or auto mode.");
                bool hit = false, nextLevel = false;
                void Trace(BattleEvent e)
                {
                    if (e.Kind == BattleEventKind.Damage && e.Target.UnitId == 15001 && e.Amount > 0) hit = true;
                    if (e.Kind == BattleEventKind.WaveStarted && battle.WaveNumber == 2)
                        nextLevel = battle.Enemies[0].UnitId == 15001 && battle.Enemies[0].MaxHealth == 110000;
                }
                battle.EventRaised += Trace;
                float previous = Time.timeScale;
                try
                {
                    Time.timeScale = 5;
                    float deadline = Time.realtimeSinceStartup + 120;
                    while (!ButtonNamed("HydraReturn") && Time.realtimeSinceStartup < deadline)
                    {
                        if (battle.Status == BattleStatus.Running && !battle.AutoPartyUltimates) TryArenaUltimate(proof.heroes);
                        yield return null;
                    }
                }
                finally { Time.timeScale = previous; battle.EventRaised -= Trace; }
                Require(ButtonNamed("HydraReturn") && hit && battle.Status != BattleStatus.Running && Saved().PendingHydra == null, "Missing finished attack.");
                lookup = observer.Hydra(); yield return ArenaWait(() => lookup.IsCompleted, 15); state = lookup.GetAwaiter().GetResult();
                var last = state.last;
                var levels = GuildBossCatalog.Load().Levels;
                int wave = battle.WaveNumber - 1;
                int observed = (int)Math.Min(cap, levels.Take(wave).Sum(l => (long)l.Health) +
                    (long)Math.Floor(Math.Max(0, levels[wave].Health - battle.Enemies[0].Health)));
                int souls = 0;
                long accumulated = 0;
                foreach (var level in levels) { accumulated += level.Health; if (observed < accumulated) break; souls++; }
                member = state.members.Single(m => m.guestId == guest);
                Require(last?.id == proof.attemptId && last.status == "finished" && last.creditedDamage == observed && observed > 0 &&
                    last.souls == souls && last.reachedLevel == Math.Min(39, souls + 1) && (souls == 0 || nextLevel) &&
                    member.attempts == proof.attemptsBefore + 1 && member.damage == proof.damageBefore + observed &&
                    member.souls == proof.soulsBefore + souls && state.members.Sum(m => m.damage) == state.totalDamage &&
                    state.members.Sum(m => m.souls) == state.souls && state.attemptsLeft == 0, "Server receipt differs from native encounter.");
                proof.damage = observed; proof.souls = souls; proof.level = last.reachedLevel;
                WriteHydraProof(proof);
                Require(HydraLabel("CreditedDamage").Contains(observed.ToString("N0")) && HydraLabel("ReachedLevel").EndsWith(proof.level.ToString()) &&
                    HydraLabel("EarnedSouls").Contains(souls.ToString()), "Incorrect displayed Hydra result.");
                yield return new WaitForEndOfFrame(); Capture("hydra-03-result.png");
                Debug.Log($"HYDRA_FINISHED event={proof.eventId} attempt={proof.attemptId} guest={guest} damage={observed} level={proof.level} souls={souls} guildDamage={state.totalDamage} guildSouls={state.souls}");
                yield break;
            }

            Require(state.status == "finished" && state.souls >= 1 && state.chestLevel == (state.souls >= 6 ? 3 : state.souls >= 3 ? 2 : 1),
                "Expected a closed guild event with a tiered chest.");
            if (checkMode == "hydra-claim")
            {
                Require(state.canClaim && state.unclaimedEventIds.Contains(proof.eventId) &&
                    !(Saved().hydraChests?.Any(c => c.eventId == proof.eventId) ?? false), "Prize already claimed or not earned.");
                long before = Saved().coins;
                Click("HydraClaimChest");
                yield return ArenaWait(() => ButtonNamed("HydraRefresh") && HydraLabel("ChestInventory").Length > 0 &&
                    Saved().hydraChests?.Any(c => c.eventId == proof.eventId) == true, 15);
                proof.chest = state.chestLevel; proof.coins = before;
                WriteHydraProof(proof);
            }
            lookup = observer.Hydra(); yield return ArenaWait(() => lookup.IsCompleted, 15); state = lookup.GetAwaiter().GetResult();
            var prizes = Saved().hydraChests;
            Require(proof.chest > 0 && state.chestClaimed && !state.canClaim && !ButtonNamed("HydraClaimChest") &&
                state.prizes.Count(c => c.eventId == proof.eventId && c.chestLevel == proof.chest && c.coins == 0) == 1 &&
                prizes.Count(c => c.eventId == proof.eventId && c.chestLevel == proof.chest && c.coins == 0) == 1 &&
                Saved().coins == proof.coins && HydraLabel("ChestInventory").EndsWith(prizes.Count.ToString()),
                "Server/local chest count, type, displayed count or coins.");
            if (checkMode == "hydra-restore" && !string.IsNullOrEmpty(proof.attemptId))
            {
                Click("HydraRanking"); yield return AwaitButton("Back");
                var own = state.rankings.Single(r => r.guildId == state.guildId);
                int position = Array.FindIndex(state.rankings, r => r.guildId == state.guildId);
                var rankRow = GameObject.Find("GuildRank"+position);
                Require(rankRow && rankRow.transform.Find("OwnGuild") &&
                    rankRow.transform.Find("RankSouls").GetComponent<Text>().text == own.souls.ToString() &&
                    rankRow.transform.Find("GuildName").GetComponent<Text>().text == own.guildName, "Incorrect guild on the scoreboard.");
                yield return new WaitForEndOfFrame(); Capture("hydra-05-ranking.png");
                Click("Back"); yield return AwaitButton("HydraLastAttack");
                Click("HydraLastAttack"); yield return AwaitButton("HydraReturn");
                Require(state.last?.id == proof.attemptId && state.last.creditedDamage == proof.damage && state.last.souls == proof.souls &&
                    HydraLabel("CreditedDamage").Contains(proof.damage.ToString("N0")), "Archived result changed.");
                Click("HydraReturn"); yield return AwaitButton("HydraRefresh");
                Require(Saved().hydraChests.Count(x => x.eventId == proof.eventId) == 1 && !ButtonNamed("HydraClaimChest"), "Archive duplicated the prize.");
            }
            yield return new WaitForEndOfFrame(); Capture("hydra-04-" + checkMode + ".png");
            Debug.Log($"HYDRA_PRIZE mode={checkMode} event={proof.eventId} guest={guest} tier={proof.chest} count={prizes.Count} guildSouls={state.souls} damage={proof.damage} level={proof.level}");
        }
    }
}
#endif
