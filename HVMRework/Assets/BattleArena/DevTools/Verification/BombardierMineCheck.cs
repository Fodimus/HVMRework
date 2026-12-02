#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class BombardierMineCheck
    {
        public static void Run(FighterCatalog catalog)
        {
            var baseMine = BombardierMine.Create(catalog, 1, 1, 9, 10f, 5f);
            Check(baseMine.BaseDamage == 1017f && baseMine.TankBonus == 0f, "initial rank and rank-locked support");
            Check(baseMine.Radius == 200 && baseMine.ProjectileSpeed == 600 && BombardierMine.DelaySeconds == 3,
                "circle, projectile and time from shot");
            Check(baseMine.Contains(7, -3, 127, 157) && !baseMine.Contains(7, -3, 127, 157.01f),
                "circle's inclusive boundary on a Pythagorean diagonal");

            var supported = BombardierMine.Create(catalog, 2, 1, 1, 10, 5);
            Check(supported.RawMagicDamage(2) == 1129.5f && supported.RawMagicDamage(3) == 1017f, "tank-only support");
            var grown = BombardierMine.Create(catalog, 2, 3, 4, 10, 5);
            Check(grown.BaseDamage == 1197f && grown.TankBonus == 472.5f && grown.RawMagicDamage(2) == 1669.5f,
                "independent primary and support skill levels");
            Check(BombardierMine.Create(catalog, 2, 1, 0, 10, 5).TankBonus == 0, "explicitly untrained support");
            Check(BombardierMine.Create(catalog, 2, 1, 1, 0, 0).RawMagicDamage(2) == 1100, "pet attribute inputs");

            if (!catalog.TryGetFighter(BombardierMine.PetId, out var bomber)) throw new InvalidOperationException("Missing Bombardier.");
            void Profile(int level, int rank, float spirit, float ingenuity, float quickness, float damage, float tankBonus)
            {
                var loadout = new CampaignPetLoadout(bomber.UnitId,rank,level,2,0,1,1);
                Check(loadout.Attribute(bomber,"SPIRIT") == spirit && loadout.Attribute(bomber,"INGENUITY") == ingenuity &&
                    loadout.Attribute(bomber,"QUICKNESS") == quickness, "two-star unit and retained equipment at rank "+rank);
                var mine = BombardierMine.Create(catalog,rank,1,1,loadout.Attribute(bomber,"INGENUITY"),loadout.Attribute(bomber,"SPIRIT"));
                Check(Math.Abs(mine.BaseDamage-damage)<.001 && Math.Abs(mine.TankBonus-tankBonus)<.001, "profile mine at rank "+rank);
            }
            Profile(1,1,21,27,15,1045.9f,0);
            Profile(10,2,201,214,202,1363.8f,602.5f);

            if (!catalog.TryGetFighter(1, out var definition)) throw new InvalidOperationException("Missing reference unit.");
            BattleFighter Target(int slot, float hp) => new BattleFighter(catalog, definition, slot, 1, 1, true, false,
                0, 1, 1, null, default, _ => true) { Health = hp };
            var first = Target(2, 300); var tied = Target(1, 300); var dead = Target(0, 0);
            var changedSide = Target(3, 900); changedSide.CharmRemaining = 1;
            var targets = new[] { first, dead, changedSide, tied };
            Check(BombardierMine.SelectTarget(targets) == tied, "alive uncharmed enemy and stable slot tie break");
            first.Health = 301;
            Check(BombardierMine.SelectTarget(targets) == first, "current HP, including resampling at next shot");
            Check(BombardierMine.SelectTarget(new[] { changedSide, dead }) == null, "no eligible target");
        }

        private static void Check(bool result, string label)
        {
            if (!result) throw new InvalidOperationException("Bombardier mine: " + label);
        }
    }
}
#endif
