#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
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
    internal sealed class CampaignPeriodicCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPeriodicCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PreparePeriodicCampaign()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder, () => throw new InvalidDataException()).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 110;
                int[] skills = {72, 222, 5013, 5072};
                for (int i = 0; i < CampaignPlayerCheck.PeriodicParty.Length; i++)
                {
                    int id = CampaignPlayerCheck.PeriodicParty[i];
                    p.heroes.RemoveAll(h => h.unitId == id);
                    var member = new HeroProgress {unitId = id, level = id == 4 ? 110 : 95,
                        stars = id == 4 ? 8 : 3, rank = id == 4 ? 14 : 9};
                    if (i < skills.Length) member.trainedSkills.Add(new LearnedSkill {skillId = skills[i], level = skills[i] == 5013 ? 21 : 5});
                    p.heroes.Add(member);
                }
                p.completedStages.AddRange(Enumerable.Range(39, CampaignPlayerCheck.PeriodicStage - 39));
                p.SetTeam(CampaignPlayerCheck.PeriodicParty);
            });
        }

        internal IEnumerator PeriodicCampaignScenario()
        {
            if (core.checkMode == "combat-periodic-restore")
            {
                var restored = core.Saved();
                CampaignPlayerCheck.Require(restored.completedStages.Contains(CampaignPlayerCheck.PeriodicStage) && !CampaignProgress.Pending(restored) &&
                    restored.team.SequenceEqual(CampaignPlayerCheck.PeriodicParty) && restored.Hero(7).SkillLevelOverride(72) == 5,
                    "Periodic campaign result or skill training was lost on restart");
                yield break;
            }
            Debug.Log(CombatPeriodicCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("Collection"); CampaignPlayerCheck.Click("Collection"); yield return null;
            while (!CampaignPlayerCheck.ButtonNamed("CollectionHero7") && CampaignPlayerCheck.ButtonNamed("NextPage")) { CampaignPlayerCheck.Click("NextPage"); yield return null; }
            CampaignPlayerCheck.Click("CollectionHero7"); yield return null;
            CampaignPlayerCheck.Click("InspectSkill72"); yield return null;
            var amountRow = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                .Single(t => t.name == "Name" && t.text == "Урон за срабатывание").transform.parent;
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("EffectDuration").Contains("6 с") && amountRow.Find("Base").GetComponent<Text>().text == "45" &&
                amountRow.Find("AtLevel").GetComponent<Text>().text == "85" && amountRow.Find("AtNext").GetComponent<Text>().text == "95",
                "Five-level poison preview should show base 45, current loss 85 and following loss 95");
            yield return new WaitForEndOfFrame();
            core.Capture("periodic-skill-72.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return null;
            for (int n = 0; n < 24 && !CampaignPlayerCheck.ButtonNamed("Stage107") && CampaignPlayerCheck.ButtonNamed("NextChapter"); n++)
            { CampaignPlayerCheck.Click("NextChapter"); yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage107"); CampaignPlayerCheck.Click("Stage107"); yield return null;
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && core.Saved().attempt?.stageId == CampaignPlayerCheck.PeriodicStage, "The normal campaign entry did not open");
            var events = new List<string> {"tick\twave\tevent\tskill\tsource\ttarget\tamount\ttarget_hp"};
            var counted = new HashSet<int>();
            var shots = new HashSet<int>();
            var visible = new HashSet<int>();
            var pending = new List<(int skill, int amount, int wave, float time)>();
            void Observe(BattleEvent e)
            {
                if (e.Actor == null || e.Actor.IsEnemy ||
                    !PeriodicEffectCatalog.TryGet(e.Actor.UnitId, e.SkillId, out _)) return;
                if (e.Kind == BattleEventKind.PeriodicDamage && e.Amount > 0)
                {
                    counted.Add(e.SkillId);
                    pending.Add((e.SkillId, Mathf.CeilToInt(e.Amount), battle.WaveNumber, Time.unscaledTime));
                }
                if (e.Kind == BattleEventKind.PeriodicDamage || e.Kind == BattleEventKind.ProjectileLaunched ||
                    (e.Kind == BattleEventKind.Damage && !e.IsPeriodic))
                    events.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Actor.UnitId}\t{e.Target?.UnitId}\t{e.Amount}\t{e.Target?.Health}"));
            }
            battle.EventRaised += Observe;
            float previous = Time.timeScale;
            try
            {
                Time.timeScale = 2;
                float deadline = Time.realtimeSinceStartup + 135;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    foreach (var flight in battle.ProjectilesPartComponent.Projectiles)
                    {
                        if (flight.Actor.IsEnemy || shots.Contains(flight.SkillId)) continue;
                        var visual = GameObject.Find("Projectile" + flight.SkillId)?.GetComponent<RawImage>();
                        if (visual && visual.texture && visual.texture.name == visual.name)
                        {
                            shots.Add(flight.SkillId);
                            if (shots.Count == 1) core.Capture("periodic-flight.png");
                        }
                    }
                    pending.RemoveAll(p => p.wave != battle.WaveNumber || Time.unscaledTime - p.time > .67f || visible.Contains(p.skill));
                    if (pending.Count == 0) continue;
                    var labels = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None);
                    foreach (var hit in pending)
                        if (!visible.Contains(hit.skill) && labels.Any(t => t.name == "PeriodicAmount" && t.color.a > .35f && t.text == "−" + hit.amount))
                        {
                            visible.Add(hit.skill);
                            Debug.Log($"PERIODIC_VISIBLE skill={hit.skill} wave={hit.wave} amount={hit.amount}");
                            if (visible.Count == 1) core.Capture("periodic-health.png");
                        }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(counted.Count >= 2 && visible.Count >= 2 && shots.Count > 0 && battle.Status == BattleStatus.Victory &&
                        core.Saved().completedStages.Contains(CampaignPlayerCheck.PeriodicStage), "Expected poison projectiles, visible ticks and campaign victory: "
                        + string.Join(",", counted) + " / " + string.Join(",", visible) + " / " + string.Join(",", shots));
                core.Capture("periodic-victory.png");
            }
            finally
            {
                Time.timeScale = previous;
                battle.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(core.folder, "periodic-hit-events.tsv"), events);
            }
        }
    }
}
#endif
