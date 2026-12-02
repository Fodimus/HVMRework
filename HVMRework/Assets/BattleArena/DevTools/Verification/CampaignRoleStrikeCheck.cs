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
    internal sealed class CampaignRoleStrikeCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignRoleStrikeCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareRoleStrikeCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder, () => throw new InvalidDataException("No stage 39 fixture.")).Change(p =>
            {
                p.heroes.Add(new HeroProgress { unitId = 660, level = 18, rank = 2, stars = 1,
                    trainedSkills = new List<LearnedSkill> { new LearnedSkill { skillId = 6602, level = 3 } } });
                p.SetTeam(new[] {660, 687, 8});
            });
        }

        internal IEnumerator RunRoleStrikeCheck()
        {
            Application.runInBackground = true;
            CombatRoleStrikeCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter"); CampaignPlayerCheck.Click("NextChapter");
            yield return CampaignPlayerCheck.AwaitButton("Stage39"); CampaignPlayerCheck.Click("Stage39");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle != null && !battle.ArenaBattle.IsArena && core.Saved().attempt?.stageId == 39 && battle.Heroes[0].UnitId == 660,
                "Wrong native stage or fixture.");
            var source = battle.Heroes[0];
            var rows = new List<string> { "tick\twave\tkind\tprimaryRoleFound\tchosenUnit\ttargetUnit\ttargetSlot\tamount" };
            BattleFighter chosen = null;
            BattleEvent contact = default;
            bool preferred = false, sawRole = false, sawFallback = false, secondHit = false;
            long castTick = -1;
            int contactWave = 0;
            void Watch(BattleEvent e)
            {
                if (e.Actor != source || e.SkillId != 6602) return;
                if (e.Kind == BattleEventKind.Attack)
                {
                    preferred = battle.Enemies.Any(f => f.IsAlive && f.GetAttribute("role") == 3 &&
                        (new Vector2(f.PositionX - source.PositionX, f.PositionY - source.PositionY)).sqrMagnitude <= 800.01f * 800.01f);
                    chosen = e.Target;
                    CampaignPlayerCheck.Require(preferred == (chosen.GetAttribute("role") == 3), "Cast did not use eligible role or random reserve.");
                    castTick = battle.ArenaBattle.CurrentTick;
                }
                if (chosen == null || e.Kind != BattleEventKind.Attack && e.Kind != BattleEventKind.Damage) return;
                rows.Add($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{preferred}\t{chosen.UnitId}\t{e.Target.UnitId}\t{e.Target.Slot}\t{e.Amount}");
                if (e.Kind != BattleEventKind.Damage || e.Target != chosen) return;
                long delta = battle.ArenaBattle.CurrentTick - castTick;
                CampaignPlayerCheck.Require(delta == 9 || delta == 27, "Unexpected marker for the two strikes.");
                secondHit |= delta == 27;
                if (!e.Target.IsAlive || (preferred ? sawRole : sawFallback)) return;
                float armor = Math.Max(0, e.Target.GetAttribute("PHYSICAL_ARMOR") - source.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
                CampaignPlayerCheck.Require(e.Amount == Mathf.Round((80 + source.GetAttribute("PHYSICAL_DAMAGE")) * 100 / (100 + armor)),
                    "Stage 39 physical damage differs from the level-three formula.");
                contact = e;
                contactWave = battle.WaveNumber;
            }
            battle.EventRaised += Watch;
            float previous = Time.timeScale;
            try
            {
                Time.timeScale = 3;
                float deadline = Time.realtimeSinceStartup + 90;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (contact.Target == null || contactWave != battle.WaveNumber) continue;
                    var target = contact.Target;
                    int amount = Mathf.RoundToInt(contact.Amount);
                    contact = default;
                    bool primary = target.GetAttribute("role") == 3;
                    Time.timeScale = 0;
                    // The normal damage label follows its travel animation on the unscaled UI clock.
                    yield return new WaitForSecondsRealtime(.25f);
                    yield return new WaitForEndOfFrame();
                    var figure = GameObject.Find("Enemy" + (target.Slot - 1))?.GetComponent<RectTransform>();
                    if (figure)
                    {
                        float targetX = figure.anchoredPosition.x + figure.rect.width / 2;
                        float targetY = figure.anchoredPosition.y - 45 - (figure.rect.height - 49) * .48f;
                        bool visible = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t =>
                            t.name == "Amount" && t.text == "−" + amount && t.color.a > .3f &&
                            Mathf.Abs(t.rectTransform.anchoredPosition.x + 73 - targetX) <= 32 &&
                            Mathf.Abs(t.rectTransform.anchoredPosition.y - 60 - targetY) <= 75);
                        if (visible)
                        {
                            core.Capture(primary ? "role-02-killer-hit.png" : "role-01-random-hit.png");
                            Debug.Log($"ROLE_VISIBLE wave={contactWave} tick={battle.ArenaBattle.CurrentTick} primary={primary} target={target.UnitId}/{target.Slot} damage={amount}");
                            if (primary) sawRole = true; else sawFallback = true;
                        }
                    }
                    Time.timeScale = sawRole && sawFallback ? 5 : 3;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(sawRole && sawFallback && secondHit && battle.Status == BattleStatus.Victory &&
                    core.Saved().completedStages.Contains(39), "Missing matching on-screen role/fallback hits, second marker or saved victory.");
            }
            finally
            {
                battle.EventRaised -= Watch;
                Time.timeScale = previous;
                File.WriteAllLines(Path.Combine(core.folder, "role-strike-events.tsv"), rows);
            }
        }
    }
}
#endif
