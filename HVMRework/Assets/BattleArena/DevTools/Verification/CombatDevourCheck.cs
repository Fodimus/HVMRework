#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatDevourCheck
    {
        const int SteelTerror = 573, Devour = 5733;
        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            var targets = new[] { 1, 2, 4, 45 };
            var stage = new CampaignStage
            {
                Id = 1, EnergyGainMultiplier = 1,
                Waves = new[] { new CampaignWave { Id = 1, Enemies = targets.Select((id, index) =>
                    new CampaignEnemy { UnitId = id, Level = 32, Stars = 1, Slot = index + 1,
                        HealthMultiplier = 10, DamageMultiplier = 1 }).ToArray() } }
            };
            var campaign = new BattleSession(catalog, CampaignCatalog.Load(), stage, new[] { SteelTerror, 8 },
                _ => 32, _ => Array.Empty<int>(), _ => 4, (_, skill) => skill == 5732 ? 0 : -1);
            // The ordinary campaign checks the initial skill level and the maximum-health cap.
            Strike(campaign, false, 21, 1000, false);

            var attacker = new ArenaParty { Members = new[] { Member(SteelTerror, 22), Member(8) } };
            var opposition = new ArenaParty { Members = targets.Select(id => Member(id)).ToArray() };
            BattleSession Arena(bool right) => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,
                right ? opposition : attacker, right ? attacker : opposition, 5733, 90, 30);
            var left = Arena(false);
            var replay = Arena(false);
            Strike(left, false, 22, 12000, false);
            Strike(replay, false, 22, 12000, false);
            Require(left.ArenaBattle.ArenaStateHash() == replay.ArenaBattle.ArenaStateHash(), "same-seed combat hash");
            Strike(Arena(true), true, 22, 4500, false);
            Strike(Arena(true), true, 22, 12000, true);
        }

        static ArenaMember Member(int id, int trained = 0) => new ArenaMember
        {
            UnitId = id, Level = 32, Rank = 4, Stars = id == SteelTerror ? 3 : 1,
            Skills = trained == 0 ? Array.Empty<ArenaSkillLevel>() : new[]
            {
                new ArenaSkillLevel { SkillId = 5732, Level = 0 },
                new ArenaSkillLevel { SkillId = Devour, Level = trained }
            }
        };

        static void Strike(BattleSession battle, bool onRight, int level, float missingHp, bool miss)
        {
            var allies = onRight ? battle.Enemies : battle.Heroes;
            var enemies = onRight ? battle.Heroes : battle.Enemies;
            var actor = allies[0];
            Require(actor.TryGetAbility(Devour, out var skill) && actor.UnitId == SteelTerror && skill.Level == level,
                "learned slot");
            foreach (var fighter in allies.Concat(enemies))
            {
                Set(fighter, nameof(fighter.StunRemaining), 60);
                Set(fighter, nameof(fighter.PositionY), 0);
            }
            battle.Tick(8);
            int front = onRight ? -1 : 1;
            Set(actor, nameof(actor.StunRemaining), 0);
            Set(actor, nameof(actor.PositionX), 0);
            Set(allies[1], nameof(actor.PositionX), 60 * front);
            float[] xs = { 40, 120, -150, 330 };
            for (int i = 0; i < enemies.Count; i++) Set(enemies[i], nameof(actor.PositionX), xs[i] * front);
            Set(enemies[0], nameof(actor.Health), 1);
            Require(actor.MaxHealth > missingHp, "fixture has enough health");
            Set(actor, nameof(actor.Health), actor.MaxHealth - missingHp);

            long castTick = -1;
            var hit = new List<BattleFighter>();
            var healed = new List<BattleEvent>();
            float lastDamage=0;
            battle.EventRaised += e =>
            {
                if (e.SkillId != Devour) return;
                if (e.Kind == BattleEventKind.Attack)
                {
                    castTick = battle.ArenaBattle.CurrentTick;
                    Require(e.Actor == actor && e.Target == enemies[0], "caster and initial target");
                    return;
                }
                if (e.Kind != BattleEventKind.Heal && e.Kind != BattleEventKind.Damage) return;
                Require(battle.ArenaBattle.CurrentTick == castTick + 26, "published animation marker");
                if (e.Kind == BattleEventKind.Damage) { hit.Add(e.Target); lastDamage=e.Amount; }
                else
                {
                    Require(e.Target == actor && e.Actor == actor, "self-healing recipient");
                    if (e.IsLifeSteal)
                    {
                        float fraction=global::BattleArena.Combat.LifeStealPart.LifeStealFraction(actor.GetAttribute("VAMPIREV"),skill.Number("vampirev_p"));
                        Require(e.Amount<=Math.Round(lastDamage*fraction),"rating-based heal tracks Devour's actual damage");
                    }
                    healed.Add(e);
                }
            };
            for (int i = 0; i < 60 && castTick < 0; i++) battle.Tick(1f / 30);
            Require(castTick >= 0, "automatic skill cast");
            if (miss)
                foreach (var enemy in enemies) Set(enemy, nameof(actor.PositionX), 360 * front);
            for (int i = 0; i < 27; i++) battle.Tick(1f / 30);
            var expected = miss ? Array.Empty<BattleFighter>() : new[] { enemies[0], enemies[1] };
            Require(hit.SequenceEqual(expected) && healed.Count(e=>!e.IsLifeSteal) == expected.Length, "per-target impacts within forward semicircle");
            float remaining = missingHp;
            foreach (var gain in healed)
            {
                if (!gain.IsLifeSteal)
                    Require(Math.Abs(gain.Amount - Math.Min(remaining,200*level)) < .01f,"published healing and maximum health cap");
                remaining -= gain.Amount;
            }
            Require(Math.Abs(actor.Health - (actor.MaxHealth - remaining)) < .01 && (miss || !enemies[0].IsAlive),
                "final health and killing hit");
        }

        static void Set(BattleFighter target, string property, float value) =>
            typeof(BattleFighter).GetProperty(property).SetValue(target, value);

        static void Require(bool valid, string reason)
        {
            if (!valid) throw new InvalidOperationException("Devour verification failed: " + reason);
        }
    }
}
#endif
