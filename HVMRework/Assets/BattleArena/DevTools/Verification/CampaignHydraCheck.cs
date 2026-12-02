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
    internal sealed class CampaignHydraCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHydraCheck(CampaignPlayerCheck core) => this.core = core;

        internal string HydraProofFile => Path.Combine(core.folder, "hydra-check.json");
        internal void WriteHydraProof(HydraCheckReceipt proof) => File.WriteAllText(HydraProofFile, JsonUtility.ToJson(proof));
        internal         static int HydraProcess => System.Diagnostics.Process.GetCurrentProcess().Id;
        internal         static string HydraLabel(string name) => GameObject.Find(name)?.GetComponent<Text>()?.text ?? "";

        internal IEnumerator RunHydraCheck()
        {
            Application.runInBackground = true;
            bool resume = core.checkMode == "hydra-finish";
            // All profiles are isolated verification fixtures already enrolled under two distinct guest identities.
            using var observer = new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
            CampaignPlayerCheck.Require(observer.HasIdentity && File.Exists(Path.Combine(core.folder, "campaign-v1.json")), "Missing prepared guild guest/profile.");
            var me = observer.Me();
            yield return CampaignArenaCheck.ArenaWait(() => me.IsCompleted, 15);
            string guest = me.GetAwaiter().GetResult().id;
            if (!resume)
            {
                yield return CampaignPlayerCheck.AwaitButton("Guilds"); CampaignPlayerCheck.Click("Guilds");
                yield return CampaignPlayerCheck.AwaitButton("GuildHydra"); CampaignPlayerCheck.Click("GuildHydra");
            }
            yield return CampaignPlayerCheck.AwaitButton(resume ? "HydraResume" : "HydraRefresh");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed(resume ? "HydraResume" : "HydraRefresh") && GameObject.Find("ChestInventory"), "Hydra hub not ready.");
            var lookup = observer.HydraClient.Hydra();
            yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15);
            var state = lookup.GetAwaiter().GetResult();
            HydraCheckReceipt proof = File.Exists(HydraProofFile)
                ? JsonUtility.FromJson<HydraCheckReceipt>(File.ReadAllText(HydraProofFile))
                : new HydraCheckReceipt { guestId = guest, coins = core.Saved().coins };
            CampaignPlayerCheck.Require(proof.guestId == guest, "QA guest changed between processes.");

            if (core.checkMode == "hydra-start")
            {
                if (state.status == "idle")
                {
                    CampaignPlayerCheck.Require(state.leader && CampaignPlayerCheck.ButtonNamed("HydraStartEvent"), "Only the leader opens the test event.");
                    CampaignPlayerCheck.Click("HydraStartEvent");
                    yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("HydraVisitArena") || CampaignPlayerCheck.ButtonNamed("HydraOpenArenaChest"), 15);
                    lookup = observer.HydraClient.Hydra(); yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15);
                    state = lookup.GetAwaiter().GetResult();
                }
                CampaignPlayerCheck.Require(state.status == "active" && state.eligible && state.members.Length >= 2 &&
                    state.members.Any(m => m.guestId == guest) && state.bossId == 15001 && state.maxHealth == 60000 &&
                    state.attemptsLeft == 0 && !CampaignPlayerCheck.ButtonNamed("HydraPickSquad"), "Initial event, roster or attack balance.");
                proof.eventId = state.eventId;
                WriteHydraProof(proof);
                yield return new WaitForEndOfFrame(); core.Capture("hydra-01-open.png");
                Debug.Log($"HYDRA_OPEN event={state.eventId} guest={guest} members={state.members.Length} chest={state.chestLevel}");
                yield break;
            }
            if (string.IsNullOrEmpty(proof.eventId) && (core.checkMode == "hydra-enter" || core.checkMode == "hydra-claim"))
                proof.eventId = state.eventId;
            CampaignPlayerCheck.Require(!string.IsNullOrEmpty(proof.eventId) && proof.eventId == state.eventId, "Wrong or missing event.");
            var member = state.members.Single(m => m.guestId == guest);

            if (core.checkMode == "hydra-enter")
            {
                CampaignPlayerCheck.Require(state.status == "active" && state.eligible && state.attemptsLeft == 0 && state.arenaChestMatchIds.Length > 0 &&
                    state.active?.status != "active", "Expected an unspent arena chest and no initial Hydra attempts.");
                yield return CampaignPlayerCheck.AwaitButton("HydraOpenArenaChest"); CampaignPlayerCheck.Click("HydraOpenArenaChest");
                yield return CampaignPlayerCheck.AwaitButton("HydraPickSquad");
                lookup = observer.HydraClient.Hydra(); yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15);
                var wallet = lookup.GetAwaiter().GetResult();
                CampaignPlayerCheck.Require(wallet.attemptsLeft == 1 && !wallet.arenaChestMatchIds.Contains(state.arenaChestMatchIds[0]), "Arena chest was not redeemed once.");
                CampaignPlayerCheck.Click("HydraPickSquad"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                if (wallet.leader && !core.Saved().hydraAutoUltimates) CampaignPlayerCheck.Click("HydraAutoUltimates");
                CampaignPlayerCheck.Require(core.Saved().hydraAutoUltimates == wallet.leader, "Personal auto mode did not persist.");
                CampaignPlayerCheck.Click("StartBattle");
                yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud, 15);
                var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
                var pending = core.Saved().HydraProgressComponent.PendingHydra;
                CampaignPlayerCheck.Require(battle != null && !battle.ArenaBattle.IsArena && pending?.eventId == proof.eventId && battle.WaveNumber == 1 &&
                    battle.Enemies.Count == 1 && battle.Enemies[0].UnitId == 15001 && battle.Enemies[0].MaxHealth == 60000,
                    "Initial encounter or local attempt identity.");
                lookup = observer.HydraClient.Hydra(); yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15);
                var reserved = lookup.GetAwaiter().GetResult();
                CampaignPlayerCheck.Require(reserved.active?.id == pending.attemptId && reserved.attemptsLeft == 0 &&
                    reserved.active.heroIds.SequenceEqual(battle.Heroes.Select(h => h.UnitId)) &&
                    reserved.active.heroIds.All(id => reserved.usedHeroIds.Contains(id)), "Snapshot, used heroes or attempt debit.");
                proof.attemptId = pending.attemptId; proof.enterProcess = HydraProcess; proof.heroes = reserved.active.heroIds;
                proof.attemptsBefore = member.attempts; proof.damageBefore = member.damage; proof.soulsBefore = member.souls;
                WriteHydraProof(proof);
                yield return CampaignArenaCheck.ArenaWait(() => battle.WaveNumber > 1 || battle.Enemies[0].Health < 60000, 20);
                CampaignPlayerCheck.Require(battle.Status == BattleStatus.Running && (battle.WaveNumber > 1 || battle.Enemies[0].Health < 60000),
                    "Expected a partially played encounter before exiting.");
                yield return new WaitForEndOfFrame(); core.Capture("hydra-02-interrupt.png");
                Debug.Log($"HYDRA_INTERRUPTED event={proof.eventId} attempt={proof.attemptId} guest={guest} tick={battle.ArenaBattle.CurrentTick} heroes={string.Join(",", proof.heroes)}");
                yield break;
            }

            if (resume)
            {
                CampaignPlayerCheck.Require(proof.enterProcess != HydraProcess && core.Saved().HydraProgressComponent.PendingHydra?.attemptId == proof.attemptId &&
                    state.active?.id == proof.attemptId && state.attemptsLeft == 0 && state.active.heroIds.SequenceEqual(proof.heroes) &&
                    member.attempts == proof.attemptsBefore + 1, "Restart changed the pending attempt or charged again.");
                int cap = state.active.damageCap;
                CampaignPlayerCheck.Click("HydraResume"); yield return CampaignArenaCheck.ArenaWait(CampaignArenaCheck.HasArenaHud, 15);
                var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
                CampaignPlayerCheck.Require(battle != null && battle.Enemies[0].UnitId == 15001 && battle.WaveNumber == 1 &&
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
                    while (!CampaignPlayerCheck.ButtonNamed("HydraReturn") && Time.realtimeSinceStartup < deadline)
                    {
                        if (battle.Status == BattleStatus.Running && !battle.AutoPartyUltimates) core.CampaignArenaCheck.TryArenaUltimate(proof.heroes);
                        yield return null;
                    }
                }
                finally { Time.timeScale = previous; battle.EventRaised -= Trace; }
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HydraReturn") && hit && battle.Status != BattleStatus.Running && core.Saved().HydraProgressComponent.PendingHydra == null, "Missing finished attack.");
                lookup = observer.HydraClient.Hydra(); yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15); state = lookup.GetAwaiter().GetResult();
                var last = state.last;
                var levels = GuildBossCatalog.Load().Levels;
                int wave = battle.WaveNumber - 1;
                int observed = (int)Math.Min(cap, levels.Take(wave).Sum(l => (long)l.Health) +
                    (long)Math.Floor(Math.Max(0, levels[wave].Health - battle.Enemies[0].Health)));
                int souls = 0;
                long accumulated = 0;
                foreach (var level in levels) { accumulated += level.Health; if (observed < accumulated) break; souls++; }
                member = state.members.Single(m => m.guestId == guest);
                CampaignPlayerCheck.Require(last?.id == proof.attemptId && last.status == "finished" && last.creditedDamage == observed && observed > 0 &&
                    last.souls == souls && last.reachedLevel == Math.Min(39, souls + 1) && (souls == 0 || nextLevel) &&
                    member.attempts == proof.attemptsBefore + 1 && member.damage == proof.damageBefore + observed &&
                    member.souls == proof.soulsBefore + souls && state.members.Sum(m => m.damage) == state.totalDamage &&
                    state.members.Sum(m => m.souls) == state.souls && state.attemptsLeft == 0, "Server receipt differs from native encounter.");
                proof.damage = observed; proof.souls = souls; proof.level = last.reachedLevel;
                WriteHydraProof(proof);
                CampaignPlayerCheck.Require(HydraLabel("CreditedDamage").Contains(observed.ToString("N0")) && HydraLabel("ReachedLevel").EndsWith(proof.level.ToString()) &&
                    HydraLabel("EarnedSouls").Contains(souls.ToString()), "Incorrect displayed Hydra result.");
                yield return new WaitForEndOfFrame(); core.Capture("hydra-03-result.png");
                Debug.Log($"HYDRA_FINISHED event={proof.eventId} attempt={proof.attemptId} guest={guest} damage={observed} level={proof.level} souls={souls} guildDamage={state.totalDamage} guildSouls={state.souls}");
                yield break;
            }

            CampaignPlayerCheck.Require(state.status == "finished" && state.souls >= 1 && state.chestLevel == (state.souls >= 6 ? 3 : state.souls >= 3 ? 2 : 1),
                "Expected a closed guild event with a tiered chest.");
            if (core.checkMode == "hydra-claim")
            {
                CampaignPlayerCheck.Require(state.canClaim && state.unclaimedEventIds.Contains(proof.eventId) &&
                    !(core.Saved().hydraChests?.Any(c => c.eventId == proof.eventId) ?? false), "Prize already claimed or not earned.");
                long before = core.Saved().coins;
                CampaignPlayerCheck.Click("HydraClaimChest");
                yield return CampaignArenaCheck.ArenaWait(() => CampaignPlayerCheck.ButtonNamed("HydraRefresh") && HydraLabel("ChestInventory").Length > 0 &&
                    core.Saved().hydraChests?.Any(c => c.eventId == proof.eventId) == true, 15);
                proof.chest = state.chestLevel; proof.coins = before;
                WriteHydraProof(proof);
            }
            lookup = observer.HydraClient.Hydra(); yield return CampaignArenaCheck.ArenaWait(() => lookup.IsCompleted, 15); state = lookup.GetAwaiter().GetResult();
            var prizes = core.Saved().hydraChests;
            CampaignPlayerCheck.Require(proof.chest > 0 && state.chestClaimed && !state.canClaim && !CampaignPlayerCheck.ButtonNamed("HydraClaimChest") &&
                state.prizes.Count(c => c.eventId == proof.eventId && c.chestLevel == proof.chest && c.coins == 0) == 1 &&
                prizes.Count(c => c.eventId == proof.eventId && c.chestLevel == proof.chest && c.coins == 0) == 1 &&
                core.Saved().coins == proof.coins && HydraLabel("ChestInventory").EndsWith(prizes.Count.ToString()),
                "Server/local chest count, type, displayed count or coins.");
            if (core.checkMode == "hydra-restore" && !string.IsNullOrEmpty(proof.attemptId))
            {
                CampaignPlayerCheck.Click("HydraRanking"); yield return CampaignPlayerCheck.AwaitButton("Back");
                var own = state.rankings.Single(r => r.guildId == state.guildId);
                int position = Array.FindIndex(state.rankings, r => r.guildId == state.guildId);
                var rankRow = GameObject.Find("GuildRank"+position);
                CampaignPlayerCheck.Require(rankRow && rankRow.transform.Find("OwnGuild") &&
                    rankRow.transform.Find("RankSouls").GetComponent<Text>().text == own.souls.ToString() &&
                    rankRow.transform.Find("GuildName").GetComponent<Text>().text == own.guildName, "Incorrect guild on the scoreboard.");
                yield return new WaitForEndOfFrame(); core.Capture("hydra-05-ranking.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("HydraLastAttack");
                CampaignPlayerCheck.Click("HydraLastAttack"); yield return CampaignPlayerCheck.AwaitButton("HydraReturn");
                CampaignPlayerCheck.Require(state.last?.id == proof.attemptId && state.last.creditedDamage == proof.damage && state.last.souls == proof.souls &&
                    HydraLabel("CreditedDamage").Contains(proof.damage.ToString("N0")), "Archived result changed.");
                CampaignPlayerCheck.Click("HydraReturn"); yield return CampaignPlayerCheck.AwaitButton("HydraRefresh");
                CampaignPlayerCheck.Require(core.Saved().hydraChests.Count(x => x.eventId == proof.eventId) == 1 && !CampaignPlayerCheck.ButtonNamed("HydraClaimChest"), "Archive duplicated the prize.");
            }
            yield return new WaitForEndOfFrame(); core.Capture("hydra-04-" + core.checkMode + ".png");
            Debug.Log($"HYDRA_PRIZE mode={core.checkMode} event={proof.eventId} guest={guest} tier={proof.chest} count={prizes.Count} guildSouls={state.souls} damage={proof.damage} level={proof.level}");
        }
    }

    [Serializable] internal sealed class HydraCheckReceipt
        {
            public string eventId, attemptId, guestId;
            public int enterProcess, attemptsBefore, soulsBefore, damage, souls, level, chest;
            public long damageBefore, coins;
            public int[] heroes;
        }
}
#endif
