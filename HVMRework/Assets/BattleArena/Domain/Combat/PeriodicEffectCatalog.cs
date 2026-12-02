using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    public readonly struct PeriodicBuffDefinition
    {
        public readonly int BuffId;
        public readonly string Name;
        public readonly float DurationSeconds;
        public readonly float BaseHealthSupply;
        public readonly float HealthSupplyCoefficient;

        internal PeriodicBuffDefinition(int id, string name, float seconds, float healthSupply, float coefficient)
        {
            BuffId = id;
            Name = name;
            DurationSeconds = seconds;
            BaseHealthSupply = healthSupply;
            HealthSupplyCoefficient = coefficient;
        }
    }

    public readonly struct PeriodicEffectRule
    {
        public readonly int UnitId;
        public readonly int SkillId;
        public readonly PeriodicBuffDefinition Buff;
        public readonly float GrowthPerLevel;
        public readonly int DirectDamageType;
        public readonly int PeriodicDamageType;
        public readonly float Radius;

        public int BuffId => Buff.BuffId;
        public float DurationSeconds => Buff.DurationSeconds;
        public float BaseHealthSupply => Buff.BaseHealthSupply;
        public bool HasDirectHit => DirectDamageType != 0;
        public bool AreaOfEffect => Radius > 0;

        internal PeriodicEffectRule(int unitId, int skillId, PeriodicBuffDefinition buff,
                                    float growth, int directType, int periodicType, float radius)
        {
            UnitId = unitId;
            SkillId = skillId;
            Buff = buff;
            GrowthPerLevel = growth;
            DirectDamageType = directType;
            PeriodicDamageType = periodicType;
            Radius = radius;
        }

        // v9 interprets the slot's signed growth as a change per level above level one.
        public float HealthLossPerTick(int skillLevel) => skillLevel <= 0
            ? 0f : Math.Max(0f, -(BaseHealthSupply + GrowthPerLevel * (skillLevel - 1)));
    }

    public static class PeriodicEffectCatalog
    {
        private static readonly Dictionary<int, PeriodicBuffDefinition> buffs = new Dictionary<int, PeriodicBuffDefinition>();
        private static readonly Dictionary<long, int> bindings = new Dictionary<long, int>();
        private static readonly Dictionary<long, PeriodicEffectRule> rules = new Dictionary<long, PeriodicEffectRule>();

        // The published table lives in the generated PeriodicEffectTable.
        static PeriodicEffectCatalog()
        {
            PeriodicEffectTable.Populate();
        }

        private static long BindingKey(int unitId, int skillId) => ((long)unitId << 32) | (uint)skillId;

        public static bool TryGetBuff(int buffId, out PeriodicBuffDefinition definition)
            => buffs.TryGetValue(buffId, out definition);

        public static bool TryGetAssignmentBuff(int unitId, int skillId, out PeriodicBuffDefinition definition)
        {
            definition = default;
            return bindings.TryGetValue(BindingKey(unitId, skillId), out int buffId)
                && buffs.TryGetValue(buffId, out definition);
        }

        public static bool TryGet(int unitId, int skillId, out PeriodicEffectRule rule)
            => rules.TryGetValue(BindingKey(unitId, skillId), out rule);

        internal static void AddBuff(int id, string name, float seconds, float healthSupply, float coefficient)
            => buffs.Add(id, new PeriodicBuffDefinition(id, name, seconds, healthSupply, coefficient));

        internal static void Bind(int unitId, int skillId, int buffId)
            => bindings.Add(BindingKey(unitId, skillId), buffId);

        internal static void AddRule(int unitId, int skillId, float growth, int directType, int periodicType, float radius)
        {
            long key = BindingKey(unitId, skillId);
            rules.Add(key, new PeriodicEffectRule(unitId, skillId, buffs[bindings[key]], growth, directType, periodicType, radius));
        }
    }
}
