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

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        const int PeriodicStage = 107;
        static readonly int[] PeriodicParty = {7, 22, 501, 507, 4};

        void PreparePeriodicCampaign()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(folder, () => throw new InvalidDataException()).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 110;
                int[] skills = {72, 222, 5013, 5072};
                for (int i = 0; i < PeriodicParty.Length; i++)
                {
                    int id = PeriodicParty[i];
                    p.heroes.RemoveAll(h => h.unitId == id);
                    var member = new HeroProgress {unitId = id, level = id == 4 ? 110 : 95,
                        stars = id == 4 ? 8 : 3, rank = id == 4 ? 14 : 9};
                    if (i < skills.Length) member.trainedSkills.Add(new LearnedSkill {skillId = skills[i], level = skills[i] == 5013 ? 21 : 5});
                    p.heroes.Add(member);
                }
                p.completedStages.AddRange(Enumerable.Range(39, PeriodicStage - 39));
                p.SetTeam(PeriodicParty);
            });
        }

        IEnumerator PeriodicCampaignScenario()
        {
            if (checkMode == "combat-periodic-restore")
            {
                var restored = Saved();
                Require(restored.completedStages.Contains(PeriodicStage) && !CampaignProgress.Pending(restored) &&
                    restored.team.SequenceEqual(PeriodicParty) && restored.Hero(7).SkillLevelOverride(72) == 5,
                    "Periodic campaign result or skill training was lost on restart");
                yield break;
            }
            Debug.Log(CombatPeriodicCheck.Run());
            yield return AwaitButton("Collection"); Click("Collection"); yield return null;
            while (!ButtonNamed("CollectionHero7") && ButtonNamed("NextPage")) { Click("NextPage"); yield return null; }
            Click("CollectionHero7"); yield return null;
            Click("InspectSkill72"); yield return null;
            var amountRow = FindObjectsByType<Text>(FindObjectsSortMode.None)
                .Single(t => t.name == "Name" && t.text == "Урон за срабатывание").transform.parent;
            Require(SkillDetailText("EffectDuration").Contains("6 с") && amountRow.Find("Base").GetComponent<Text>().text == "45" &&
                amountRow.Find("AtLevel").GetComponent<Text>().text == "85" && amountRow.Find("AtNext").GetComponent<Text>().text == "95",
                "Five-level poison preview should show base 45, current loss 85 and following loss 95");
            yield return new WaitForEndOfFrame();
            Capture("periodic-skill-72.png");
            Click("Back"); yield return null; Click("Back"); yield return null;
            for (int n = 0; n < 24 && !ButtonNamed("Stage107") && ButtonNamed("NextChapter"); n++)
            { Click("NextChapter"); yield return null; }
            yield return AwaitButton("Stage107"); Click("Stage107"); yield return null;
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            var battle = FindFirstObjectByType<CampaignGame>()?.CampaignCombatEnergyCheck.CombatCheckBattle;
            Require(battle != null && Saved().attempt?.stageId == PeriodicStage, "The normal campaign entry did not open");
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
                    events.Add(FormattableString.Invariant($"{battle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Actor.UnitId}\t{e.Target?.UnitId}\t{e.Amount}\t{e.Target?.Health}"));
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
                    foreach (var flight in battle.Projectiles)
                    {
                        if (flight.Actor.IsEnemy || shots.Contains(flight.SkillId)) continue;
                        var visual = GameObject.Find("Projectile" + flight.SkillId)?.GetComponent<RawImage>();
                        if (visual && visual.texture && visual.texture.name == visual.name)
                        {
                            shots.Add(flight.SkillId);
                            if (shots.Count == 1) Capture("periodic-flight.png");
                        }
                    }
                    pending.RemoveAll(p => p.wave != battle.WaveNumber || Time.unscaledTime - p.time > .67f || visible.Contains(p.skill));
                    if (pending.Count == 0) continue;
                    var labels = FindObjectsByType<Text>(FindObjectsSortMode.None);
                    foreach (var hit in pending)
                        if (!visible.Contains(hit.skill) && labels.Any(t => t.name == "PeriodicAmount" && t.color.a > .35f && t.text == "−" + hit.amount))
                        {
                            visible.Add(hit.skill);
                            Debug.Log($"PERIODIC_VISIBLE skill={hit.skill} wave={hit.wave} amount={hit.amount}");
                            if (visible.Count == 1) Capture("periodic-health.png");
                        }
                }
                yield return AwaitButton("Campaign");
                Require(counted.Count >= 2 && visible.Count >= 2 && shots.Count > 0 && battle.Status == BattleStatus.Victory &&
                        Saved().completedStages.Contains(PeriodicStage), "Expected poison projectiles, visible ticks and campaign victory: "
                        + string.Join(",", counted) + " / " + string.Join(",", visible) + " / " + string.Join(",", shots));
                Capture("periodic-victory.png");
            }
            finally
            {
                Time.timeScale = previous;
                battle.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(folder, "periodic-hit-events.tsv"), events);
            }
        }
    }
}
#endif
