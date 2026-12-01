using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    /// <summary>Post-launch parameters for the Bombardier's mine; all damage values precede mitigation.</summary>
    public sealed class BombardierMine
    {
        public const int PetId = 5110, SkillId = 51101, TankSupportSkillId = 51102;
        // The Russian description times the explosion from launch, not projectile arrival.
        public const float DelaySeconds = 3f;
        private const int TankRole = 2;

        public float Radius { get; }
        public float ProjectileSpeed { get; }
        public float BaseDamage { get; }
        public float TankBonus { get; }

        private BombardierMine(BattleAbility primary, BattleAbility support, float ingenuity, float spirit)
        {
            Radius = primary.Number("aoe_radius");
            ProjectileSpeed = primary.Number("tile_speed_xy");
            BaseDamage = primary.Number("base_value") + primary.Number("plus_mul") * ingenuity;
            if (support != null)
                TankBonus = support.Number("base_value") + support.Number("plus_mul") * spirit;
        }

        public static BombardierMine Create(FighterCatalog catalog, int rank, int primaryLevel,
            int tankSupportLevel, float ingenuity, float spirit)
        {
            if (catalog == null) throw new ArgumentNullException(nameof(catalog));
            if (rank < 1) throw new ArgumentOutOfRangeException(nameof(rank));
            if (primaryLevel < 1) throw new ArgumentOutOfRangeException(nameof(primaryLevel));
            if (tankSupportLevel < 0) throw new ArgumentOutOfRangeException(nameof(tankSupportLevel));
            if (float.IsNaN(ingenuity) || float.IsInfinity(ingenuity) || ingenuity < 0)
                throw new ArgumentOutOfRangeException(nameof(ingenuity));
            if (float.IsNaN(spirit) || float.IsInfinity(spirit) || spirit < 0)
                throw new ArgumentOutOfRangeException(nameof(spirit));
            if (!catalog.TryGetFighter(PetId, out var pet) || pet.AssignedSkills.Count < 2 ||
                pet.AssignedSkills[0].SkillId != SkillId || pet.AssignedSkills[1].SkillId != TankSupportSkillId ||
                !catalog.TryGetSkill(SkillId, out var primary) || !catalog.TryGetSkill(TankSupportSkillId, out var support))
                throw new InvalidOperationException("Не найдены назначения Бомбардира для мины и крупной цели.");
            if (primary.Fields.Number("target_type") != 5 || primary.Fields.Text("aoe_origin") != "target" ||
                primary.Fields.Text("aoe_form") != "circle" || primary.Fields.Number("damage_type") != 2 ||
                support.Fields.Number("damage_type") != 2 || primary.Fields.Text("plus_attr") != "INGENUITY" ||
                support.Fields.Text("plus_attr") != "SPIRIT")
                throw new InvalidOperationException("Схема урона или выбора цели мины изменилась.");

            var primaryAbility = new BattleAbility(primary, pet.AssignedSkills[0], 0, primaryLevel);
            var supportSlot = pet.AssignedSkills[1];
            var supportAbility = tankSupportLevel > 0 && rank >= supportSlot.Fields.Number("unlock")
                ? new BattleAbility(support, supportSlot, 1, tankSupportLevel) : null;
            return new BombardierMine(primaryAbility, supportAbility, ingenuity, spirit);
        }

        public float RawMagicDamage(int targetRole) => BaseDamage + (targetRole == TankRole ? TankBonus : 0f);

        public bool Contains(float centerX, float centerY, float targetX, float targetY)
        {
            float dx = targetX - centerX, dy = targetY - centerY;
            return dx * dx + dy * dy <= Radius * Radius;
        }

        // Campaign targeting uses current HP. The original description gives no tie breaker.
        public static BattleFighter SelectTarget(IReadOnlyList<BattleFighter> enemies, bool targetIsOnRight = true)
        {
            if (enemies == null) throw new ArgumentNullException(nameof(enemies));
            BattleFighter best = null;
            foreach (var enemy in enemies)
            {
                if (enemy == null || !enemy.IsAlive || enemy.CombatEnemySide != targetIsOnRight) continue;
                if (best == null || enemy.Health > best.Health || enemy.Health == best.Health && enemy.Slot < best.Slot)
                    best = enemy;
            }
            return best;
        }
    }
}
