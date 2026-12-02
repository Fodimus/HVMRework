#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Portals;

namespace BattleArena.Verification
{
    public static class IslandFinalTierCheck
    {
        public static string Run()
        {
            var fighters = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            int[] mixed = { 1, 2, 45, 4, 39 };
            int[] casters = { 39, 535, 672, 685, 688 };
            int[] melee = { 593, 604, 39, 585, 508 };
            return string.Join("\n", new[] {
                Fight(fighters, campaign, 103001, mixed, 13, 2, 109588, 0, 1, 1, 0, 0),
                Fight(fighters, campaign, 103002, mixed, 10, 5, 74147, 800, 1.2f, 1, 0, 0),
                Fight(fighters, campaign, 101003, casters, 44, 2, 249209, 0, 1.2f, 2.5f, 1, 0),
                Fight(fighters, campaign, 101004, melee, 121, 1, 40447, 0, 1, 1, 2, 0),
                Fight(fighters, campaign, 101005, casters, 19, 3, 79574, 200, 1.2f, 1, 0, -1500)
            });
        }

        // Deliberately strong fixture within the published levels. Every opponent and all three waves come from the island.
        static string Fight(FighterCatalog fighters, CampaignCatalog campaign, int id, int[] party, int bossId,
            int slot, int bossHealth, int startingEnergy, float size, float physical, int immunity, int supply)
        {
            var stage = IslandBattleCatalog.GetStage(id);
            void Check(bool ok, string message)
            {
                if (!ok) throw new InvalidOperationException($"Остров {id}: {message}");
            }
            Check(stage.Level == 102 && stage.Waves.Length == 3, "требуется полная последняя ступень");
            var battle = new BattleSession(fighters, campaign, stage, party, _ => 351, null, _ => 23,
                (hero, skill) => fighters.TryGetFighter(hero, out var definition) && skill != definition.BasicSkillId ? 351 : -1,
                _ => 15) { AutoPartyUltimates = true };
            int waves = 0, damage = 0, blocked = 0, poison = 0;
            battle.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.WaveStarted)
                {
                    waves++;
                    var wave = stage.Waves[waves - 1];
                    Check(battle.WaveNumber == waves && wave.Enemies.Length == battle.Enemies.Count, "порядок волн и размер строя");
                    Check(wave.TrialImmuneDamageType == immunity && wave.TrialHealthSupply == supply, "эффект волны");
                    for (int i = 0; i < wave.Enemies.Length; i++)
                    {
                        var entry = wave.Enemies[i];
                        var actor = battle.Enemies[i];
                        Check(actor.UnitId == entry.UnitId && actor.Level == entry.Level && actor.Slot == i + 1 &&
                              actor.IsBoss == entry.IsBoss && actor.Energy == entry.StartingEnergy &&
                              actor.VisualScale == entry.VisualScale && actor.PhysicalDamageMultiplier == entry.DamageMultiplier &&
                              actor.Health == actor.MaxHealth && actor.PositionY == (i % 2 == 0 ? -28 : 28), "стартовое построение");
                    }
                    if (waves == 3)
                    {
                        var boss = battle.Enemies.Single(f => f.IsBoss);
                        Check(boss.UnitId == bossId && boss.Slot == slot && boss.MaxHealth == bossHealth &&
                              boss.Energy == startingEnergy && boss.VisualScale == size &&
                              boss.PhysicalDamageMultiplier == physical, "параметры финального босса");
                    }
                }
                if (e.Kind == BattleEventKind.Damage && e.Actor == null)
                {
                    Check(supply < 0 && !e.Target.IsEnemy && e.Amount > 0 && e.Amount <= -supply, "тик яда");
                    poison++;
                }
                if (e.Actor == null || e.Target == null || !e.Target.IsEnemy ||
                    !fighters.TryGetSkill(e.SkillId, out var resolved)) return;
                bool immune = immunity > 0 && (int)resolved.Fields.Number("damage_type") == immunity;
                if (e.Kind == BattleEventKind.Absorb && immune) blocked++;
                if (e.Kind == BattleEventKind.Damage && e.Amount > 0)
                {
                    Check(!immune, "запрещённый тип преодолел иммунитет");
                    damage++;
                }
            };
            const int maxSeconds = 600;
            for (int t = 0; t < maxSeconds * BattleSession.ArenaTicksPerSecond && battle.Status == BattleStatus.Running; t++)
                battle.Tick(1f / BattleSession.ArenaTicksPerSecond);
            Check(waves == 3 && battle.Status == BattleStatus.Victory && damage > 0, "бой не завершился победой на трёх волнах");
            Check((blocked > 0) == (immunity != 0) && (poison > 0) == (supply < 0), "боевые события острова");
            return $"{id}: победа, тик {battle.ArenaBattle.CurrentTick}, урон {damage}, поглощения {blocked}, яд {poison}";
        }
    }
}
#endif
