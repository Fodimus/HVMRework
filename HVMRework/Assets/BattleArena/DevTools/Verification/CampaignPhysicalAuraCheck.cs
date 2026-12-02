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
    internal sealed class CampaignPhysicalAuraCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPhysicalAuraCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PreparePhysicalAuraCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            var store = ProfileStores.OpenJourney(core.folder, () => throw new InvalidDataException("Stage 39 fixture missing."));
            store.Change(p =>
            {
                foreach (int id in new[] { 2, 31, 4 })
                {
                    var hero = p.Hero(id);
                    if (hero == null) { hero = new HeroProgress { unitId = id }; p.heroes.Add(hero); }
                    hero.level = 42;
                    hero.stars = 1;
                    hero.rank = id == 4 ? 1 : 7;
                    hero.equipment = Array.Empty<int>();
                    if (id == 4) continue;
                    int skill = id * 10 + 4;
                    hero.trainedSkills.RemoveAll(s => s.skillId == skill);
                    hero.trainedSkills.Add(new LearnedSkill { skillId = skill, level = id == 2 ? 41 : 42 });
                }
                p.SetTeam(CampaignPlayerCheck.PhysicalAuraTeam);
            });
        }

        internal IEnumerator RunPhysicalAuraCheck()
        {
            Application.runInBackground = true;
            CombatPhysicalAuraCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            var profile = core.Saved();
            CampaignPlayerCheck.Require(profile.team.SequenceEqual(CampaignPlayerCheck.PhysicalAuraTeam) && !profile.completedStages.Contains(39), "Expected fresh physical-aura fixture.");
            CampaignPlayerCheck.Click("NextChapter");
            yield return CampaignPlayerCheck.AwaitButton("Stage39");
            CampaignPlayerCheck.Click("Stage39");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && !battle.ArenaBattle.IsArena && core.Saved().attempt?.stageId == 39 &&
                battle.Heroes.Select(f => f.UnitId).SequenceEqual(CampaignPlayerCheck.PhysicalAuraTeam) &&
                battle.Heroes.All(f => f.PhysicalAttackAuraBonus == 332) && battle.Enemies.All(f => f.PhysicalAttackAuraBonus == 0),
                "Stage did not apply its two trained sources to the five allies.");

            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetStage(39, out var stage), "Missing stage 39.");
            var loneRaven = new BattleSession(FighterCatalog.Load(), campaign, stage, new[] { 4 },
                _ => 42, _ => Array.Empty<int>(), _ => 1, (_, skill) => profile.Hero(4).SkillLevelOverride(skill), _ => 1).Heroes[0];
            float original = loneRaven.GetAttribute("PHYSICAL_DAMAGE");
            var raven = battle.Heroes[2];
            CampaignPlayerCheck.Require(Math.Abs(raven.GetAttribute("PHYSICAL_DAMAGE") - original - 332) < .002f, "Incorrect effective physical attack.");
            var rows = new List<string> { "tick\twave\ttarget\tattackWithoutAuras\tauraBonus\tarmorAfterPenetration\tbefore\tprediction\tactual" };
            bool verified = false, advanced = false;
            string failure = null;
            void Observe(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.WaveStarted && battle.WaveNumber >= 2)
                    advanced |= battle.Heroes.Where(f => f.IsAlive).All(f => f.PhysicalAttackAuraBonus ==
                        (battle.Heroes[0].IsAlive ? 164 : 0) + (battle.Heroes[1].IsAlive ? 168 : 0));
                if (e.Kind != BattleEventKind.Damage || e.SkillId != 41 || e.Actor != raven || !e.Target.IsAlive ||
                    e.Target.PhysicalShield > 0 || raven.PhysicalAttackAuraBonus != 332) return;
                float armor = Math.Max(0, e.Target.GetAttribute("PHYSICAL_ARMOR") - raven.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
                float baseline = Mathf.Round(original * 100 / (100 + armor));
                float prediction = Mathf.Round((original + 332) * 100 / (100 + armor));
                rows.Add(FormattableString.Invariant(
                    $"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Target.UnitId}\t{original:R}\t332\t{armor:R}\t{baseline}\t{prediction}\t{e.Amount}"));
                if (e.Amount != prediction || prediction <= baseline) failure = "Recorded Raven hit differs from independent physical damage calculation.";
                else verified = true;
            }
            battle.EventRaised += Observe;
            float speed = Time.timeScale;
            try
            {
                Time.timeScale = 3;
                float deadline = Time.realtimeSinceStartup + 90;
                bool captured = false;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    if (failure != null) CampaignPlayerCheck.Require(false, failure);
                    if (verified && !captured)
                    {
                        yield return new WaitForEndOfFrame();
                        core.Capture("aura-01-confirmed-hit.png");
                        captured = true;
                    }
                    yield return null;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(failure == null && verified && advanced && captured && battle.Status == BattleStatus.Victory &&
                    core.Saved().completedStages.Contains(39) && !CampaignProgress.Pending(core.Saved()), failure ?? "Missing hit, wave or saved win.");
                yield return new WaitForEndOfFrame();
                core.Capture("aura-02-victory.png");
                Debug.Log("PHYSICAL_AURA_CAMPAIGN stage=39 " + rows[1]);
            }
            finally
            {
                Time.timeScale = speed;
                battle.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(core.folder, "physical-aura-hits.tsv"), rows);
            }
        }
    }
}
#endif
