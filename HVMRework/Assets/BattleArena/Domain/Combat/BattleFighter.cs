using System;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Items;
using System.IO;

namespace BattleArena.Combat
{
    public sealed class BattleFighter
    {
        public FighterDefinition Definition { get; }
        public int UnitId => Definition.UnitId;
        public string Name => IsSummon && UnitId == 1013 ? "Ледяной скелет" : Definition.DisplayName;
        public BattleFighter Summoner { get; }
        public bool IsSummon => Summoner != null;
        public bool IsEnemy { get; }
        public bool IsBoss { get; }
        public float VisualScale { get; internal set; } = 1f;
        public int FigureForm { get; internal set; }
        public int Slot { get; }
        public int Stars { get; }
        public int Level { get; }
        public int Rank { get; }
        public float Health { get; internal set; }
        public float MaxHealth { get; }
        internal float RawMaxHealth { get; }
        public float Energy { get; internal set; }
        public float MaxEnergy { get; }
        public float AttackTimer { get; internal set; }
        public float StunRemaining { get; internal set; }
        public long PetRootUntil { get; internal set; }
        public float SlowRemaining { get; internal set; }
        public float LichHasteRemaining { get; internal set; }
        public float SilenceRemaining { get; internal set; }
        public float CharmRemaining { get; internal set; }
        public float PhysicalShield { get; internal set; }
        public float ShieldRemaining { get; internal set; }
        internal bool CombatEnemySide => IsEnemy != (CharmRemaining > 0);
        public bool IsAlive => Health > 0;
        public bool CanUseUltimate => IsAlive && StunRemaining <= 0 && SilenceRemaining <= 0 && ManualSkill != null &&
            UltimateTimer <= 0 && Energy >= ManualCost && CanTargetUltimate(this);
        public int UltimateSkillId => ManualSkill?.Id ?? 0;
        public float PositionX { get; internal set; }
        public float PositionY { get; internal set; }
        internal BattleDisplacement Displacement;
        internal float UltimateTimer;
        internal float GlobalTimer;
        internal float CastTime;
        internal int CastGeneration;
        internal float NextArenaX, NextArenaY;
        internal int ArenaImpactGeneration;
        internal int BasicCount;
        internal readonly float baseSpeed;
        internal readonly float baseAttack;
        internal readonly bool usesAccuracySources;
        internal readonly bool usesCriticalSources;
        internal readonly bool usesLifeSteal;
        internal readonly bool usesAllianceAuras;
        internal readonly float baseMagic, baseArmor;
        internal readonly float baseResistance;
        internal readonly float baseAgility, baseIntelligence;
        internal readonly string mainAttribute;
        internal readonly Dictionary<string, float> equipment = new Dictionary<string, float>(StringComparer.Ordinal);
        internal readonly BattleArena.Ranks.HeroRankBonuses heroRankBonuses;
        internal readonly BattlePersonalPassives personalPassives = new BattlePersonalPassives();
        internal readonly List<BattleAbility> automatic = new List<BattleAbility>();
        internal readonly Dictionary<int, BattleAbility> abilities = new Dictionary<int, BattleAbility>();
        internal OctopusContact LeftOctopus, RightOctopus;
        public float KnockbackLift => Displacement?.Lift ?? 0;

