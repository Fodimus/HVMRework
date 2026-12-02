using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.Campaign;

namespace BattleArena.Combat
{
    internal sealed class SummonsPart
    {

        readonly BattleSession core;
        internal SummonsPart(BattleSession core) => this.core = core;

        internal void RaiseIceSkeletons(BattleFighter caster)
        {
            if (!caster.IsAlive || !caster.TryGetAbility(BattleSession.NightKingSummons, out var ability)) return;
            int level = Math.Max(1, (int)ability.Number("script_args[6]"));
            if (!core.catalog.TryGetFighter(BattleSession.NightKingSkeleton, out var definition) ||
                !(core.campaign ?? CampaignCatalog.Load()).TryGetRankStats(BattleSession.NightKingSkeleton, level, out var rank))
                throw new InvalidDataException("Missing Night King's ice skeleton or its rank data.");
            var roster = caster.IsEnemy ? core.enemies : core.heroes;
            foreach (var old in roster)
                if (old.Summoner == caster) { old.Health = 0; old.ArenaImpactGeneration = -1; }
            for (int i = 0; i < 2; i++)
            {
                var skeleton = new BattleFighter(core.catalog, definition, 1000 + ++core.summonSerial, level, 1, caster.IsEnemy,
                    false, 0, core.arena?.HealthMultiplier ?? 1, 1, null, rank, core.CanTargetUltimate, summoner: caster,
                    rulesVersion: core.arena?.RulesVersion ?? BattleSession.CurrentRulesVersion)
                    { AuraEncounter = core };
                skeleton.ResetForWave(i);
                skeleton.PositionX = caster.PositionX + (caster.IsEnemy ? -1 : 1) * (28 + 18 * i);
                skeleton.PositionY = caster.PositionY + (i == 0 ? -22 : 22);
                roster.Add(skeleton);
                core.Emit(BattleEventKind.Summoned, caster, skeleton, level, BattleSession.NightKingSummons);
            }
            // Make them addressable after this tick's existing impacts have resolved.
            core.summonsAdded = true;
        }

        internal void UpdateSummonRosters(bool endEncounter = false)
        {
            bool changed = PruneSummons(core.heroes, endEncounter);
            changed |= PruneSummons(core.enemies, endEncounter);
            if (core.summonsAdded || changed) core.RefreshSides();
            core.summonsAdded = false;
        }

        internal bool PruneSummons(List<BattleFighter> roster, bool endEncounter)
        {
            bool changed = false;
            for (int i = roster.Count - 1; i >= 0; i--)
            {
                var unit = roster[i];
                if (!unit.IsSummon || (!endEncounter && unit.Summoner.IsAlive && unit.IsAlive)) continue;
                unit.Health = 0;
                // Preserve an airborne ricochet's last contact point if it hit this creature.
                core.impacts.RemoveAll(p => p.actor == unit || (p.target == unit && p.beam == null));
                core.Emit(BattleEventKind.Despawned, unit.Summoner, unit, 0, BattleSession.NightKingSummons);
                roster.RemoveAt(i);
                changed = true;
            }
            return changed;
        }

        internal void WriteSummonState(BinaryWriter writer)
        {
            writer.Write(BattleSession.NightKingSummons);
            writer.Write(core.summonSerial);
            void WriteTeam(List<BattleFighter> side)
            {
                writer.Write(side.Count);
                foreach (var unit in side)
                {
                    if (!unit.IsSummon) continue;
                    writer.Write(unit.Slot);
                    writer.Write(unit.UnitId);
                    writer.Write(unit.Level);
                    writer.Write(unit.Summoner.Slot);
                }
            }
            WriteTeam(core.heroes);
            WriteTeam(core.enemies);
        }
    }
}
