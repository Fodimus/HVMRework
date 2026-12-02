#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignCombatEnergyCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCombatEnergyCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareCombatEnergyCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(42, out var teamLevel), "Missing team level 42.");
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, teamLevel.MaxEnergy, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 42;
                p.introductoryBattleWon = true;
                p.completedStages.AddRange(Enumerable.Range(1, CampaignPlayerCheck.EnergyStage - 1));
                foreach (int id in CampaignPlayerCheck.EnergyTeam)
                {
                    var hero = new HeroProgress
                    {
                        unitId = id, level = id == 687 ? 42 : 32, stars = id == 687 ? 3 : 1,
                        rank = id == 687 ? 7 : id == 39 ? 2 : 4
                    };
                    if (id == 39) hero.trainedSkills.Add(new LearnedSkill { skillId = 392, level = 5 });
                    if (id == 16) hero.trainedSkills.Add(new LearnedSkill { skillId = 163, level = 23 });
                    p.heroes.Add(hero);
                }
                p.SetTeam(CampaignPlayerCheck.EnergyTeam);
            });
            // A post-stage-4 profile opens the tutorial journal and recruitment before the map.
            var progress = ProfileStores.OpenProgress(campaign, core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            progress.HeroRecruitment.PurchaseHero(4, 0);
        }

        internal 
        static bool CloseEnergy(float a, float b) => Mathf.Abs(a - b) < .002f;

        internal 
        static void CheckEnergyHud(BattleSession session)
        {
            for (int i = 0; i < session.Heroes.Count; i++)
            {
                var fighter = session.Heroes[i];
                CheckEnergyBar("AllyStatus" + i, fighter);
                CheckEnergyBar("Ultimate" + fighter.UnitId, fighter);
            }
            for (int i = 0; i < session.Enemies.Count; i++) CheckEnergyBar("EnemyStatus" + i, session.Enemies[i]);
        }

        internal 
        static void CheckEnergyBar(string owner, BattleFighter fighter)
        {
            var meter = GameObject.Find(owner)?.transform.Find("Energy") as RectTransform;
            var fill = meter?.Find("Fill") as RectTransform;
            CampaignPlayerCheck.Require(fill != null && meter.rect.width > 0, "Missing energy bar on " + owner);
            float shown = fill.rect.width / meter.rect.width;
            float expected = fighter.MaxEnergy > 0 ? fighter.Energy / fighter.MaxEnergy : 0;
            CampaignPlayerCheck.Require(CloseEnergy(shown, expected), $"Energy HUD {owner}: displayed {shown}, expected {expected}.");
        }

        internal IEnumerator CombatEnergyScenario()
        {
            Application.runInBackground = true;
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            var initial = core.Saved();
            CampaignPlayerCheck.Require(initial.team.SequenceEqual(CampaignPlayerCheck.EnergyTeam) && !initial.completedStages.Contains(CampaignPlayerCheck.EnergyStage) &&
                !CampaignProgress.Pending(initial), "combat-energy requires its fresh isolated profile.");
            CampaignPlayerCheck.Click("NextChapter");
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.EnergyStage);
            CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.EnergyStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            yield return new WaitForEndOfFrame();
            core.Capture("energy-01-squad.png");
            CampaignPlayerCheck.Click("StartBattle");

            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && !battle.ArenaBattle.IsArena && battle.Heroes.Select(x => x.UnitId).SequenceEqual(CampaignPlayerCheck.EnergyTeam)
                && core.Saved().attempt?.stageId == CampaignPlayerCheck.EnergyStage, "The UI did not start ordinary stage 39 with the fixture team.");
            foreach (var ally in battle.Heroes)
                CampaignPlayerCheck.Require(CloseEnergy(ally.AuraMagicResistance, ally.UnitId == 687 ? 410 : 0),
                    "Unexpected faction aura on " + ally.Name);
            CheckEnergyHud(battle);
            var trace = new CombatEnergyTrace(battle);
            battle.EventRaised += trace.Observe;
            float oldTimeScale = Time.timeScale;
            try
            {
                Time.timeScale = 3;
                float deadline = Time.realtimeSinceStartup + 90;
                bool capturedSteal = false, capturedCharge = false;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    CampaignPlayerCheck.Require(trace.Failure == null, trace.Failure);
                    if ((!capturedSteal && trace.SawAreaSteal) || (!capturedCharge && trace.SawCharge))
                    {
                        // The HUD repaints on unscaled time. Freeze the simulation while it catches
                        // up so its actual rendered widths can be compared with the same live state.
                        Time.timeScale = 0;
                        yield return new WaitForSecondsRealtime(.2f);
                        yield return new WaitForEndOfFrame();
                        CheckEnergyHud(battle);
                        if (!capturedSteal && trace.SawAreaSteal) core.Capture("energy-02-wasp-steal.png");
                        if (!capturedCharge && trace.SawCharge) core.Capture("energy-03-alchemist-charge.png");
                        capturedSteal |= trace.SawAreaSteal;
                        capturedCharge |= trace.SawCharge;
                        Time.timeScale = 3;
                    }
                    yield return null;
                }
                CampaignPlayerCheck.Require(trace.Failure == null && trace.Complete && capturedSteal && capturedCharge,
                    trace.Failure ?? "Missing charge, paired area transfer, capacity-limited transfer, or HUD checkpoint.");
                CampaignPlayerCheck.Require(battle.Status == BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.EnergyStage) &&
                    !CampaignProgress.Pending(core.Saved()), "Stage 39 did not settle as a victory.");
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                yield return new WaitForEndOfFrame();
                core.Capture("energy-04-victory.png");
                CampaignPlayerCheck.Click("Campaign");
            }
            finally
            {
                Time.timeScale = oldTimeScale;
                battle.EventRaised -= trace.Observe;
                trace.Save(Path.Combine(core.folder, "combat-energy-events.tsv"));
            }
        }
    }

    internal 
        sealed class CombatEnergyTrace
        {
            readonly BattleSession session;
            readonly Dictionary<BattleFighter, float> previous = new Dictionary<BattleFighter, float>();
            readonly HashSet<BattleFighter> drainedThisTick = new HashSet<BattleFighter>();
            readonly List<string> rows = new List<string>
            {
                "tick\twave\tskill\tactor\ttargetSide\ttargetSlot\ttargetId\tbefore\teventDelta\tafter"
            };
            long stealTick = -1;
            float pendingDebit;
            bool pendingCapacityLimit;
            public bool SawAreaSteal { get; private set; }
            public bool SawCharge { get; private set; }
            public bool SawCapacityLimitedSteal { get; private set; }
            public string Failure { get; private set; }

            public CombatEnergyTrace(BattleSession battle)
            {
                session = battle;
                RememberWave();
            }

            void RememberWave()
            {
                previous.Clear();
                foreach (var fighter in session.Heroes) previous[fighter] = fighter.Energy;
                foreach (var fighter in session.Enemies) previous[fighter] = fighter.Energy;
            }

            public void Observe(BattleEvent e)
            {
                // Casts and damage update energy before their notification. Store these actual
                // readings to compare against the next skill impact on that same fighter.
                if (e.Kind == BattleEventKind.WaveStarted) { RememberWave(); return; }
                if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate)
                    previous[e.Actor] = e.Actor.Energy;
                if (e.Kind == BattleEventKind.Damage) previous[e.Target] = e.Target.Energy;
                if (e.Kind != BattleEventKind.Energy) return;

                var target = e.Target;
                if (!previous.TryGetValue(target, out float before))
                {
                    Failure ??= "Energy event for a fighter missing its previous reading.";
                    return;
                }
                float after = target.Energy;
                previous[target] = after;
                rows.Add(FormattableString.Invariant(
                    $"{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t{e.SkillId}\t{e.Actor.UnitId}\t{(target.IsEnemy ? "enemy" : "ally")}\t{target.Slot}\t{target.UnitId}\t{before:R}\t{e.Amount:R}\t{after:R}"));
                if (!CampaignCombatEnergyCheck.CloseEnergy(after - before, e.Amount) || after < 0 || after > target.MaxEnergy)
                    Failure ??= "Reported energy change differs from the observed fighter state.";
                if (e.Actor.IsEnemy) return;
                if (e.SkillId == 392 && e.Actor.UnitId == 39 && !target.IsEnemy && CampaignCombatEnergyCheck.CloseEnergy(after - before, 59))
                    SawCharge = true;
                if (e.SkillId != 163 || e.Actor.UnitId != 16) return;
                if (e.Amount < 0)
                {
                    float available = Mathf.Min(23, before);
                    float capacity = Mathf.Max(0, e.Actor.MaxEnergy - previous[e.Actor]);
                    float expected = Mathf.Min(available, capacity);
                    if (stealTick != session.ArenaBattle.CurrentTick)
                    {
                        stealTick = session.ArenaBattle.CurrentTick;
                        drainedThisTick.Clear();
                    }
                    if (!target.IsEnemy || pendingDebit != 0 || expected <= 0 ||
                        !CampaignCombatEnergyCheck.CloseEnergy(-e.Amount, expected) || !drainedThisTick.Add(target))
                        Failure ??= "Unexpected energy debit or duplicate victim in a single Wasp impact.";
                    pendingDebit = -e.Amount;
                    pendingCapacityLimit = capacity < available;
                }
                else
                {
                    if (target != e.Actor || session.ArenaBattle.CurrentTick != stealTick || pendingDebit <= 0 || e.Amount <= 0 ||
                        !CampaignCombatEnergyCheck.CloseEnergy(e.Amount, pendingDebit))
                        Failure ??= "The Wasp credit did not match the preceding victim debit.";
                    if (pendingCapacityLimit)
                    {
                        if (!CampaignCombatEnergyCheck.CloseEnergy(after, target.MaxEnergy)) Failure ??= "A capacity-limited transfer did not fill the Wasp.";
                        SawCapacityLimitedSteal = true;
                    }
                    pendingDebit = 0;
                    if (drainedThisTick.Count >= 2) SawAreaSteal = true;
                }
            }

            public void Save(string file) => File.WriteAllLines(file, rows);
            public bool Complete => SawAreaSteal && SawCapacityLimitedSteal && SawCharge && pendingDebit == 0;
        }
}
#endif
