using System;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class CombatPassiveVerification
    {
        [MenuItem("Tools/Battle Arena/Verify personal passive skills")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            var stage = new CampaignStage { Id = 1, EnergyGainMultiplier = 1.5f, TimeoutSeconds = 180,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = new[] { new CampaignEnemy {
                    UnitId = 168, Level = 1, Stars = 1, Slot = 1, HealthMultiplier = 1000, DamageMultiplier = 1 } } } } };
            BattleSession Party(int[] ids, int level, int rank, int selected, int trained)
            {
                return new BattleSession(catalog, campaign, stage, ids, id => level,
                    id => id == 1 ? new[] { 102 } : Array.Empty<int>(), id => rank,
                    (id, skill) => skill == selected ? trained : skill == 10 || skill == 40 ? 1 : 0);
            }

            var thunderOff = Party(new[] { 1 }, 42, 7, 14, 0).Heroes[0];
            var thunder41 = Party(new[] { 1 }, 42, 7, 14, -1).Heroes[0];
            var thunder42 = Party(new[] { 1 }, 42, 7, 14, 42).Heroes[0];
            Require(Party(new[] { 1 }, 42, 6, 14, 42).Heroes[0].GetPersonalPassiveBonus("STRENGTH") == 0, "rank gate");
            Require(Party(new[] { 1 }, 40, 7, 14, -1).Heroes[0].GetPersonalPassiveBonus("STRENGTH") == 0, "initial level gate");
            Require(thunder41.TryGetAbility(14, out var light) && light.Level == 41 && light.Number("base_value") == 123,
                "Thunder's default skill level and growth");
            Close(thunder41.GetAttribute("STRENGTH") - thunderOff.GetAttribute("STRENGTH"), 123, "strength");
            Close(thunder41.MaxHealth - thunderOff.MaxHealth, 2214, "derived HP");
            Close(thunder41.GetAttribute("PHYSICAL_DAMAGE") - thunderOff.GetAttribute("PHYSICAL_DAMAGE"), 123, "primary attack");
            Close(thunder42.GetAttribute("STRENGTH") - thunder41.GetAttribute("STRENGTH"), 3, "trained strength");
            Close(thunder42.MaxHealth - thunder41.MaxHealth, 54, "trained HP");
            Close(thunder42.GetAttribute("PHYSICAL_ARMOR") - thunder41.GetAttribute("PHYSICAL_ARMOR"), 0.45f, "trained armor");

            var without = Party(new[] { 4, 1 }, 42, 7, 44, 0);
            var with = Party(new[] { 4, 1 }, 42, 7, 44, 41);
            var leveled = Party(new[] { 4, 1 }, 42, 7, 44, 42);
            Close(with.Heroes[0].GetAttribute("MAGIC_STRENGTH") - without.Heroes[0].GetAttribute("MAGIC_STRENGTH"), 492, "Raven magic");
            Close(leveled.Heroes[0].GetAttribute("MAGIC_STRENGTH") - with.Heroes[0].GetAttribute("MAGIC_STRENGTH"), 12, "trained Raven magic");
            Close(with.Heroes[1].GetAttribute("MAGIC_STRENGTH"), without.Heroes[1].GetAttribute("MAGIC_STRENGTH"), "personal effect on ally");
            float baseHit = RavenHit(without), skilled = RavenHit(with), trained = RavenHit(leveled);
            Require(baseHit > 0 && skilled > baseHit && trained > skilled, "Raven magic must affect an actual normal ultimate cast");

            int skills = 0, heroes = 0;
            foreach (var definition in catalog.Fighters.Where(f => f.UnitType == 1))
            {
                var battle = new BattleSession(catalog, campaign, stage, new[] { definition.UnitId }, id => 100,
                    id => Array.Empty<int>(), id => 12);
                var fighter = battle.Heroes[0];
                int personal = definition.AssignedSkills.Count(s => fighter.TryGetAbility(s.SkillId, out var ability) &&
                    ability.Skill.Fields.TryGetNumber("active_type", out double type) && type == 2);
                skills += personal;
                if (personal > 0) heroes++;
                foreach (var slot in definition.AssignedSkills.Where(s=>s.SkillId is 15 or 5465 or 5625 or 6224))
                {
                    var only=Party(new[]{definition.UnitId},100,12,slot.SkillId,-1).Heroes[0];
                    Require(definition.UnitFields.Numbers.All(n=>only.GetPersonalPassiveBonus(n.key)==0),
                        "aura, summon or conditional skill was added as personal");
                }
            }
            var cat = Party(new[]{550},100,12,5505,-1).Heroes[0];
            Require(cat.TryGetAbility(5505,out var support) &&
                cat.GetPersonalPassiveBonus("PHYSICAL_DAMAGE")==support.Number("base_value"),
                "5505 grants the published base bonus before any triple-shot kill");
            Require(skills == 86, "published personal skill coverage: "+skills);
            Debug.Log($"Personal passive verification passed: {skills} skills, {heroes} heroes. Raven ultimate first damage without/41/42: {baseHit}/{skilled}/{trained}.");
        }

        private static float RavenHit(BattleSession battle)
        {
            float first = 0;
            battle.EventRaised += e =>
            {
                if (first == 0 && e.Actor == battle.Heroes[0] && e.Kind == BattleEventKind.Damage && e.SkillId == 40)
                    first = e.Amount;
            };
            for (int tick = 0; tick < 3600 && !battle.Heroes[0].CanUseUltimate && battle.Status == BattleStatus.Running; tick++)
                battle.Tick(1f / 30);
            Require(battle.TryUseUltimate(4), "Raven could not use ultimate");
            battle.Tick(5);
            return first;
        }

        private static void Close(float actual, float expected, string field) => Require(Math.Abs(actual - expected) < 0.01f, field);

        private static void Require(bool condition, string message)
        {
            if (!condition) throw new InvalidOperationException("Personal passive verification failed: " + message);
        }
    }
}
