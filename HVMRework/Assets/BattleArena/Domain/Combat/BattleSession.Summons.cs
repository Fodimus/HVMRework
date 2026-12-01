using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.Campaign;

namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        const int NightKingSummons = 5182, NightKingSkeleton = 1013;
        int summonSerial;
        bool summonsAdded;

        void RaiseIceSkeletons(BattleFighter caster)
        {
            if (!caster.IsAlive || !caster.TryGetAbility(NightKingSummons, out var ability)) return;
            int level = Math.Max(1, (int)ability.Number("script_args[6]"));
            if (!catalog.TryGetFighter(NightKingSkeleton, out var definition) ||
                !(campaign ?? CampaignCatalog.Load()).TryGetRankStats(NightKingSkeleton, level, out var rank))
                throw new InvalidDataException("Missing Night King's ice skeleton or its rank data.");
            var roster = caster.IsEnemy ? enemies : heroes;
            foreach (var old in roster)
                if (old.Summoner == caster) { old.Health = 0; old.ArenaImpactGeneration = -1; }
            for (int i = 0; i < 2; i++)
            {
                var skeleton = new BattleFighter(catalog, definition, 1000 + ++summonSerial, level, 1, caster.IsEnemy,
                    false, 0, arena?.HealthMultiplier ?? 1, 1, null, rank, CanTargetUltimate, summoner: caster,
                    rulesVersion: arena?.RulesVersion ?? CurrentRulesVersion)
                    { AuraEncounter = this };
                skeleton.ResetForWave(i);
                skeleton.PositionX = caster.PositionX + (caster.IsEnemy ? -1 : 1) * (28 + 18 * i);
                skeleton.PositionY = caster.PositionY + (i == 0 ? -22 : 22);
                roster.Add(skeleton);
                Emit(BattleEventKind.Summoned, caster, skeleton, level, NightKingSummons);
            }
            // Make them addressable after this tick's existing impacts have resolved.
            summonsAdded = true;
        }

        void UpdateSummonRosters(bool endEncounter = false)
        {
            bool changed = PruneSummons(heroes, endEncounter);
            changed |= PruneSummons(enemies, endEncounter);
            if (summonsAdded || changed) RefreshSides();
            summonsAdded = false;
        }

        bool PruneSummons(List<BattleFighter> roster, bool endEncounter)
        {
            bool changed = false;
            for (int i = roster.Count - 1; i >= 0; i--)
            {
                var unit = roster[i];
                if (!unit.IsSummon || (!endEncounter && unit.Summoner.IsAlive && unit.IsAlive)) continue;
                unit.Health = 0;
                // Preserve an airborne ricochet's last contact point if it hit this creature.
                impacts.RemoveAll(p => p.actor == unit || (p.target == unit && p.beam == null));
                Emit(BattleEventKind.Despawned, unit.Summoner, unit, 0, NightKingSummons);
                roster.RemoveAt(i);
                changed = true;
            }
            return changed;
        }

        void WriteSummonState(BinaryWriter writer)
        {
            writer.Write(NightKingSummons);
            writer.Write(summonSerial);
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
            WriteTeam(heroes);
            WriteTeam(enemies);
        }
    }
}
