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
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignUltimateInjuryCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignUltimateInjuryCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareUltimateInjury()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetStage(CampaignPlayerCheck.InjuryStage, out var stage), "Missing Napalm stage.");
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(campaign, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.introductoryBattleWon = true;
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 105;
                p.coins = CampaignPlayerCheck.InjuryStartingCoins;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = stage.ChapterId;
                p.mapDifficulty = 1;
                p.completedStages = Enumerable.Range(1, CampaignPlayerCheck.InjuryStage - 1).ToList();
                p.heroes = CampaignPlayerCheck.InjuryTeam.Select(id => new HeroProgress { unitId = id,
                    level = id == 9 ? 75 : 105, rank = id == 9 ? 12 : 14, stars = id == 9 ? 2 : 6 }).ToList();
                p.Hero(9).trainedSkills.Add(new LearnedSkill { skillId = 95, level = 61 });
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(CampaignPlayerCheck.InjuryTeam);
            });
        }

        internal 
        static bool InjuryValueOnScreen(InjuryContact hit)
        {
            if (hit == null) return false;
            string name = hit.Skill == 95 ? "PeriodicAmount" : hit.Critical ? "CriticalDamage" : "Amount";
            string digits = (hit.Critical ? "Крит! −" : "−") + Mathf.CeilToInt(hit.Loss);
            return global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t =>
                t.name == name && t.isActiveAndEnabled && t.color.a > .5f && t.text == digits);
        }

        internal 
        static void VerifyInjurySettlement(PlayerJourney saved, CampaignStage stage)
        {
            long gold = stage.Waves.Sum(w => w.Enemies.Sum(e => e.Money));
            CampaignPlayerCheck.Require(saved.completedStages.Contains(CampaignPlayerCheck.InjuryStage) && saved.CampaignStageStars.BestStageStars(CampaignPlayerCheck.InjuryStage) > 0 &&
                !CampaignProgress.Pending(saved) && saved.coins == CampaignPlayerCheck.InjuryStartingCoins + gold &&
                saved.teamExperience == stage.ExperienceReward && saved.Hero(9).SkillLevelOverride(95) == 61,
                "Campaign victory, training or ordinary reward changed after settlement.");
        }

        internal IEnumerator UltimateInjuryScenario()
        {
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetStage(CampaignPlayerCheck.InjuryStage, out var stage), "Missing Napalm stage.");
            var profile = core.Saved();
            CampaignPlayerCheck.Require(profile.team.SequenceEqual(CampaignPlayerCheck.InjuryTeam) && profile.coins == CampaignPlayerCheck.InjuryStartingCoins &&
                !profile.completedStages.Contains(CampaignPlayerCheck.InjuryStage), "Expected an unused Napalm fixture.");
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.InjuryStage); CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.InjuryStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(fight != null && core.Saved().attempt?.stageId == CampaignPlayerCheck.InjuryStage, "The ordinary campaign fight did not start.");
            var live = new InjuryObserver(fight);
            var control = new BattleSession(FighterCatalog.Load(), campaign, stage, profile.team, id => profile.Hero(id).level,
                id => profile.Hero(id).equipment, id => profile.Hero(id).rank,
                (id, sid) => id == 9 && sid == 95 ? 0 : profile.Hero(id).SkillLevelOverride(sid), id => profile.Hero(id).stars);
            var untrained = new InjuryObserver(control);
            fight.EventRaised += live.Observe;
            control.EventRaised += untrained.Observe;
            bool shotCaptured = false, burnCaptured = false;
            int presses = 0;
            float speed = Time.timeScale;
            try
            {
                Time.timeScale = 1.15f;
                float deadline = Time.realtimeSinceStartup + 180;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (CampaignPlayerCheck.ButtonNamed("Ultimate9")) { CampaignPlayerCheck.Click("Ultimate9"); presses++; }
                    if (!shotCaptured && live.Contacts.Any(h => h.Skill == 90 && h.After > 0 &&
                        fight.ArenaBattle.CurrentTick - h.Tick < 35 && InjuryValueOnScreen(h)))
                    { core.Capture("injury-120-rockets.png"); shotCaptured = true; }
                    if (!burnCaptured && live.Contacts.Any(h => h.Skill == 95 && h.Loss == 1700 && h.After > 0 &&
                        fight.ArenaBattle.CurrentTick - h.Tick < 23 && InjuryValueOnScreen(h)))
                    { core.Capture("injury-120-napalm.png"); burnCaptured = true; }
                    if (burnCaptured && shotCaptured) Time.timeScale = 2;
                }
                var ticks = live.Contacts.Where(h => h.Skill == 95).ToList();
                CampaignPlayerCheck.Require(shotCaptured && burnCaptured && presses > 0 && live.Casts.Count >= 2 && fight.Status == BattleStatus.Victory &&
                    ticks.Select(h => h.Target).Distinct().Count() >= 2 && ticks.Count(h => h.Loss == 1700) >= 2 &&
                    ticks.All(h => h.PeriodicEventReceived),
                    $"Napalm campaign: {fight.Status}, button {presses}, casts {live.Casts.Count}, burns {ticks.Count}, captures {shotCaptured}/{burnCaptured}.");
                long firstCast = live.Casts[0], firstBurn = ticks[0].Tick;
                while (control.Status == BattleStatus.Running && control.ArenaBattle.CurrentTick < firstCast) control.Tick(1f / 30);
                CampaignPlayerCheck.Require(control.ArenaBattle.CurrentTick == firstCast && control.TryUseUltimate(9), "Control could not repeat the same launch.");
                while (control.Status == BattleStatus.Running && control.ArenaBattle.CurrentTick <= firstBurn + 30) control.Tick(1f / 30);
                var pairs = from hit in live.Contacts where hit.Skill == 90 && hit.Tick <= firstBurn
                            join off in untrained.Contacts on (hit.Tick, hit.Wave, hit.Target.Slot, hit.Target.UnitId)
                                equals (off.Tick, off.Wave, off.Target.Slot, off.Target.UnitId)
                            where hit.Critical == off.Critical && hit.Before == off.Before && hit.Loss == off.Loss && hit.After == off.After
                            select hit;
                int impacts = live.Contacts.Count(h => h.Skill == 90 && h.Tick <= firstBurn);
                CampaignPlayerCheck.Require(impacts >= 2 && pairs.Count() == impacts && untrained.Contacts.All(h => h.Skill == 90),
                    "Removing Napalm changed a pre-burn rocket impact or produced a periodic damage event.");
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                VerifyInjurySettlement(core.Saved(), stage);
                core.Capture("injury-120-victory.png");
                Debug.Log($"INJURY_CAMPAIGN button={presses} casts={live.Casts.Count} ticks={ticks.Count} targets={ticks.Select(h=>h.Target).Distinct().Count()} equalImpacts={impacts}");
            }
            finally
            {
                Time.timeScale = speed;
                fight.EventRaised -= live.Observe;
                control.EventRaised -= untrained.Observe;
                File.WriteAllLines(Path.Combine(core.folder, "injury-120.tsv"),
                    new[] { "mode\tcast\ttick\twave\tevent\tsource\tskill\ttarget\tslot\tcritical\thp_before\thp_lost\thp_after" }
                    .Concat(live.Contacts.Select(h => h.Row("campaign"))).Concat(untrained.Contacts.Select(h => h.Row("without95"))));
            }
        }

        internal IEnumerator UltimateInjuryRestoreScenario()
        {
            CampaignPlayerCheck.Require(CampaignCatalog.Load().TryGetStage(CampaignPlayerCheck.InjuryStage, out var stage), "Missing restored Napalm stage.");
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.InjuryStage);
            VerifyInjurySettlement(core.Saved(), stage);
            CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.InjuryStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Require(core.Saved().team.SequenceEqual(CampaignPlayerCheck.InjuryTeam) && !CampaignProgress.Pending(core.Saved()),
                "Reviewing the completed stage created a new paid attempt.");
            yield return new WaitForEndOfFrame(); core.Capture("injury-120-restored.png");
            VerifyInjurySettlement(core.Saved(), stage);
            Debug.Log("INJURY_RESTORE normal reward retained once, trained Napalm still level 61.");
        }
    }

    internal 
        sealed class InjuryContact
        {
            public long Tick;
            public int Wave, Cast, Skill;
            public BattleFighter Target;
            public bool Critical;
            public bool PeriodicEventReceived;
            public float Before, Loss, After;
            public string Row(string mode) => FormattableString.Invariant(
                $"{mode}\t{Cast}\t{Tick}\t{Wave}\t{(Skill == 90 ? "Impact" : "PeriodicDamage")}\t9\t{Skill}\t{Target.UnitId}\t{Target.Slot}\t{Critical}\t{Before:R}\t{Loss:R}\t{After:R}");
        }

    internal 
        sealed class InjuryObserver
        {
            readonly BattleSession fight;
            readonly BattleFighter marine;
            readonly Dictionary<BattleFighter, float> health = new Dictionary<BattleFighter, float>();
            readonly Dictionary<BattleFighter, long> expectedTick = new Dictionary<BattleFighter, long>();
            readonly Dictionary<BattleFighter, long> expiration = new Dictionary<BattleFighter, long>();
            public readonly List<long> Casts = new List<long>();
            public readonly List<InjuryContact> Contacts = new List<InjuryContact>();

            public InjuryObserver(BattleSession fight)
            {
                this.fight = fight;
                marine = fight.Heroes.Single(h => h.UnitId == 9);
            }

            public void Observe(BattleEvent e)
            {
                if (e.Actor == marine && e.Kind == BattleEventKind.Ultimate && e.SkillId == 90)
                    Casts.Add(fight.ArenaBattle.CurrentTick);
                var target = e.Target;
                if (target == null || !target.IsEnemy) return;
                if (e.Actor == marine && e.SkillId == 95 && e.Kind == BattleEventKind.PeriodicDamage)
                {
                    var tick = Contacts.LastOrDefault();
                    CampaignPlayerCheck.Require(e.IsPeriodic && tick != null && tick.Skill == 95 && tick.Target == target &&
                        tick.Tick == fight.ArenaBattle.CurrentTick && tick.Loss == e.Amount && tick.After == target.Health &&
                        !tick.PeriodicEventReceived, "Missing corresponding HUD Damage event for the diagnostic tick.");
                    tick.PeriodicEventReceived = true;
                    return;
                }
                float before = health.TryGetValue(target, out float prior) ? prior : target.MaxHealth;
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal) health[target] = target.Health;
                if (e.Actor != marine || e.Kind != BattleEventKind.Damage || (e.SkillId != 90 && e.SkillId != 95)) return;
                CampaignPlayerCheck.Require(Casts.Count > 0 && e.Amount > 0 && Math.Abs(before - target.Health - e.Amount) < .05f,
                    "Observed target HP disagrees with the damage event at tick " + fight.ArenaBattle.CurrentTick);
                Contacts.Add(new InjuryContact { Tick = fight.ArenaBattle.CurrentTick, Wave = fight.WaveNumber, Cast = Casts.Count,
                    Skill = e.SkillId, Target = target, Critical = e.IsCritical, Before = before, After = target.Health, Loss = e.Amount });
                if (e.SkillId == 90)
                {
                    CampaignPlayerCheck.Require(!e.IsPeriodic, "A rocket impact was marked as periodic.");
                    if (target.IsAlive)
                    {
                        if (!expiration.TryGetValue(target, out long end) || fight.ArenaBattle.CurrentTick > end)
                            expectedTick[target] = fight.ArenaBattle.CurrentTick + 30;
                        expiration[target] = fight.ArenaBattle.CurrentTick + 120;
                    }
                    return;
                }
                CampaignPlayerCheck.Require(e.IsPeriodic && !e.IsCritical && expectedTick.TryGetValue(target, out long due) && due == fight.ArenaBattle.CurrentTick &&
                    fight.ArenaBattle.CurrentTick <= expiration[target] && Math.Abs(Math.Min(before, 1700) - e.Amount) < .05f,
                    "Unexpected Napalm amount, target or tick at " + fight.ArenaBattle.CurrentTick);
                expectedTick[target] = fight.ArenaBattle.CurrentTick + 30;
            }
        }
}
#endif
