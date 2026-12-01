using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class CombatSkillVerification
    {
        [MenuItem("Tools/Battle Arena/Verify combat skills")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetStage(1, out var stage), "Missing first stage");
            var party = new[] { 1, 2, 45 };
            var first = new BattleSession(catalog, campaign, stage, party);
            Require(first.Heroes.All(h => h.AutomaticAbilities.Count == 0), "Unexpected rank-one automatic ability");
            Require(first.Heroes.Select(h => h.MaxHealth).SequenceEqual(new float[] { 725, 511, 479 }), "Starter HP");
            int waves = 0, finished = 0;
            first.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.WaveStarted) waves++;
                if (e.Kind == BattleEventKind.Finished) finished++;
            };
            for (int i = 0; i < stage.TimeoutSeconds * 30 && first.Status == BattleStatus.Running; i++)
            {
                first.Tick(1f / 30);
                foreach (var hero in first.Heroes) first.TryUseUltimate(hero.UnitId);
            }
            Require(first.Status == BattleStatus.Victory && waves == 3 && finished == 1, "First battle regression");

            // Durable opponents allow every recurring timer and control to run in one wave.
            var encounter = new CampaignStage { Id = 91, TimeoutSeconds = 180, EnergyGainMultiplier = 1,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = Enumerable.Range(1, 4).Select(i =>
                    new CampaignEnemy { UnitId = 168, Level = 1, Stars = 1, Slot = i,
                        HealthMultiplier = 800, DamageMultiplier = 0.01f }).ToArray() } } };
            BattleSession MakeParty(int level, int rank, Func<int, int, int> levels = null) =>
                new BattleSession(catalog, campaign, encounter, party, id => level, id => Array.Empty<int>(), id => rank, levels);
            var green = MakeParty(3, 2, (unit, skill) => skill == 13 || skill == 22 || skill == 452 ? 3 : -1);
            Require(green.Heroes.SelectMany(h => h.AutomaticAbilities.Select(a => a.SkillId)).SequenceEqual(new[] { 13, 22, 452 }),
                "Rank two assignment");
            Require(green.Heroes[0].TryGetAbility(13, out var thunder) && thunder.Number("base_value") == 144 &&
                thunder.Number("script_args[6]") == 3 && thunder.CooldownRemaining == 9, "Thunder slot growth");
            Require(green.Heroes[1].TryGetAbility(22, out var arrow) && arrow.Number("base_value") == 168, "Arrow slot growth");
            Require(green.Heroes[2].TryGetAbility(452, out var priest) && priest.Number("base_value") == 132, "Priestess slot growth");
            Require(MakeParty(20, 4).Heroes[0].AutomaticAbilities.Count == 1 && MakeParty(21, 4).Heroes[0].AutomaticAbilities.Count == 2,
                "Initial level gate");
            Require(MakeParty(62, 12, (unit, skill) => skill == 455 ? 0 : -1).Heroes[2].AutomaticAbilities.All(a => a.SkillId != 455),
                "Unlearned skill should stay disabled");

            var high = MakeParty(62, 12);
            var abilities = high.Heroes.SelectMany(h => h.AutomaticAbilities).ToDictionary(a => a.SkillId);
            var casts = new Dictionary<int, float>();
            var controls = new HashSet<int>();
            bool changedSide = false;
            high.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Attack && abilities.TryGetValue(e.SkillId, out var a))
                {
                    if (casts.TryGetValue(a.SkillId, out float previous))
                        Require(high.ElapsedSeconds - previous + 0.05f >= a.Number("cd"), "Premature recast " + e.SkillId);
                    else
                        Require(high.ElapsedSeconds + 0.05f >= a.Number("init_cd"), "Premature first cast " + e.SkillId);
                    casts[e.SkillId] = high.ElapsedSeconds;
                }
                if (e.Kind == BattleEventKind.Stun || e.Kind == BattleEventKind.Slow ||
                    e.Kind == BattleEventKind.Silence || e.Kind == BattleEventKind.Charm) controls.Add(e.SkillId);
                if (e.Kind == BattleEventKind.Damage && e.Actor.IsEnemy && e.Target.IsEnemy) changedSide = true;
            };
            high.Tick(90);
            Require(casts.Keys.OrderBy(i => i).SequenceEqual(new[] { 12, 13, 22, 23, 452, 453, 455 }), "Missing automatic action");
            Require(new[] { 13, 22, 23, 453, 455 }.All(controls.Contains), "Missing control effect");
            Require(changedSide, "Charmed fighter should target its former allies");
            Debug.Log("Combat skill verification passed: first campaign battle, ranks 2/4/12, slot growth, timers and control effects.");
        }

        private static void Require(bool result, string message)
        {
            if (!result) throw new InvalidOperationException("Combat skill verification failed: " + message);
        }
    }
}
