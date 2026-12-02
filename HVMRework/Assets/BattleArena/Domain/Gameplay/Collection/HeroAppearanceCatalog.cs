using System;
using System.Collections.Generic;
using BattleArena.Tables;
namespace BattleArena.Collection
{
    [Serializable]
    public sealed class HeroAppearance
    {
        public string key;
        public int family, number, offset, length;
        public bool hasRig;
        public bool IsBase => family == 0;
        public string FamilyName => family switch
        {
            1 => "Редкий", 2 => "Героический", 3 => "Эпический", _ => "Базовый"
        };
        public string DisplayName => IsBase ? "Базовый облик" : $"{FamilyName} облик {number}";
    }

    [Serializable]
    public sealed class HeroAppearanceSet
    {
        public int unitId;
        public string baseKey;
        public HeroAppearance[] variants;
        [NonSerialized] public HeroAppearance Base;
        public int Count => 1 + variants.Length;
        public HeroAppearance At(int index) => index == 0 ? Base : variants[index-1];
    }

    public sealed class HeroAppearanceCatalog
    {
        [Serializable] sealed class Data { public HeroAppearanceSet[] heroes; }
        [Serializable] sealed class MotionData { public HeroAppearanceMotion[] clips; }
        static HeroAppearanceCatalog cached;
        readonly Dictionary<int, HeroAppearanceSet> heroes = new();
        readonly Dictionary<string,HeroAppearanceMotion> animations = new(StringComparer.Ordinal);

        public static HeroAppearanceCatalog Load() => cached ??= new HeroAppearanceCatalog();
        HeroAppearanceCatalog()
        {
            foreach (var set in GameData.Read<Data>("BattleArena/HeroAppearances/Catalog").heroes)
            {
                set.Base = new HeroAppearance { key=set.baseKey, hasRig=true };
                heroes.Add(set.unitId,set);
            }
            var motions = GameData.ReadOptional<MotionData>("BattleArena/Presentation/AppearanceMotion/Clips");
            if (motions != null)
                foreach (var clip in motions.clips)
                    animations.Add(clip.key,clip);
            var wardrobe=GameData.ReadOptional<MotionData>("BattleArena/Presentation/WardrobeMotion/Clips");
            if (wardrobe != null)
                foreach (var clip in wardrobe.clips)
                    animations.Add(clip.key,clip);
        }

        public bool TryGetHero(int id,out HeroAppearanceSet set) => heroes.TryGetValue(id,out set);
        public bool TryGetMotion(string key,out HeroAppearanceMotion motion) => animations.TryGetValue(key,out motion);
    }

    [Serializable]
    public sealed class HeroAppearanceMotion
    {
        public string key, asset;
        public int frames, columns, rows, packet, offset, length;
        public float duration, sideToHeight, footX, footY;
    }
}
