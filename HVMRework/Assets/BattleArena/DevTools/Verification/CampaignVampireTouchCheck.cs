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
    internal sealed class CampaignVampireTouchCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignVampireTouchCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareVampireTouchCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetStage(CampaignPlayerCheck.VampireStage, out var stage), "Missing Vampire Touch stage.");
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 75;
                p.introductoryBattleWon = true;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = stage.ChapterId;
                p.mapDifficulty = 1;
                p.completedStages = Enumerable.Range(1, CampaignPlayerCheck.VampireStage - 1).ToList();
                p.heroes = CampaignPlayerCheck.VampireParty.Select(id => new HeroProgress { unitId = id, level = 75, rank = 7, stars = 5 }).ToList();
                p.Hero(580).trainedSkills.Add(new LearnedSkill { skillId = 5804, level = 41 });
                p.SetTeam(CampaignPlayerCheck.VampireParty);
            });
            var progress = ProfileStores.OpenProgress(catalog, core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            progress.HeroRecruitment.PurchaseHero(4, 0);
        }

        internal IEnumerator VampireTouchScenario()
        {
            Application.runInBackground = true;
            CampaignPlayerCheck.Require(core.Saved().team.SequenceEqual(CampaignPlayerCheck.VampireParty) && core.Saved().Hero(580).SkillLevelOverride(5804) == 41 &&
                !core.Saved().completedStages.Contains(CampaignPlayerCheck.VampireStage), "Expected fresh Vampire Touch party.");
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.VampireStage); CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.VampireStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(battle != null && core.Saved().attempt?.stageId == CampaignPlayerCheck.VampireStage,"Ordinary campaign fight did not start.");
            var contacts = new List<VampireDeathContact>();
            var rows = new List<string> { "tick\twave\tevent\tfallen_unit\tfallen_slot\tsource\tskill\trecipient_unit\trecipient_slot\thp_before\thp_gained\thp_after" };
            VampireDeathContact last = null;
            string failure = null;
            void Observe(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.Death && e.Target.IsEnemy && !e.Target.IsSummon && e.Target.Definition.UnitType == 1)
                {
                    last = new VampireDeathContact { Tick = battle.ArenaBattle.CurrentTick, Wave = battle.WaveNumber,
                        Fallen = e.Target.UnitId, Slot = e.Target.Slot };
                    foreach (var hero in battle.Heroes.Where(h => h.IsAlive)) last.Before.Add(hero, hero.Health);
                    contacts.Add(last);
                    rows.Add(FormattableString.Invariant($"{last.Tick}\t{last.Wave}\tDeath\t{last.Fallen}\t{last.Slot}\t{e.Actor?.UnitId??0}\t{e.SkillId}\t\t\t\t\t"));
                }
                if (e.SkillId != 5804) return;
                if (e.Kind != BattleEventKind.Heal || e.Actor?.UnitId != 580 || !e.Actor.IsAlive ||
                    last == null || last.Tick != battle.ArenaBattle.CurrentTick || last.Wave != battle.WaveNumber ||
                    !last.Before.TryGetValue(e.Target, out float before) || last.Healed.ContainsKey(e.Target))
                { failure = "Unpaired, duplicate or incorrectly routed Vampire Touch event."; return; }
                float expected = Mathf.Min(4003, e.Target.MaxHealth - before);
                if (Mathf.Abs(expected - e.Amount) > .02f || Mathf.Abs(e.Target.Health - before - e.Amount) > .02f)
                { failure = "Captured HP and the healing event disagree."; return; }
                last.Healed[e.Target] = e.Amount;
                rows.Add(FormattableString.Invariant($"{last.Tick}\t{last.Wave}\tHeal\t{last.Fallen}\t{last.Slot}\t580\t5804\t{e.Target.UnitId}\t{e.Target.Slot}\t{before:R}\t{e.Amount:R}\t{e.Target.Health:R}"));
            }
            battle.EventRaised += Observe;
            float originalSpeed = Time.timeScale;
            bool captured = false;
            try
            {
                Time.timeScale = 2;
                float deadline = Time.realtimeSinceStartup + 150;
                while (battle.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (captured || last == null || last.Wave != battle.WaveNumber || battle.ArenaBattle.CurrentTick-last.Tick > 18 ||
                        last.Healed.Count != 2 || last.Healed.Values.Any(x => x <= 0)) continue;
                    var labels = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Where(t => t.name == "Amount" && t.isActiveAndEnabled && t.color.a > .45f).Select(t => t.text).ToList();
                    bool visible = true;
                    foreach (var amount in last.Healed.Values)
                        if (!labels.Remove("+" + Mathf.CeilToInt(amount))) visible = false;
                    if (!visible) continue;
                    core.Capture("vampire-touch-90.png");
                    captured = true;
                    Debug.Log($"VAMPIRE_TOUCH_VISIBLE wave={last.Wave} tick={last.Tick} fallen={last.Fallen} recipients=" +
                        string.Join(",",last.Healed.Select(x=>$"{x.Key.UnitId}/+{x.Value}")));
                }
                CampaignPlayerCheck.Require(failure == null, failure);
                CampaignPlayerCheck.Require(captured && contacts.Any(c => c.Healed.Count == 2 && c.Healed.Values.All(x => x>0)) &&
                    battle.Status == BattleStatus.Victory, "Expected two visible heals on campaign stage 90 and a victory.");
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(CampaignPlayerCheck.VampireStage) && !CampaignProgress.Pending(core.Saved()), "Victory was not saved.");
                core.Capture("vampire-touch-90-victory.png");
            }
            finally
            {
                Time.timeScale = originalSpeed;
                battle.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(core.folder, "vampire-touch-90.tsv"), rows);
            }
        }
    }

    internal 
        sealed class VampireDeathContact
        {
            public long Tick;
            public int Wave, Fallen, Slot;
            public readonly Dictionary<BattleFighter, float> Before = new Dictionary<BattleFighter,float>();
            public readonly Dictionary<BattleFighter, float> Healed = new Dictionary<BattleFighter,float>();
        }
}
#endif