        internal FighterSkill BasicSkill { get; }
        internal FighterSkill ManualSkill { get; }
        internal float ManualCost { get; }
        internal Func<BattleFighter, bool> CanTargetUltimate { get; }
        internal string AudioAction { get; set; }
        internal float AudioActionSpeed { get; set; } = 1;
        internal string Rig { get; }
        internal float Speed => baseSpeed * BattleSessionOctopus.OctopusMovementFactor;
        internal float EnergyOnDamage { get; }
        internal float Attack => baseAttack + PhysicalAttackAuraBonus + GetHostileAuraPenalty("PHYSICAL_DAMAGE") + AlliedPrimaryAttack;
        internal int EmittedAuraSkillId { get; }
        internal string EmittedAuraAttribute { get; }
        internal float EmittedAuraValue { get; }
        internal BattleRecipientAura RecipientAura { get; }
        internal float EncounterDodge { get; set; }
        internal BattleSession AuraEncounter { get; set; }
        internal BattleHostileAura HostileAura { get; }
        internal BattleDeathEffect DeathEffect { get; }
        public float GetHostileAuraPenalty(string attribute) => AuraEncounter?.HostileAurasPart.HostileAuraFor(this, attribute) ?? 0;
        public float GetAlliedAuraBonus(string attribute) => AuraEncounter?.AurasPart.AlliedAuraFor(this, attribute) ?? 0;
        public float PhysicalAttackAuraBonus => GetAlliedAuraBonus("PHYSICAL_DAMAGE");
        internal float Magic => baseMagic + GetAlliedAuraBonus("MAGIC_STRENGTH") + GetHostileAuraPenalty("MAGIC_STRENGTH") + 2.4f * AlliedPrimary("INTELLIGENCE");
        internal float Armor => baseArmor + GetAlliedAuraBonus("PHYSICAL_ARMOR") + GetHostileAuraPenalty("PHYSICAL_ARMOR") + BattleSessionOctopus.OctopusArmorDelta + .08f * AlliedPrimary("AGILITY");
        internal float Resistance => baseResistance + AuraMagicResistance + GetAlliedAuraBonus("MAGIC_RESISTANCE") + GetHostileAuraPenalty("MAGIC_RESISTANCE") + BattleSessionOctopus.OctopusResistanceDelta + .1f * AlliedPrimary("INTELLIGENCE");
        public float AuraMagicResistance { get; internal set; }
        internal float Strength { get; }
        internal float Agility => baseAgility + AlliedPrimary("AGILITY");
        internal float Intelligence => baseIntelligence + AlliedPrimary("INTELLIGENCE");
        internal float AlliedPrimary(string attribute) => AuraEncounter?.AurasPart.HasAlliedPrimaryAura == true ? GetAlliedAuraBonus(attribute) : 0;

        internal float AlliedPrimaryAttack
        {
            get
            {
                if (AuraEncounter?.AurasPart.HasAlliedPrimaryAura != true) return 0;
                float agility = AlliedPrimary("AGILITY");
                float main = mainAttribute == "AGILITY" ? agility : mainAttribute == "INTELLIGENCE" ? AlliedPrimary("INTELLIGENCE") : 0;
                return main + .4f * agility;
            }
        }
        internal float PhysicalCrit { get; }
        internal float MagicCrit { get; }
        internal float PhysicalDamageMultiplier { get; }
        public IReadOnlyList<BattleAbility> AutomaticAbilities => automatic;
        public bool TryGetAbility(int skillId, out BattleAbility ability) => abilities.TryGetValue(skillId, out ability);
        internal BattleAbility RavenEnergyWounds { get; set; }

