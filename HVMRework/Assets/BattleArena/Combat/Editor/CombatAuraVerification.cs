using System;
using System.Linq;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class CombatAuraVerification
    {
        [MenuItem("Tools/Battle Arena/Verify Mechanical Heart aura")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            BattleSession Encounter(CampaignStage stage, int skill, int sourceLevel = 42, int sourceRank = 7)
            {
                return new BattleSession(catalog, campaign, stage, new[] { 687, 40, 2 },
                    id => id == 687 ? sourceLevel : 100, _ => Array.Empty<int>(), id => id == 687 ? sourceRank : 7,
                    (id, ability) => ability == 6874 ? skill : -1, id => id == 687 ? 3 : 2);
            }

            var lich = Stage(Enemy(117, 42, 100));
            var off = Encounter(lich, 0);
            var learned = Encounter(lich, -1);
            var trained = Encounter(lich, 42);
            Require(Encounter(lich, -1, 40).Heroes[1].AuraMagicResistance == 0, "initial level gate");
            Require(Encounter(lich, 42, sourceRank: 6).Heroes[1].AuraMagicResistance == 0, "rank gate");
            Require(learned.Heroes[0].TryGetAbility(6874, out var aura) && aura.Level == 41 &&
                !learned.Heroes[0].AutomaticAbilities.Any(a => a.SkillId == 6874), "registered passive slot");
            Require(learned.Heroes[0].AuraMagicResistance == 410 && learned.Heroes[1].AuraMagicResistance == 410 &&
                learned.Heroes[2].AuraMagicResistance == 0 && learned.Enemies[0].AuraMagicResistance == 0,
                "own Light heroes, elf and enemy");
            Close(learned.Heroes[1].GetAttribute("MAGIC_RESISTANCE") - off.Heroes[1].GetAttribute("MAGIC_RESISTANCE"), 410);
            Close(trained.Heroes[1].GetAttribute("MAGIC_RESISTANCE") - learned.Heroes[1].GetAttribute("MAGIC_RESISTANCE"), 10);
            float unprotected = FirstLichHit(off), protectedHit = FirstLichHit(learned), trainedHit = FirstLichHit(trained);
            Require(unprotected > protectedHit && protectedHit > trainedHit, "actual magic damage");

            var waves = Encounter(Stage(Enemy(168, 1, 0.001f), Enemy(1, 42, 1)), 42);
            for (int step = 0; step < 1800 && waves.WaveNumber == 1; step++) waves.Tick(1f / 30);
            Require(waves.WaveNumber == 2 && waves.Heroes[1].AuraMagicResistance == 420 &&
                waves.Enemies[0].UnitId == 1 && waves.Enemies[0].AuraMagicResistance == 0, "wave transition and enemy Light hero");

            var assault = Enemy(168, 80, 500);
            assault.DamageMultiplier = 8;
            var mortality = Encounter(Stage(assault), 42);
            for (int step = 0; step < 5400 && mortality.Heroes[0].IsAlive && mortality.Status == BattleStatus.Running; step++)
                mortality.Tick(1f / 30);
            Require(!mortality.Heroes[0].IsAlive && mortality.Heroes[1].IsAlive &&
                mortality.Heroes[1].AuraMagicResistance == 420, "surviving Light ally after source death");

            var left = Party(41);
            var right = Party(42);
            var arena = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, left, right, 6874);
            var replay = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, left, right, 6874);
            Require(arena.Heroes[1].AuraMagicResistance == 410 && arena.Enemies[1].AuraMagicResistance == 420 &&
                arena.Heroes[2].AuraMagicResistance == 0 && arena.Enemies[2].AuraMagicResistance == 0,
                "both rosters have the same heroes at different aura levels");
            for (int tick = 1; tick <= 400; tick++) arena.ArenaBattle.AdvanceArenaTo(tick);
            replay.ArenaBattle.AdvanceArenaTo(400);
            Require(arena.ArenaBattle.ArenaStateHash() == replay.ArenaBattle.ArenaStateHash(), "arena replay");
            Debug.Log($"Mechanical Heart verified: Lich hit without / level 41 / level 42 = {unprotected}/{protectedHit}/{trainedHit}.");
        }

        private static CampaignEnemy Enemy(int id, int level, float hpMultiplier) => new CampaignEnemy
            { UnitId = id, Level = level, Stars = 1, Slot = 1, HealthMultiplier = hpMultiplier, DamageMultiplier = 1 };

        private static CampaignStage Stage(params CampaignEnemy[] enemies) => new CampaignStage
        {
            Id = 1, TimeoutSeconds = 180, EnergyGainMultiplier = 1,
            Waves = enemies.Select((enemy, i) => new CampaignWave { Id = i + 1, Enemies = new[] { enemy } }).ToArray()
        };

        private static ArenaParty Party(int level) => new ArenaParty { Members = new[]
        {
            new ArenaMember { UnitId = 687, Level = 42, Rank = 7, Stars = 3,
                Skills = new[] { new ArenaSkillLevel { SkillId = 6874, Level = level } } },
            new ArenaMember { UnitId = 40, Level = 42, Rank = 7 }, new ArenaMember { UnitId = 2, Level = 42, Rank = 7 }
        } };

        private static float FirstLichHit(BattleSession battle)
        {
            float first = 0;
            battle.EventRaised += e =>
            {
                if (first == 0 && e.Kind == BattleEventKind.Damage && e.SkillId == 10019 && e.Target == battle.Heroes[0])
                    first = e.Amount;
            };
            for (int step = 0; step < 600 && first == 0; step++) battle.Tick(1f / 30);
            Require(first > 0, "Lich did not hit Ferdinand");
            return first;
        }

        private static void Close(float value, float expected) => Require(Math.Abs(value - expected) < .001f, "resistance");

        private static void Require(bool valid, string reason)
        {
            if (!valid) throw new InvalidOperationException("Mechanical Heart verification failed: " + reason);
        }
    }
}
