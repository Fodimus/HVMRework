#if UNITY_EDITOR || DEVELOPMENT_BUILD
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
    internal sealed class CampaignRavenCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignRavenCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareRavenCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            var store = ProfileStores.OpenJourney(core.folder, () => throw new InvalidDataException("Missing stage 39 fixture."));
            store.Change(p =>
            {
                var raven = p.Hero(4);
                raven.level = 32;
                raven.rank = 4;
                raven.stars = 1;
                raven.trainedSkills = new List<LearnedSkill> {
                    new LearnedSkill {skillId = 42, level = 10}, new LearnedSkill {skillId = 43, level = 31}
                };
                p.SetTeam(new[] { 4, 687, 8, 16 });
            });
        }

        internal IEnumerator RunRavenCheck()
        {
            Application.runInBackground = true;
            CombatRavenCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            CampaignPlayerCheck.Click("NextChapter");
            yield return CampaignPlayerCheck.AwaitButton("Stage39");
            CampaignPlayerCheck.Click("Stage39");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && core.Saved().attempt?.stageId == 39 && battle.Heroes[0].UnitId == 4, "Wrong encounter.");
            var logs = new List<string> {"tick\twave\tevent\tskill\ttargetSlot\ttargetId\tamount"};
            int flockWave = 0, flameWave = 0, flockSlot = 0;
            long flockTick = -1000;
            bool repeated = false;
            void Watch(BattleEvent e)
            {
                if (e.Actor != battle.Heroes[0] || (e.SkillId != 42 && e.SkillId != 43) ||
                    (e.Kind != BattleEventKind.Damage && e.Kind != BattleEventKind.Stun)) return;
                logs.Add($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Target.Slot}\t{e.Target.UnitId}\t{e.Amount}");
                if (e.Kind == BattleEventKind.Damage && e.SkillId == 42)
                {
                    repeated |= flockWave == battle.WaveNumber && flockSlot == e.Target.Slot && battle.ArenaBattle.CurrentTick - flockTick == 45;
                    flockWave = battle.WaveNumber; flockSlot = e.Target.Slot; flockTick = battle.ArenaBattle.CurrentTick;
                }
                if (e.Kind == BattleEventKind.Stun && e.SkillId == 43 && e.Target.IsAlive &&
                    Mathf.Abs(e.Amount - .3f) < .001f) flameWave = battle.WaveNumber;
            }
            battle.EventRaised += Watch;
            float speed = Time.timeScale;
            try
            {
                Time.timeScale = 1;
                bool saw42 = false, saw43 = false;
                float deadline = Time.realtimeSinceStartup + 100;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    int id = !saw42 && flockWave == battle.WaveNumber ? 42 : !saw43 && flameWave == battle.WaveNumber ? 43 : 0;
                    if (id == 0) continue;
                    // An actual on-canvas texture from the matching skill's damage event.
                    var sprite = GameObject.Find("RavenImpact" + id)?.GetComponent<RawImage>();
                    if (!sprite || !sprite.enabled || !sprite.texture || sprite.texture.name != "RavenImpact" + id ||
                        sprite.rectTransform.rect.width < 30 || Mathf.Abs(sprite.uvRect.width - .25f) > .001f) continue;
                    int frame = (3 - Mathf.RoundToInt(4 * sprite.uvRect.y)) * 4 + Mathf.RoundToInt(4 * sprite.uvRect.x);
                    if (frame < 2 || frame > (id == 42 ? 11 : 4)) continue;
                    Time.timeScale = 0;
                    yield return new WaitForEndOfFrame();
                    core.Capture(id == 42 ? "raven-01-flock.png" : "raven-02-dark-flame.png");
                    Debug.Log($"RAVEN_VISIBLE stage=39 wave={battle.WaveNumber} tick={battle.ArenaBattle.CurrentTick} skill={id} frame={frame}");
                    if (id == 42) saw42 = true; else saw43 = true;
                    Time.timeScale = saw42 && saw43 ? 4 : 1;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(repeated && saw42 && saw43 && battle.Status == BattleStatus.Victory && core.Saved().completedStages.Contains(39) &&
                    !CampaignProgress.Pending(core.Saved()), "Missing real repeated hit, visible flock, guaranteed stun, visible flame or saved win.");
            }
            finally
            {
                Time.timeScale = speed;
                battle.EventRaised -= Watch;
                File.WriteAllLines(Path.Combine(core.folder, "raven-events.tsv"), logs);
            }
        }
    }
}
#endif