        internal BattleFighter(FighterCatalog catalog, FighterDefinition definition, int slot, int level, int stars,
                               bool enemy, bool boss, float energy, float healthMultiplier, float damageMultiplier,
                               IReadOnlyList<int> itemIds, CampaignRankStats rank, Func<BattleFighter, bool> canTargetUltimate,
                               int fighterRank = 1, Func<int, int, int> skillLevelById = null, bool arenaHero = false,
                               BattleFighter summoner = null, int rulesVersion = BattleSession.CurrentRulesVersion,
                               EnemyStatOverride fixedStats = null, ArenaPetBond petBond = null,
                               IReadOnlyList<int> enchantmentLevels = null, bool firstEpisodeEnemy = false)
        {
            Definition = definition;
            usesAccuracySources = rulesVersion >= 13;
            usesCriticalSources = rulesVersion >= 14;
            usesLifeSteal = rulesVersion >= 15;
            usesAllianceAuras = rulesVersion >= 17;
            if (petBond != null && rulesVersion >= 10)
            {
                var pet = petBond.Validate(definition.UnitId);
                BondPetId = pet.Id;
                BondAttribute = pet.ConnectionStat;
                BondAmount = pet.ConnectionBase + (petBond.Level - 1) * pet.ConnectionGrowth;
            }
            CanTargetUltimate = canTargetUltimate;
            Slot = slot;
            Level = Math.Max(1, level);
            Rank = Math.Max(1, fighterRank);
            Summoner = summoner;
            bool campaignEnemy = (enemy && !arenaHero) || IsSummon;
            heroRankBonuses = campaignEnemy || definition.UnitType==4 ? default : BattleArena.Ranks.HeroRankBonuses.For(definition.UnitId, Rank);
            IsEnemy = enemy;
            IsBoss = boss;
            var fields = definition.UnitFields;
            if (itemIds != null && itemIds.Count > 0)
            {
                var items = ItemCatalog.Load();
                for (int index=0;index<itemIds.Count;index++)
                {
                    int itemId=itemIds[index];
                    if (!items.TryGetItem(itemId, out var item) || item.Stats == null) continue;
                    int starsOnItem=enchantmentLevels!=null && index<enchantmentLevels.Count ? enchantmentLevels[index] : 0;
                    foreach (var stat in item.Stats)
                    {
                        equipment.TryGetValue(stat.Key, out var previous);
                        equipment[stat.Key] = previous + stat.AtEnchantment(starsOnItem);
                    }
                }
            }
            if (!catalog.TryGetSkill(definition.BasicSkillId, out var basic))
                throw new InvalidOperationException($"Missing basic skill for unit {UnitId}.");
            BasicSkill = basic;
            for (int i = 0; i < definition.AssignedSkills.Count; i++)
            {
                var slotRecord = definition.AssignedSkills[i];
                if (!catalog.TryGetSkill(slotRecord.SkillId, out var skill)) continue;
                bool personal = BattlePersonalPassives.Supports(skill, slotRecord, rulesVersion);
                bool aura = global::BattleArena.Combat.AurasPart.SupportsEncounterAura(skill, slotRecord, rulesVersion);
                bool factionAura = aura && rulesVersion >= 16 && global::BattleArena.Combat.FactionAurasPart.TryGetFactionAura(skill.Id,out _,out _,out _);
                bool allianceAura = aura && usesAllianceAuras && global::BattleArena.Combat.AllianceAurasPart.TryGetAllianceAura(skill.Id,out _,out _);
                bool hostileAura = global::BattleArena.Combat.HostileAurasPart.SupportsHostileAura(skill, slotRecord, rulesVersion);
                bool deathEffect = global::BattleArena.Combat.DeathEffectsPart.SupportsDeathEffect(skill, slotRecord, rulesVersion);
                if (!personal && !aura && !hostileAura && skill.Fields.Number("active_type") != 1) continue;
                if (Rank < slotRecord.Fields.Number(campaignEnemy ? "unlock_monster" : "unlock", 1)) continue;
                int initial = Math.Max(1, (int)slotRecord.Fields.Number("init_level", 1));
                int recorded = skillLevelById?.Invoke(UnitId, skill.Id) ?? -1;
                if (recorded == 0 && skill.Id != basic.Id) continue;
                bool enforceInitialLevel = rulesVersion >= 27 && (global::BattleArena.Combat.StunningStrikesPart.IsInterruptStrike(skill.Id) || global::BattleArena.Combat.ProjectilesPartComponent.IsEarlyHomingSkill(skill.Id)) ||
                    rulesVersion >= 22 && global::BattleArena.Combat.SingleLinkSpellsPart.IsSingleLinkSpell(skill.Id) ||
                    rulesVersion >= 24 && (global::BattleArena.Combat.PiercingPart.IsPiercingSpell(skill.Id) || global::BattleArena.Combat.StunningStrikesPart.IsStunningStrike(skill.Id));
                if (enforceInitialLevel && (Level < initial || recorded > 0 && recorded < initial)) continue;
                bool ravenWounds = rulesVersion >= 21 && UnitId == 4 && skill.Id == BattleSession.RavenWounds;
                if (ravenWounds && (Level < initial || recorded > 0 && recorded < initial)) continue;
                string passiveAttribute = skill.Fields.Text("passive_attr");
                if (rulesVersion >= 15 && (skill.Id == 124 || skill.Id == 5365 || skill.Id == 5554) &&
                    (Level < initial || recorded > 0 && recorded < initial)) continue;
                bool accuracyPassive = usesAccuracySources && (personal || aura) && (passiveAttribute == "HIT" || passiveAttribute == "DODGE");
                if (rulesVersion>=14 && (skill.Id==5505 || skill.Id==5824 || skill.Id==5823) &&
                    (Level<initial || recorded>0 && recorded<initial)) continue;
                bool criticalPassive = usesCriticalSources && (personal || aura) && (passiveAttribute == "PHYSICAL_CRIT" || passiveAttribute == "MAGICAL_CRIT");
                bool lifeStealPassive = usesLifeSteal && (personal || aura) && passiveAttribute == "VAMPIREV";
                bool healingAura = rulesVersion>=15 && aura && (passiveAttribute=="HEAL" || passiveAttribute=="HEAL_MOD");
                if ((hostileAura || deathEffect || accuracyPassive || criticalPassive || lifeStealPassive || healingAura || factionAura || allianceAura) &&
                    (Level < initial || (recorded > 0 && recorded < initial))) continue;
                if (recorded < 0 && Level < initial) continue;
                var ability = new BattleAbility(skill, slotRecord, i, recorded > 0 ? recorded : initial, UnitId, rulesVersion);
                if (ability.HasPeriodicEffect && (Level < initial || ability.Level < initial)) continue;
                abilities[skill.Id] = ability;
                if (ravenWounds)
                {
                    RavenEnergyWounds = ability;
                    continue;
                }
                if (deathEffect)
                {
                    DeathEffect = new BattleDeathEffect(ability);
                    continue;
                }
                if (hostileAura)
                {
                    HostileAura = new BattleHostileAura(ability);
                    if (skill.Id==6964 && rulesVersion>=15) RecipientAura=new BattleRecipientAura(ability);
                    continue;
                }
                if (aura)
                {
                    if (accuracyPassive || skill.Id==685 || factionAura || allianceAura && skill.Fields.Text("aura_tag").Length != 0)
                    {
                        if (skill.Id != BattleSession.MoonlightDodge) RecipientAura = new BattleRecipientAura(ability);
                        continue;
                    }
                    // The published tag-free allied auras each belong to a different hero.
                    if (skill.Fields.Text("aura_tag").Length == 0)
                    {
                        EmittedAuraSkillId = skill.Id;
                        EmittedAuraAttribute = skill.Fields.Text("passive_attr");
                        EmittedAuraValue = ability.Number("base_value");
                    }
                    continue;
                }
                if (personal)
                    personalPassives.Apply(ability);
                else if (ManualSkill == null && skill.Fields.Flag("manual") && skill.Fields.Number("cost_mp") > 0)
                {
                    ManualSkill = skill;
                    ManualCost = skill.Fields.Number("cost_mp");
                }
                else if (skill.Id != basic.Id && ((ability.HasPeriodicEffect && !skill.Fields.Flag("manual"))
                    || firstEpisodeEnemy && UnitId == 117 && skill.Id == 10020
                    || BattleAbility.SupportsAutomatic(skill, rulesVersion)))
                    automatic.Add(ability);
            }
            automatic.Sort((a, b) => a.Priority != b.Priority ? b.Priority.CompareTo(a.Priority) : a.Slot.CompareTo(b.Slot));

            stars = DomainMath.Clamp(stars, 1, 15);
            Stars = stars;
            Strength = BaseStat("STRENGTH") + Level * fields.Number("INC_STRENGTH" + stars) + rank.Strength;
            baseAgility = BaseStat("AGILITY") + Level * fields.Number("INC_AGILITY" + stars) + rank.Agility;
            baseIntelligence = BaseStat("INTELLIGENCE") + Level * fields.Number("INC_INTELLIGENCE" + stars) + rank.Intelligence;
            mainAttribute = fields.Text("main_attrib");
            float main = GetAttribute(mainAttribute);
            RawMaxHealth = (BaseStat("HP") + rank.Hp + 18 * Strength) * healthMultiplier;
            MaxHealth = DomainMath.Max(1, DomainMath.Round(RawMaxHealth));
            baseAttack = BaseStat("PHYSICAL_DAMAGE") + rank.PhysicalAttack + main + 0.4f * Agility;
            baseMagic = BaseStat("MAGIC_STRENGTH") + rank.MagicPower + 2.4f * Intelligence;
            baseArmor = BaseStat("PHYSICAL_ARMOR") + rank.Armor + 0.15f * Strength + 0.08f * Agility;
            baseResistance = BaseStat("MAGIC_RESISTANCE") + rank.MagicResistance + 0.1f * Intelligence;
            PhysicalCrit = BaseStat("PHYSICAL_CRIT") + rank.PhysicalCrit + 0.4f * Agility;
            MagicCrit = BaseStat("MAGICAL_CRIT") + rank.MagicCrit;
            MaxEnergy = DomainMath.Max(0, BaseStat("MP") + rank.Energy);
            Energy = DomainMath.Clamp(energy, 0, MaxEnergy);
            if (fixedStats != null && fixedStats.Health > 0)
            {
                MaxHealth = fixedStats.Health;
                RawMaxHealth = fixedStats.Health;
                baseAttack = fixedStats.Attack;
                baseMagic = fixedStats.Magic;
                baseArmor = fixedStats.Armor;
                baseResistance = fixedStats.Resistance;
                Health = fixedStats.StartingHealth > 0 ? DomainMath.Min(MaxHealth, fixedStats.StartingHealth) : MaxHealth;
            }
            else Health = MaxHealth;
            baseSpeed = DomainMath.Max(1, fields.Number("walk_speed", 120));
            EnergyOnDamage = BaseStat("MP_gain_rate");
            PhysicalDamageMultiplier = damageMultiplier;
            Rig = fields.Text("skelet");
        }

