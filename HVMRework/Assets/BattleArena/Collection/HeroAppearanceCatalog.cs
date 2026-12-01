using System;
using System.Collections.Generic;
using UnityEngine;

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
        Texture2D ravenDefaultPortrait;

        public static HeroAppearanceCatalog Load() => cached ??= new HeroAppearanceCatalog();
        HeroAppearanceCatalog()
        {
            var catalog = Resources.Load<TextAsset>("BattleArena/HeroAppearances/Catalog");
            foreach (var set in JsonUtility.FromJson<Data>(catalog.text).heroes)
            {
                set.Base = new HeroAppearance { key=set.baseKey, hasRig=true };
                heroes.Add(set.unitId,set);
            }
            var motions = Resources.Load<TextAsset>("BattleArena/Presentation/AppearanceMotion/Clips");
            if (motions)
                foreach (var clip in JsonUtility.FromJson<MotionData>(motions.text).clips)
                    animations.Add(clip.key,clip);
            var wardrobe=Resources.Load<TextAsset>("BattleArena/Presentation/WardrobeMotion/Clips");
            if (wardrobe)
                foreach (var clip in JsonUtility.FromJson<MotionData>(wardrobe.text).clips)
                    animations.Add(clip.key,clip);
        }

        public bool TryGetHero(int id,out HeroAppearanceSet set) => heroes.TryGetValue(id,out set);
        public bool TryGetMotion(string key,out HeroAppearanceMotion motion) => animations.TryGetValue(key,out motion);

        public Texture2D LoadDefaultPortrait(int unitId)
        {
            // Both the recruitment cell and the episode 5 squad show this appearance before a wardrobe choice.
            if(unitId!=4) return null;
            if(!ravenDefaultPortrait)
                ravenDefaultPortrait=Resources.Load<Texture2D>("BattleArena/Presentation/Dungeon/HeroRaven_rare_1");
            return ravenDefaultPortrait;
        }

        public Texture2D LoadEquippedPortrait(int unitId,string key)
        {
            if (unitId is 1 or 2 or 45 && TryGetHero(unitId,out var set) && key==set.baseKey+"_rare_1")
                return Resources.Load<Texture2D>("BattleArena/HeroEquippedLooks/"+key);
            return FighterCatalog.Load().TryGetFighter(unitId,out var fighter)?fighter.LoadPortrait():null;
        }
    }

    [Serializable]
    public sealed class HeroAppearanceMotion
    {
        public string key, asset;
        public int frames, columns, rows, packet, offset, length;
        public float duration, sideToHeight, footX, footY;
    }
}
