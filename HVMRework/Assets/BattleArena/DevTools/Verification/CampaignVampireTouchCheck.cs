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
    public sealed partial class CampaignPlayerCheck
    {
        const int VampireStage = 90;
        static readonly int[] VampireParty = {580, 1};

        void PrepareVampireTouchCheck()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            Require(catalog.TryGetStage(VampireStage, out var stage), "Missing Vampire Touch stage.");
            ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 75;
                p.introductoryBattleWon = true;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = stage.ChapterId;
                p.mapDifficulty = 1;
                p.completedStages = Enumerable.Range(1, VampireStage - 1).ToList();
                p.heroes = VampireParty.Select(id => new HeroProgress { unitId = id, level = 75, rank = 7, stars = 5 }).ToList();
                p.Hero(580).trainedSkills.Add(new LearnedSkill { skillId = 5804, level = 41 });
                p.SetTeam(VampireParty);
            });
            var progress = ProfileStores.OpenProgress(catalog, folder);
            progress.ClaimCampaignQuest(40001);
            progress.PurchaseHero(4, 0);
        }

        sealed class VampireDeathContact
        {
            public long Tick;
            public int Wave, Fallen, Slot;
            public readonly Dictionary<BattleFighter, float> Before = new Dictionary<BattleFighter,float>();
            public readonly Dictionary<BattleFighter, float> Healed = new Dictionary<BattleFighter,float>();
        }

        IEnumerator VampireTouchScenario()
        {
            Application.runInBackground = true;
            Require(Saved().team.SequenceEqual(VampireParty) && Saved().Hero(580).SkillLevelOverride(5804) == 41 &&
                !Saved().completedStages.Contains(VampireStage), "Expected fresh Vampire Touch party.");
            yield return AwaitButton("Stage" + VampireStage); Click("Stage" + VampireStage);
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            var battle = FindFirstObjectByType<CampaignGame>().battle;
            Require(battle != null && Saved().attempt?.stageId == VampireStage,"Ordinary campaign fight did not start.");
            var contacts = new List<VampireDeathContact>();
            var rows = new List<string> { "tick\twave\tevent\tfallen_unit\tfallen_slot\tsource\tskill\trecipient_unit\trecipient_slot\thp_before\thp_gained\thp_after" };
            VampireDeathContact last = null;
            string failure = null;
            void Observe(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.Death && e.Target.IsEnemy && !e.Target.IsSummon && e.Target.Definition.UnitType == 1)
                {
                    last = new VampireDeathContact { Tick = battle.CurrentTick, Wave = battle.WaveNumber,
                        Fallen = e.Target.UnitId, Slot = e.Target.Slot };
                    foreach (var hero in battle.Heroes.Where(h => h.IsAlive)) last.Before.Add(hero, hero.Health);
                    contacts.Add(last);
                    rows.Add(FormattableString.Invariant($"{last.Tick}\t{last.Wave}\tDeath\t{last.Fallen}\t{last.Slot}\t{e.Actor?.UnitId??0}\t{e.SkillId}\t\t\t\t\t"));
                }
                if (e.SkillId != 5804) return;
                if (e.Kind != BattleEventKind.Heal || e.Actor?.UnitId != 580 || !e.Actor.IsAlive ||
                    last == null || last.Tick != battle.CurrentTick || last.Wave != battle.WaveNumber ||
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
                    if (captured || last == null || last.Wave != battle.WaveNumber || battle.CurrentTick-last.Tick > 18 ||
                        last.Healed.Count != 2 || last.Healed.Values.Any(x => x <= 0)) continue;
                    var labels = FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Where(t => t.name == "Amount" && t.isActiveAndEnabled && t.color.a > .45f).Select(t => t.text).ToList();
                    bool visible = true;
                    foreach (var amount in last.Healed.Values)
                        if (!labels.Remove("+" + Mathf.CeilToInt(amount))) visible = false;
                    if (!visible) continue;
                    Capture("vampire-touch-90.png");
                    captured = true;
                    Debug.Log($"VAMPIRE_TOUCH_VISIBLE wave={last.Wave} tick={last.Tick} fallen={last.Fallen} recipients=" +
                        string.Join(",",last.Healed.Select(x=>$"{x.Key.UnitId}/+{x.Value}")));
                }
                Require(failure == null, failure);
                Require(captured && contacts.Any(c => c.Healed.Count == 2 && c.Healed.Values.All(x => x>0)) &&
                    battle.Status == BattleStatus.Victory, "Expected two visible heals on campaign stage 90 and a victory.");
                yield return AwaitButton("Campaign");
                Require(Saved().completedStages.Contains(VampireStage) && !CampaignProgress.Pending(Saved()), "Victory was not saved.");
                Capture("vampire-touch-90-victory.png");
            }
            finally
            {
                Time.timeScale = originalSpeed;
                battle.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(folder, "vampire-touch-90.tsv"), rows);
            }
        }
    }
}
#endif