        // Other published stat keys remain available to new skill handlers and the fighter detail view.
        public float GetAttribute(string key)
        {
            if (string.IsNullOrEmpty(key)) return 0;
            switch (key)
            {
                case "STRENGTH": return Strength;
                case "AGILITY": return Agility;
                case "INTELLIGENCE": return Intelligence;
                case "PHYSICAL_DAMAGE": return Attack;
                case "MAGIC_STRENGTH": return Magic;
                case "HP": return MaxHealth;
                case "MP": return MaxEnergy;
                case "PHYSICAL_ARMOR": return Armor;
                case "HEALTH_SUPPLY":
                case "ENERGY_SUPPLY": return BaseStat(key) + GetAlliedAuraBonus(key);
                case "HEAL": return BaseStat(key) + GetAlliedAuraBonus(key) + GetHostileAuraPenalty(key);
                case "HEAL_MOD": return BaseStat(key) + GetHostileAuraPenalty(key) + GetAlliedAuraBonus(key);
                case "PHYSICAL_ARMOR_PENETRATION": return BaseStat(key) + GetAlliedAuraBonus(key);
                case "IGNORE_MAGIC_RESISTANCE": return BaseStat(key) + (usesAllianceAuras ? GetAlliedAuraBonus(key) : 0);
                case "MAGIC_RESISTANCE": return Resistance;
                case "PHYSICAL_CRIT": return usesCriticalSources ? PhysicalCrit + GetAlliedAuraBonus(key) + GetHostileAuraPenalty(key) + .4f * AlliedPrimary("AGILITY") : PhysicalCrit;
                case "MAGICAL_CRIT": return usesCriticalSources ? MagicCrit + GetAlliedAuraBonus(key) + GetHostileAuraPenalty(key) : MagicCrit;
                case "VAMPIREV": return BaseStat(key) + (usesLifeSteal ? GetAlliedAuraBonus(key) : 0);
                case "MAGIC_SPEEDER": return BaseStat(key) - (SlowRemaining > 0 ? 60 : 0);
                case "HIT": return BaseStat(key) + (usesAccuracySources ? GetAlliedAuraBonus(key) : 0) + GetHostileAuraPenalty(key);
                case "DODGE": return usesAccuracySources
                    ? BaseStat(key) + EncounterDodge + GetAlliedAuraBonus(key) + GetHostileAuraPenalty(key)
                    : BaseStat(key);
                default: return BaseStat(key);
            }
        }

