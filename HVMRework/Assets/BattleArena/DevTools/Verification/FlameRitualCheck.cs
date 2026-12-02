#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class FlameRitualCheck
    {
        private sealed class Trial
        {
            internal BattleFighter Flame;
            internal readonly List<float> Bonuses = new List<float>();
            internal readonly HashSet<int> HitSlots = new HashSet<int>();
            internal long CastTick, ReleaseTick;
            internal float CastEnergy;
        }

        private static void Require(bool ok, string detail)
        {
            if (!ok) throw new InvalidOperationException("Flame ritual: " + detail);
        }

        private static ArenaParty Party(params ArenaMember[] members) => new ArenaParty { Members = members };
        private static ArenaMember Hero(int id) => new ArenaMember { UnitId = id, Level = 50 };

        private static Trial Arena(int action, int level = 41, int rank = 7, int rules = 22,
            bool right = false, int initialEnergy = 0, bool cancel = false)
        {
            var caster = Hero(3);
            caster.Rank = rank;
            caster.Skills = new[] { new ArenaSkillLevel { SkillId = 34, Level = level } };
            var attackers = Party(caster, Hero(45));
            var defenders = Party(Hero(1), Hero(2), Hero(29));
            var fight = global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), right ? defenders : attackers,
                right ? attackers : defenders, 42, healthMultiplier: 8, rulesVersion: rules);
            var flame = (right ? fight.Enemies : fight.Heroes)[0];
            foreach (var fighter in fight.Heroes.Concat(fight.Enemies))
            {
                fighter.CastTime = 90;
                fighter.PositionY = 0;
                fighter.PositionX = fighter.IsEnemy ? 50 + fighter.Slot : -50 - fighter.Slot;
            }
            flame.Energy = action == 30 ? flame.MaxEnergy : initialEnergy;
            flame.CastTime = flame.GlobalTimer = 0;
            flame.AttackTimer = action == 31 ? 0 : 90;
            foreach (var ability in flame.AutomaticAbilities)
                ability.CooldownRemaining = ability.SkillId == action ? 0 : 90;
            var trial = new Trial { Flame = flame };
            fight.EventRaised += e =>
            {
                if (e.Actor != flame) return;
                if (e.SkillId == action)
                {
                    if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate)
                    {
                        Require(trial.CastTick == 0, "expected a single cast");
                        trial.CastTick = fight.ArenaBattle.CurrentTick;
                        trial.CastEnergy = flame.Energy;
                    }
                    else if (e.Kind == BattleEventKind.Damage && e.Amount > 0)
                        trial.HitSlots.Add(e.Target.Slot);
                }
                if (e.Kind != BattleEventKind.Energy || e.SkillId != 34) return;
                Require(e.Target == flame && e.Amount > 0, "energy recipient or amount");
                trial.Bonuses.Add(e.Amount);
                trial.ReleaseTick = fight.ArenaBattle.CurrentTick;
            };
            if (action == 30) Require(fight.ArenaBattle.QueueArenaUltimate(1, right ? 1 : 0, 3), "manual input");
            fight.ArenaBattle.AdvanceArenaTo(1);
            if (cancel) flame.Health = 0;
            fight.ArenaBattle.AdvanceArenaTo(75);
            Require(trial.CastTick == 1, "attack did not start");
            return trial;
        }

        public static string Run()
        {
            var basic = Arena(31);
            Require(basic.CastEnergy == 110 && basic.Bonuses.SequenceEqual(new[] { 20.5f }) &&
                basic.Flame.Energy == 130.5f && basic.ReleaseTick > basic.CastTick, "basic attack energy and release");
            var area = Arena(32, level: 42, right: true);
            Require(area.CastEnergy == 120 && area.HitSlots.Count == 3 &&
                area.Bonuses.SequenceEqual(new[] { 21f }) && area.Flame.Energy == 141, "one payment for three targets");
            var ultimate = Arena(30);
            Require(ultimate.CastEnergy == 0 && ultimate.HitSlots.Count > 0 &&
                ultimate.Bonuses.SequenceEqual(new[] { 20.5f }) && ultimate.Flame.Energy == 20.5f, "manual ultimate");
            int max = (int)basic.Flame.MaxEnergy;
            var capped = Arena(31, initialEnergy: max - 115);
            Require(capped.Bonuses.SequenceEqual(new[] { 5f }) && capped.Flame.Energy == max, "actual headroom");
            Require(Arena(31, initialEnergy: max).Bonuses.Count == 0, "full energy");
            foreach (var inactive in new[] { Arena(31, rules: 21), Arena(31, rank: 6),
                Arena(31, level: 0), Arena(31, level: 40) })
                Require(inactive.Bonuses.Count == 0 && inactive.Flame.Energy == 110, "historical or locked skill");
            Require(Arena(31, cancel: true).Bonuses.Count == 0, "death before release");

            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetStage(107, out var stage), "campaign stage 107");
            var encounter = new BattleSession(FighterCatalog.Load(), campaign, stage, new[] { 1, 3, 45 },
                heroLevelById: _ => 50, heroRankById: _ => 7, heroSkillLevelById: (_, id) => id == 34 ? 41 : -1);
            long firstTick = 0;
            encounter.EventRaised += e =>
            {
                if (firstTick != 0 || e.Kind != BattleEventKind.Energy || e.SkillId != 34) return;
                Require(e.Actor == encounter.Heroes[1] && e.Target == e.Actor && Math.Abs(e.Amount - 20.5f) < .0001f,
                    $"campaign energy {e.Actor.UnitId}: {e.Amount}");
                firstTick = encounter.ArenaBattle.CurrentTick;
            };
            for (int i = 0; i < 600 && firstTick == 0 && encounter.Status == BattleStatus.Running; i++)
                encounter.Tick(1f / BattleSession.ArenaTicksPerSecond);
            Require(firstTick > 0, "natural campaign attack");
            return $"FLAME_RITUAL campaign107={firstTick} basic31={basic.CastEnergy}+{basic.Bonuses[0]} " +
                $"area32={area.CastEnergy}+{area.Bonuses[0]} targets={area.HitSlots.Count} ultimate30={ultimate.Flame.Energy} " +
                $"cap={capped.Bonuses[0]} v21=110";
        }
    }
}
#endif
