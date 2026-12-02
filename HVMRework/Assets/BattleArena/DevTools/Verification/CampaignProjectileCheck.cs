#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignProjectileCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignProjectileCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareProjectileCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder, () => throw new InvalidDataException("No stage 39 fixture.")).Change(p =>
            {
                foreach (int id in new[] {547, 10})
                    p.heroes.Add(new HeroProgress {unitId = id, level = 22, rank = 2, stars = 1,
                        trainedSkills = new List<LearnedSkill> {new LearnedSkill {skillId = id * 10 + 2, level = 5}}});
                p.SetTeam(new[] {547, 10, 687, 8});
            });
        }

        internal IEnumerator RunProjectileCheck()
        {
            Application.runInBackground = true;
            CombatProjectileCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter"); CampaignPlayerCheck.Click("NextChapter");
            yield return CampaignPlayerCheck.AwaitButton("Stage39"); CampaignPlayerCheck.Click("Stage39");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && core.Saved().attempt?.stageId == 39, "Wrong projectile fixture");
            var launches = new Dictionary<int, BattleProjectile>();
            var points = new Dictionary<BattleProjectile, Vector2>();
            var visible = new HashSet<int>();
            var contacts = new HashSet<int>();
            var rows = new List<string> {"tick\twave\tskill\tevent\ttarget\tamount"};
            void Observe(BattleEvent e)
            {
                if (e.Actor == null || e.Actor.IsEnemy || (e.SkillId != 102 && e.SkillId != 5472)) return;
                if (e.Kind == BattleEventKind.ProjectileLaunched) launches[e.SkillId] = e.Projectile;
                if (e.Kind == BattleEventKind.Damage)
                {
                    CampaignPlayerCheck.Require(launches.TryGetValue(e.SkillId, out var shot) && !shot.IsFlying &&
                        battle.ArenaBattle.CurrentTick > shot.LaunchTick && e.Amount > 0, "Invalid projectile contact");
                    contacts.Add(e.SkillId);
                }
                rows.Add($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.SkillId}\t{e.Kind}\t{e.Target?.UnitId}\t{e.Amount}");
            }
            battle.EventRaised += Observe;
            float previous = Time.timeScale;
            try
            {
                float deadline = Time.realtimeSinceStartup + 140;
                Time.timeScale = .85f;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    foreach (var flight in battle.ProjectilesPartComponent.Projectiles)
                    {
                        if (flight.Actor.IsEnemy || visible.Contains(flight.SkillId)) continue;
                        string name = "Projectile" + flight.SkillId;
                        var sprite = GameObject.Find(name)?.GetComponent<RawImage>();
                        if (!sprite || !sprite.isActiveAndEnabled || !sprite.texture || sprite.texture.name != name ||
                            sprite.uvRect.width != .25f || sprite.uvRect.height != .25f) continue;
                        var pos = sprite.rectTransform.anchoredPosition;
                        if (!points.TryGetValue(flight, out var first)) { points.Add(flight, pos); continue; }
                        if (Vector2.Distance(first, pos) < 4 || flight.AgeTicks < 2) continue;
                        core.Capture("projectile-" + flight.SkillId + "-in-flight.png");
                        visible.Add(flight.SkillId);
                        Debug.Log($"PROJECTILE_VISIBLE id={flight.SkillId} wave={battle.WaveNumber} tick={battle.ArenaBattle.CurrentTick} age={flight.AgeTicks} height={flight.Height} center={pos}");
                    }
                    if (visible.Count == 2) Time.timeScale = 4;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(visible.Count == 2 && contacts.Count == 2 && battle.Status == BattleStatus.Victory &&
                    core.Saved().completedStages.Contains(39), "Missing onscreen flight, contact, or saved stage 39 victory");
            }
            finally
            {
                battle.EventRaised -= Observe;
                Time.timeScale = previous;
                File.WriteAllLines(Path.Combine(core.folder, "projectile-events.tsv"), rows);
            }
        }
    }
}
#endif