        internal float BaseStat(string key)
        {
            equipment.TryGetValue(key, out var bonus);
            float value = Definition.UnitFields.Number(key) + bonus + heroRankBonuses.Get(key) + personalPassives.Get(key);
            return key == BondAttribute ? value + BondAmount : value;
        }

        public int BondPetId { get; }
        public string BondAttribute { get; }
        public float BondAmount { get; }

        public float GetPersonalPassiveBonus(string attribute) => personalPassives.Get(attribute);

        internal void ResetForWave(int formationIndex, bool mirrorRightLane = false)
        {
            DeathEffect?.ForgetPreviousTargets();
            Displacement = null;
            PetRootUntil = 0;
            // Stage-one captures show alternating near/far ground lanes. Spacing in world units is estimated.
            bool farLane = formationIndex % 2 == 1;
            float row = DomainMath.Clamp(Definition.UnitFields.Number("position", 3) - 2, 0, 2);
            float laneOffset = farLane ? 55 : 0;
            PositionX = (IsEnemy ? 360 - 55 * row : -360 + 55 * row) + (mirrorRightLane && IsEnemy ? -laneOffset : laneOffset);
            PositionY = farLane ? 28 : -28;
            AttackTimer = DomainMath.Max(Definition.UnitFields.Number("init_global_cd"), BasicSkill.Fields.Number("init_cd"));
            GlobalTimer = Definition.UnitFields.Number("init_global_cd");
            foreach (var ability in automatic) ability.CooldownRemaining = ability.Number("init_cd");
            UltimateTimer = ManualSkill == null ? 0 : ManualSkill.Fields.Number("init_cd");
            StunRemaining = 0;
            SlowRemaining = 0;
            LichHasteRemaining = 0;
            SilenceRemaining = 0;
            CharmRemaining = 0;
            PhysicalShield = 0;
            ShieldRemaining = 0;
            CastTime = 0;
            CastGeneration++;
        }
        [System.NonSerialized] BattleSessionCriticalShots battleSessionCriticalShotsComponent;
        internal BattleSessionCriticalShots BattleSessionCriticalShots => battleSessionCriticalShotsComponent ??= new BattleSessionCriticalShots(this);
        [System.NonSerialized] BattleSessionOctopus battleSessionOctopusComponent;
        internal BattleSessionOctopus BattleSessionOctopus => battleSessionOctopusComponent ??= new BattleSessionOctopus(this);
        [System.NonSerialized] BattleSessionRecovery battleSessionRecoveryComponent;
        internal BattleSessionRecovery BattleSessionRecovery => battleSessionRecoveryComponent ??= new BattleSessionRecovery(this);
    }
}
