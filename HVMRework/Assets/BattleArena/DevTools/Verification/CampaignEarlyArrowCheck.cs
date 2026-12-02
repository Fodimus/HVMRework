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
    internal sealed class CampaignEarlyArrowCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignEarlyArrowCheck(CampaignPlayerCheck core) => this.core = core;
        internal int EarlyArrowStage => core.checkMode == "campaign-cold-arrow" ? 9 : 1;

        internal void PrepareEarlyArrowCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            int stage = EarlyArrowStage;
            int level = stage == 1 ? 2 : 8;
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.introductoryBattleWon = true;
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = level;
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = p.mapDifficulty = 1;
                p.completedStages = Enumerable.Range(1, stage - 1).ToList();
                int[] party = stage == 1 ? new[] {1, 2, 45} : new[] {1, 2, 45, 4};
                foreach (int id in party)
                {
                    var hero = p.Hero(id);
                    if (hero == null) { hero = new HeroProgress { unitId = id, stars = 1 }; p.heroes.Add(hero); }
                    hero.level = level;
                    hero.rank = stage == 1 ? 1 : 2;
                }
                if (stage > 1) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(party);
            });
        }

        internal IEnumerator EarlyArrowScenario()
        {
            int stage = EarlyArrowStage;
            int[] wanted = stage == 1 ? new[] {21, 451} : new[] {22, 452};
            yield return CampaignPlayerCheck.AwaitButton("Stage" + stage);
            CampaignPlayerCheck.Click("Stage" + stage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(fight != null && core.Saved().attempt?.stageId == stage, "Early campaign battle did not open.");
            var health = new Dictionary<BattleFighter, float>();
            var released = new HashSet<BattleProjectile>();
            var positions = new Dictionary<BattleProjectile, Vector2>();
            var visible = new HashSet<int>();
            var contacts = new HashSet<int>();
            var rows = new List<string> {"wave\ttick\tskill\tactor\ttarget\tslot\tevent\tlaunch_tick\thp_before\thp_after\tamount"};
            bool slowed = false, contactCaptured = false;
            void Observe(BattleEvent e)
            {
                if (e.Target == null) return;
                var target = e.Target;
                float before = health.TryGetValue(target, out float last) ? last : target.MaxHealth;
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal) health[target] = target.Health;
                var shot = e.Projectile;
                if (shot == null || !shot.IsEarlyHoming || shot.Actor.IsEnemy || !wanted.Contains(shot.SkillId)) return;
                if (e.Kind == BattleEventKind.ProjectileLaunched)
                {
                    CampaignPlayerCheck.Require(shot.IsFlying && released.Add(shot) && fight.ArenaBattle.CurrentTick == shot.LaunchTick &&
                        before == target.Health, "Projectile launch changed HP or repeated.");
                }
                else
                {
                    CampaignPlayerCheck.Require(released.Contains(shot) && !shot.IsFlying && fight.ArenaBattle.CurrentTick > shot.LaunchTick,
                        "Contact preceded flight.");
                    if (e.Kind == BattleEventKind.Damage && e.Amount > 0)
                    {
                        CampaignPlayerCheck.Require(Math.Abs(before - target.Health - e.Amount) < .05f, "Contact HP mismatch.");
                        contacts.Add(shot.SkillId);
                    }
                    if (e.Kind == BattleEventKind.Slow && shot.SkillId == 22)
                    {
                        CampaignPlayerCheck.Require(contacts.Contains(22) && target.SlowRemaining > 0, "Slow preceded contact.");
                        slowed = true;
                    }
                }
                rows.Add(FormattableString.Invariant($"{fight.WaveNumber}\t{fight.ArenaBattle.CurrentTick}\t{e.SkillId}\t{e.Actor.UnitId}\t{target.UnitId}\t{target.Slot}\t{e.Kind}\t{shot.LaunchTick}\t{before:R}\t{target.Health:R}\t{e.Amount:R}"));
            }
            fight.EventRaised += Observe;
            float oldSpeed = Time.timeScale;
            try
            {
                Time.timeScale = 1;
                float end = Time.realtimeSinceStartup + 130;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < end)
                {
                    yield return new WaitForEndOfFrame();
                    foreach (var shot in fight.ProjectilesPartComponent.Projectiles)
                    {
                        if (!released.Contains(shot) || visible.Contains(shot.SkillId)) continue;
                        var image = GameObject.Find("Projectile" + shot.SkillId)?.GetComponent<RawImage>();
                        if (!image) continue;
                        if (shot.SkillId == 21 ? !image.isActiveAndEnabled || !image.texture :
                            !image.GetComponentsInChildren<RawImage>().Any(layer => layer != image && layer.isActiveAndEnabled && layer.texture)) continue;
                        var position = image.rectTransform.anchoredPosition;
                        if (!positions.TryGetValue(shot, out var start)) { positions.Add(shot, position); continue; }
                        if (Vector2.Distance(start, position) < 4 || shot.Progress < .38f || shot.Progress > .9f) continue;
                        core.Capture($"stage-{stage}-flight-{shot.SkillId}.png");
                        visible.Add(shot.SkillId);
                    }
                    if (!contactCaptured && (stage == 1 ? contacts.Contains(21) : slowed))
                    {
                        core.Capture($"stage-{stage}-contact.png");
                        contactCaptured = true;
                    }
                    if (visible.Count == wanted.Length && contactCaptured) Time.timeScale = 4;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(wanted.All(visible.Contains) && wanted.All(contacts.Contains) && contactCaptured &&
                    fight.Status == BattleStatus.Victory && core.Saved().completedStages.Contains(stage),
                    $"Stage {stage}, visible [{string.Join(",", visible)}], contact [{string.Join(",", contacts)}], slow {slowed}, status {fight.Status}.");
                core.Capture($"stage-{stage}-victory.png");
            }
            finally
            {
                fight.EventRaised -= Observe;
                Time.timeScale = oldSpeed;
                File.WriteAllLines(Path.Combine(core.folder, $"stage-{stage}-shot-events.tsv"), rows);
            }
        }
    }
}
#endif
