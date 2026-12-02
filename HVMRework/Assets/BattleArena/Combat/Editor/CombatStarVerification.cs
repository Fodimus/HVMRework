using System;
using BattleArena.Campaign;
using UnityEditor;
using UnityEngine;

namespace BattleArena.Combat.Editor
{
    public static class CombatStarVerification
    {
        [MenuItem("Tools/Battle Arena/Verify star growth in combat")]
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            var targets = new[] { Enemy(19, 1, 1), Enemy(19, 2, 2), Enemy(168, 1, 3), Enemy(168, 2, 4) };
            var stage = new CampaignStage { Id = 1, EnergyGainMultiplier = 1, TimeoutSeconds = 90,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = targets } } };
            var ids = new[] { 4, 2 };

            BattleSession Campaign(int stars, int level = 10, int rank = 2, bool arrowEquipped = false)
            {
                return new BattleSession(catalog, campaign, stage, ids, id => level,
                    id => id == 2 && arrowEquipped ? new[] { 119 } : Array.Empty<int>(),
                    id => rank, (id, skill) => skill == 40 ? 4 : -1, id => stars);
            }

            var one = Campaign(1);
            var two = Campaign(2);
            var arena = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(1), Party(2), 1);
            foreach (var side in new[] { one.Heroes, arena.Heroes })
            {
                CheckHero(side[0], 43.7f, 25.8f, 54.3f, 956, 85.22f, 130.32f, 7.739f, 5.43f);
                CheckHero(side[1], 43.1f, 62.1f, 40.6f, 943, 104.04f, 97.44f, 9.653f, 4.06f);
            }
            foreach (var side in new[] { two.Heroes, arena.Enemies })
            {
                CheckHero(side[0], 52.7f, 33.8f, 66.8f, 1118, 100.92f, 160.32f, 9.729f, 6.68f);
                CheckHero(side[1], 53.1f, 74.1f, 50.1f, 1123, 120.84f, 120.24f, 12.113f, 5.01f);
            }

            // The unequipped one-star level-2 Arrow has 511 HP in the original character card.
            Close(Campaign(1, 2, 1).Heroes[1].MaxHealth, 511, "Arrow level-two card");
            // Item 119 in the first green slot grants 3 STR, 6 AGI, 3 INT and 3 physical damage.
            CheckHero(Campaign(2, arrowEquipped: true).Heroes[1], 56.1f, 80.1f, 53.1f,
                1177, 132.24f, 127.44f, 13.043f, 5.31f);
            foreach (var raven in new[] { one.Heroes[0], two.Heroes[0], arena.Heroes[0], arena.Enemies[0] })
                if (!raven.TryGetAbility(40, out var ability) || ability.Level != 4)
                    throw new InvalidOperationException("Evolution changed the trained level of Raven's ultimate.");

            // Level 11 uses the second E.* row exactly. Hero 19 has star growth; monster 168 has zeroes.
            CheckHero(one.Enemies[0], 62.6f, 39.4f, 33.4f, 1299, 110.96f, 80.16f, 14.702f, 3.34f);
            CheckHero(one.Enemies[1], 78.55f, 48.75f, 42.2f, 1586, 130.65f, 101.28f, 17.8425f, 4.22f);
            foreach (var skeleton in new[] { one.Enemies[2], one.Enemies[3] })
                CheckHero(skeleton, 0, 0, 0, 651, 53.31467f, 111.744f, 9.837444f, 3.88f);

            float before = FirstRavenHit(one, one.Heroes[0]);
            float after = FirstRavenHit(two, two.Heroes[0]);
            var baseline = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(1), Party(1), 1);
            float arenaBefore = FirstRavenHit(baseline, baseline.Enemies[0]);
            float arenaAfter = FirstRavenHit(arena, arena.Enemies[0]);
            if (after <= before || arenaAfter <= arenaBefore)
                throw new InvalidOperationException("Evolution did not increase Raven's basic hit.");
            var training = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(1), Party(2), 1, healthMultiplier: 2);
            Close(training.Heroes[0].MaxHealth, 1911, "one-star training HP");
            Close(training.Enemies[0].MaxHealth, 2235, "two-star training HP");
            Debug.Log($"Combat star growth verified. Raven's basic hit at one/two stars: " +
                $"campaign {before}/{after}, arena (right side) {arenaBefore}/{arenaAfter}.");
        }

        private static ArenaParty Party(int stars) => new ArenaParty { Members = new[]
        {
            new ArenaMember { UnitId = 4, Level = 10, Rank = 2, Stars = stars,
                Skills = new[] { new ArenaSkillLevel { SkillId = 40, Level = 4 } } },
            new ArenaMember { UnitId = 2, Level = 10, Rank = 2, Stars = stars }
        } };

        private static CampaignEnemy Enemy(int id, int stars, int slot) => new CampaignEnemy
        {
            UnitId = id, Level = 11, Stars = stars, Slot = slot, HealthMultiplier = 1, DamageMultiplier = 1
        };

        private static float FirstRavenHit(BattleSession battle, BattleFighter raven)
        {
            float damage = 0;
            battle.EventRaised += e =>
            {
                if (damage == 0 && e.Kind == BattleEventKind.Damage && e.Actor == raven && e.SkillId == 41)
                    damage = e.Amount;
            };
            for (int tick = 0; damage == 0 && tick < 600 && battle.Status == BattleStatus.Running; tick++)
                battle.Tick(1f / 30);
            if (damage <= 0) throw new InvalidOperationException("Raven did not land a basic hit.");
            return damage;
        }

        private static void CheckHero(BattleFighter fighter, float strength, float agility, float intelligence,
            float hp, float attack, float magic, float armor, float resistance)
        {
            Close(fighter.GetAttribute("STRENGTH"), strength, "strength");
            Close(fighter.GetAttribute("AGILITY"), agility, "agility");
            Close(fighter.GetAttribute("INTELLIGENCE"), intelligence, "intelligence");
            Close(fighter.MaxHealth, hp, "HP");
            Close(fighter.GetAttribute("PHYSICAL_DAMAGE"), attack, "attack");
            Close(fighter.GetAttribute("MAGIC_STRENGTH"), magic, "magic");
            Close(fighter.GetAttribute("PHYSICAL_ARMOR"), armor, "armor");
            Close(fighter.GetAttribute("MAGIC_RESISTANCE"), resistance, "resistance");
        }

        private static void Close(float actual, float expected, string field)
        {
            if (!(Math.Abs(actual - expected) < 0.001f))
                throw new InvalidOperationException($"Star verification: {field}, expected {expected}, got {actual}.");
        }
    }
}
