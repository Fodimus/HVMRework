using System;
using System.Collections.Generic;
using UnityEngine;

namespace BattleArena.Combat
{
    public enum BattleStatus { Running, Victory, Defeat, Draw }
    internal enum ResourceEffect { None, Recovery, WaveRecovery, LifeSteal }
    public enum BattleEventKind { Attack, Ultimate, Damage, Heal, Stun, Death, WaveStarted, Finished, Slow, Silence, Charm, Shield, Absorb, Exchange, Energy, Summoned, Despawned, ProjectileLaunched, Knockback, PeriodicDamage, PetMineArmed, PetMineExploded, PetVolleyLaunched, PetVolleyImpact, PetPulse, Miss, BatContact, SingleLinkContact, Haste }

    public readonly struct BattleEvent
    {
        public BattleEventKind Kind { get; }
        public BattleFighter Actor { get; }
        public BattleFighter Target { get; }
        public BattleFighter BeamOrigin { get; }
        public BattleProjectile Projectile { get; }
        public float Amount { get; }
        public int SkillId { get; }
        public bool IsPeriodic { get; }
        public bool IsCritical { get; }
        public UltimateDamageBreakdown UltimateModifier { get; }
        public int VolleyShotNumber { get; }
        private readonly ResourceEffect resourceEffect;
        public bool IsRecovery => resourceEffect == ResourceEffect.Recovery || IsWaveRecovery;
        public bool IsWaveRecovery => resourceEffect == ResourceEffect.WaveRecovery;
        public bool IsLifeSteal => resourceEffect == ResourceEffect.LifeSteal;

        internal BattleEvent(BattleEventKind kind, BattleFighter actor, BattleFighter target, float amount, int skillId,
            BattleFighter beamOrigin = null, BattleProjectile projectile = null, bool isPeriodic = false, bool isCritical = false,
            ResourceEffect resourceEffect = ResourceEffect.None, UltimateDamageBreakdown ultimateModifier = null, int volleyShotNumber = 0)
        {
            Kind = kind;
            Actor = actor;
            Target = target;
            BeamOrigin = beamOrigin;
            Projectile = projectile;
            Amount = amount;
            SkillId = skillId;
            IsPeriodic = isPeriodic;
            IsCritical = isCritical;
            this.resourceEffect = resourceEffect;
            UltimateModifier = ultimateModifier;
            VolleyShotNumber = volleyShotNumber;
        }
    }

    internal static class CombatFields
    {
        internal static float Number(this TableFields fields, string key, float fallback = 0)
        {
            return fields.TryGetNumber(key, out var value) ? (float)value : fallback;
        }

        internal static string Text(this TableFields fields, string key)
        {
            return fields.TryGetText(key, out var value) ? value : string.Empty;
        }

        internal static bool Flag(this TableFields fields, string key)
        {
            foreach (var flag in fields.Flags)
                if (flag.key == key) return flag.value;
            return false;
        }
    }

    [Serializable]
    internal sealed class ImpactClip
    {
        public string name;
        public float duration;
        public float[] times;
    }

    [Serializable]
    internal sealed class RigTimings
    {
        public string name;
        public ImpactClip[] clips;
    }

    [Serializable]
    internal sealed class BattleTimings
    {
        public RigTimings[] rigs;
        private static Dictionary<string, Dictionary<string, ImpactClip>> byRig;

        internal static ImpactClip Find(string rig, string action)
        {
            if (byRig == null)
            {
                var asset = Resources.Load<TextAsset>("BattleArena/CombatTimings");
                if (asset == null) throw new InvalidOperationException("Missing imported CombatTimings.");
                var source = JsonUtility.FromJson<BattleTimings>(asset.text);
                byRig = new Dictionary<string, Dictionary<string, ImpactClip>>(StringComparer.Ordinal);
                foreach (var item in source.rigs)
                {
                    var clips = new Dictionary<string, ImpactClip>(StringComparer.Ordinal);
                    foreach (var clip in item.clips) clips.Add(clip.name, clip);
                    byRig.Add(item.name, clips);
                }
            }
            return byRig.TryGetValue(rig, out var entries) && entries.TryGetValue(action, out var match) ? match : null;
        }
    }
}
