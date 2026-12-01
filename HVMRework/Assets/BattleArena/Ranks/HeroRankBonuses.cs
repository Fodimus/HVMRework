using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Ranks
{
    // The original ranks table has different columns for heroes and scaled enemies.
    // Each hero row contains the complete permanent bonus at that rank.
    public readonly struct HeroRankBonuses
    {
        [Serializable]
        private sealed class HeroRows
        {
            public int UnitId;
            public float[] Values;
        }

        [Serializable]
        private sealed class Content
        {
            public string[] Keys;
            public HeroRows[] Heroes;
        }

        private sealed class Catalog
        {
            public readonly Dictionary<string, int> Columns = new Dictionary<string, int>(StringComparer.Ordinal);
            public readonly Dictionary<int, float[]> Rows = new Dictionary<int, float[]>();

            public Catalog()
            {
                var asset = Resources.Load<TextAsset>("BattleArena/HeroRankBonuses");
                if (asset == null) throw new InvalidOperationException("Не найдена таблица постоянных бонусов ранга.");
                var data = JsonUtility.FromJson<Content>(asset.text);
                foreach (string key in data.Keys) Columns.Add(key, Columns.Count);
                foreach (var hero in data.Heroes) Rows.Add(hero.UnitId, hero.Values);
            }
        }

        private static Catalog catalog;
        private readonly float[] values;
        private readonly int offset;

        private HeroRankBonuses(float[] values, int offset)
        {
            this.values = values;
            this.offset = offset;
        }

        public static HeroRankBonuses For(int unitId, int rank)
        {
            if (catalog == null) catalog = new Catalog();
            if (!catalog.Rows.TryGetValue(unitId, out var rows) || rank < 1 || rank > rows.Length / catalog.Columns.Count)
                throw new ArgumentOutOfRangeException(nameof(rank), $"Не найден ранг {rank} героя №{unitId}.");
            return new HeroRankBonuses(rows, (rank - 1) * catalog.Columns.Count);
        }

        public float Get(string nativeKey)
        {
            return values != null && nativeKey != null && catalog.Columns.TryGetValue(nativeKey, out int column)
                ? values[offset + column] : 0;
        }
    }
}
