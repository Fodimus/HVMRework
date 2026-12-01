using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Tables;

namespace BattleArena.Items
{
    [Serializable]
    public sealed class EnchantmentGrade
    {
        public int Quality, GoldPrice;
        public int[] Points, Return;
        public int Capacity => Points.Sum();
        public int Stars(int points)
        {
            int stars = 0;
            foreach (int target in Points)
            {
                if (points < target) break;
                points -= target;
                stars++;
            }
            return stars;
        }
    }

    public sealed class EquipmentEnchantmentCatalog
    {
        [Serializable] sealed class Material { public int Id, Points; }
        [Serializable] sealed class Data { public int OpenLevel; public EnchantmentGrade[] Grades; public Material[] Materials; }
        static EquipmentEnchantmentCatalog instance;
        readonly Dictionary<int,EnchantmentGrade> grades;
        readonly Dictionary<int,int> materials;
        public readonly int OpenLevel;

        EquipmentEnchantmentCatalog(Data d)
        {
            OpenLevel=d.OpenLevel;
            grades=d.Grades.ToDictionary(r=>r.Quality);
            materials=d.Materials.ToDictionary(r=>r.Id, r=>r.Points);
        }

        public static EquipmentEnchantmentCatalog Load()
        {
            if(instance!=null) return instance;
            return instance=new EquipmentEnchantmentCatalog(GameData.Read<Data>("BattleArena/EquipmentEnchanting"));
        }

        public EnchantmentGrade Grade(int quality) => grades.TryGetValue(quality,out var row) ? row : null;
        public int MaterialPoints(int id) => materials.TryGetValue(id,out var value) ? value : 0;
    }
}
