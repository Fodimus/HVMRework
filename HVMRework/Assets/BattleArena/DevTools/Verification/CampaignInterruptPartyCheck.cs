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
    internal sealed class CampaignInterruptPartyCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignInterruptPartyCheck(CampaignPlayerCheck core) => this.core = core;
        internal int[] InterruptPartySkills => core.checkMode == "campaign-interrupt-magic"
            ? new[] {5062, 5382, 5913} : new[] {5432, 5762, 6063};

        internal void PrepareInterruptParty()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 70, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 30;
                p.introductoryBattleWon = true;
                p.completedStages = Enumerable.Range(1, 13).ToList();
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = p.mapDifficulty = 1;
                p.claimedCampaignQuests.Add(40001);
                foreach (int id in InterruptPartySkills)
                {
                    var hero = new HeroProgress {unitId = id / 10, stars = 1, level = 30, rank = id % 10 == 3 ? 4 : 2};
                    hero.trainedSkills.Add(new LearnedSkill {skillId = id, level = 30});
                    p.heroes.Add(hero);
                }
                if (p.Hero(4) == null) p.heroes.Add(new HeroProgress {unitId = 4, level = 1, rank = 1, stars = 1});
                p.SetTeam(InterruptPartySkills.Select(id => id / 10).ToArray());
            });
        }

        internal IEnumerator InterruptPartyScenario()
        {
            var skills = InterruptPartySkills;
            yield return CampaignPlayerCheck.AwaitButton("Stage14"); CampaignPlayerCheck.Click("Stage14");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(fight != null && core.Saved().attempt?.stageId == 14, "Stage 14 did not open.");
            var hits = new HashSet<int>();
            var casts = new HashSet<int>();
            var health = new Dictionary<BattleFighter, float>();
            var rows = new List<string> {"wave\ttick\tskill\tevent\ttarget\tslot\tlevel\thp_before\thp_after\tamount"};
            BattleFighter controlled = null;
            int controlSkill = 0;
            void Observe(BattleEvent e)
            {
                var target = e.Target;
                if (target == null) return;
                float previous = health.TryGetValue(target, out float hp) ? hp : target.MaxHealth;
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal) health[target] = target.Health;
                if (e.Actor == null || e.Actor.IsEnemy || !skills.Contains(e.SkillId)) return;
                if (e.Kind == BattleEventKind.Attack) casts.Add(e.SkillId);
                if (e.Kind == BattleEventKind.Damage)
                {
                    CampaignPlayerCheck.Require(casts.Contains(e.SkillId) && Mathf.Abs(previous - target.Health - e.Amount) < .05f, "Invalid HP delta.");
                    if (e.Amount > 0) hits.Add(e.SkillId);
                }
                if (e.Kind == BattleEventKind.Stun)
                {
                    bool grows = e.SkillId == 5382 || e.SkillId == 5762;
                    CampaignPlayerCheck.Require(hits.Contains(e.SkillId) && target.Level <= (grows ? 30 : 1) &&
                        e.Amount == (e.SkillId == 5382 || e.SkillId == 5432 ? .8f : .3f) &&
                        target.CastTime == 0, "Invalid interrupt duration, level, or wind-up.");
                    controlled = target;
                    controlSkill = e.SkillId;
                }
                rows.Add(FormattableString.Invariant($"{fight.WaveNumber}\t{fight.ArenaBattle.CurrentTick}\t{e.SkillId}\t{e.Kind}\t{target.UnitId}\t{target.Slot}\t{target.Level}\t{previous:R}\t{target.Health:R}\t{e.Amount:R}"));
            }
            fight.EventRaised += Observe;
            float oldSpeed = Time.timeScale;
            bool captured = false;
            try
            {
                Time.timeScale = 1;
                float end = Time.realtimeSinceStartup + 120;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < end)
                {
                    yield return new WaitForEndOfFrame();
                    if (captured || controlled == null || controlled.StunRemaining <= 0) continue;
                    int index = fight.Enemies.ToList().IndexOf(controlled);
                    var plate = GameObject.Find("EnemyStatus" + index);
                    if (!plate || !plate.GetComponentsInChildren<Text>().Any(t =>
                        t.name == "StunStatus" && t.isActiveAndEnabled && t.text == "Оглушение")) continue;
                    core.Capture(core.checkMode + "-" + controlSkill + ".png"); captured = true;
                    Time.timeScale = 4;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(skills.All(casts.Contains) && skills.All(hits.Contains) && captured && fight.Status == BattleStatus.Victory &&
                    core.Saved().completedStages.Contains(14), $"Casts {string.Join(",", casts)}, hits {string.Join(",", hits)}, HUD {captured}, {fight.Status}.");
            }
            finally
            {
                fight.EventRaised -= Observe;
                Time.timeScale = oldSpeed;
                File.WriteAllLines(Path.Combine(core.folder, core.checkMode + ".tsv"), rows);
            }
        }
    }
}
#endif
