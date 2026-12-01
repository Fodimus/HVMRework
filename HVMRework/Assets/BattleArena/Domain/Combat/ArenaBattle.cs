using System;
using System.Collections.Generic;
using System.IO;
using System.Security.Cryptography;
using BattleArena.Campaign;
using BattleArena.Items;

namespace BattleArena.Combat
{
    [Serializable]
    public sealed class ArenaParty
    {
        public bool IsBot;
        public ArenaMember[] Members = Array.Empty<ArenaMember>();
        public CampaignPetLoadout Companion;
    }

    [Serializable]
    public sealed class ArenaMember
    {
        public int UnitId, Level = 1, Stars = 1, Rank = 1;
        // Indices are the six published equipment slots. Zero denotes an empty slot.
        public int[] Equipment = Array.Empty<int>();
        public int[] Enchantments;
        public ArenaSkillLevel[] Skills = Array.Empty<ArenaSkillLevel>();
        public ArenaPetBond PetBond;
    }

    [Serializable]
    public sealed class ArenaSkillLevel
    {
        public int SkillId, Level;
    }

    public enum ArenaBattleResult { Running, LeftVictory, RightVictory, Draw }

    public sealed partial class BattleSession
    {
        public const int ArenaTicksPerSecond = 30;
        public const int CurrentRulesVersion = 27;
        private readonly ArenaMatch arena;

        private sealed class ArenaMatch
        {
            internal readonly uint Seed;
            internal readonly int TimeoutSeconds;
            internal readonly int RulesVersion;
            internal readonly float HealthMultiplier;
            internal readonly bool LeftBot, RightBot;
            internal readonly Dictionary<long, int> Commands = new Dictionary<long, int>();
            internal byte[] InitialState;

            internal ArenaMatch(uint seed, int timeout, float healthMultiplier, bool leftBot, bool rightBot, int rulesVersion)
            {
                Seed = seed;
                TimeoutSeconds = timeout;
                HealthMultiplier = healthMultiplier;
                LeftBot = leftBot;
                RightBot = rightBot;
                RulesVersion = rulesVersion;
            }

            internal bool IsBot(int side) => side == 0 ? LeftBot : RightBot;
        }

        public long CurrentTick => stepNumber;
        public bool IsArena => arena != null;

        public ArenaBattleResult ArenaResult
        {
            get
            {
                if (arena == null) throw new InvalidOperationException("This battle is a campaign encounter.");
                switch (Status)
                {
                    case BattleStatus.Victory: return ArenaBattleResult.LeftVictory;
                    case BattleStatus.Defeat: return ArenaBattleResult.RightVictory;
                    case BattleStatus.Draw: return ArenaBattleResult.Draw;
                    default: return ArenaBattleResult.Running;
                }
            }
        }

        public static BattleSession CreateArena(FighterCatalog catalog, ArenaParty left, ArenaParty right,
            uint seed, int timeoutSeconds = 90, float healthMultiplier = 1f, int rulesVersion = CurrentRulesVersion)
            => new BattleSession(catalog, left, right, seed, timeoutSeconds, healthMultiplier, rulesVersion);

        private BattleSession(FighterCatalog catalog, ArenaParty leftParty, ArenaParty rightParty, uint seed, int timeoutSeconds,
            float healthMultiplier, int rulesVersion)
        {
            this.catalog = catalog ?? throw new ArgumentNullException(nameof(catalog));
            if (leftParty == null) throw new ArgumentNullException(nameof(leftParty));
            if (rightParty == null) throw new ArgumentNullException(nameof(rightParty));
            if (timeoutSeconds <= 0) throw new ArgumentOutOfRangeException(nameof(timeoutSeconds));
            if (healthMultiplier <= 0 || float.IsNaN(healthMultiplier) || float.IsInfinity(healthMultiplier))
                throw new ArgumentOutOfRangeException(nameof(healthMultiplier));
            if (rulesVersion < 0 || rulesVersion > CurrentRulesVersion) throw new ArgumentOutOfRangeException(nameof(rulesVersion));
            arena = new ArenaMatch(seed, timeoutSeconds, healthMultiplier, leftParty.IsBot, rightParty.IsBot, rulesVersion);
            selectionState = seed != 0 ? seed : 0x9e3779b9u;
            SeedAccuracy(selectionState);
            SeedCritical(selectionState);
            SeedRavenWounds(selectionState);
            using (var bytes = new MemoryStream())
            using (var writer = new BinaryWriter(bytes))
            {
                AddArenaParty(leftParty, heroes, false, writer);
                AddArenaParty(rightParty, enemies, true, writer);
                if (rulesVersion >= 11)
                {
                    leftPet = ReadArenaCompanion(leftParty.Companion, false, writer);
                    rightPet = ReadArenaCompanion(rightParty.Companion, true, writer);
                }
                arena.InitialState = bytes.ToArray();
            }
            ApplyEncounterAuras(heroes);
            ApplyEncounterAuras(enemies);
            WaveNumber = 1;
            RefreshSides();
        }

        private void AddArenaParty(ArenaParty party, List<BattleFighter> side, bool onRight, BinaryWriter header)
        {
            if (party.Members == null || party.Members.Length < 1 || party.Members.Length > 5)
                throw new ArgumentException("Arena teams contain one to five fighters.");
            header.Write(party.Members.Length);
            var selected = new HashSet<int>();
            var assignedPets = new HashSet<int>();
            foreach (var member in party.Members)
            {
                if (member == null || !catalog.TryGetFighter(member.UnitId, out var definition) || definition.UnitType != 1
                    || !selected.Add(member.UnitId) || member.Level < 1 || member.Level > 351 || member.Stars < 1 || member.Stars > 15
                    || !ItemCatalog.Load().TryGetEquipment(member.UnitId, member.Rank, out var gearRank))
                    throw new ArgumentException("Invalid hero or duplicate hero in an arena team.");
                header.Write(member.UnitId);
                header.Write(member.Level);
                header.Write(member.Stars);
                header.Write(member.Rank);
                var gear = member.Equipment ?? Array.Empty<int>();
                if (gear.Length > gearRank.ItemIds.Length) throw new ArgumentException("Invalid arena equipment slots.");
                var enchantments = arena.RulesVersion >= 18 ? member.Enchantments : null;
                if (enchantments != null && enchantments.Length != 0 && enchantments.Length != gearRank.ItemIds.Length)
                    throw new ArgumentException("Expected one enchantment level per equipment slot.");
                for (int i = 0; i < gearRank.ItemIds.Length; i++)
                {
                    int itemId = i < gear.Length ? gear[i] : 0;
                    if (itemId != 0 && (itemId != gearRank.ItemIds[i] || !ItemCatalog.Load().TryGetItem(itemId, out var item)
                        || item.RequiredHeroLevel > member.Level || item.MinimumRank > member.Rank))
                        throw new ArgumentException("Invalid arena equipment for this hero.");
                    header.Write(itemId);
                    if (arena.RulesVersion >= 18)
                    {
                        int stars = enchantments == null || enchantments.Length == 0 ? 0 : enchantments[i];
                        if (stars < 0 || stars > 0 && (!ItemCatalog.Load().TryGetItem(itemId,out var enchanted) ||
                            stars > (EquipmentEnchantmentCatalog.Load().Grade(enchanted.Quality)?.Points.Length ?? 0)))
                            throw new ArgumentException("Invalid enchantment for this equipment slot.");
                        header.Write(stars);
                    }
                }
                var learned = new SortedDictionary<int, int>();
                foreach (var skill in member.Skills ?? Array.Empty<ArenaSkillLevel>())
                {
                    if (skill == null || skill.Level < 0 || skill.Level > member.Level || learned.ContainsKey(skill.SkillId))
                        throw new ArgumentException("Invalid or duplicate arena skill.");
                    bool assigned = false;
                    foreach (var slot in definition.AssignedSkills)
                        if (slot.SkillId == skill.SkillId) { assigned = true; break; }
                    if (!assigned) throw new ArgumentException("Arena skill is not assigned to this hero.");
                    learned.Add(skill.SkillId, skill.Level);
                }
                header.Write(learned.Count);
                foreach (var pair in learned) { header.Write(pair.Key); header.Write(pair.Value); }
                var petBond = arena.RulesVersion >= 10 && member.PetBond?.HasValues==true ? member.PetBond : null;
                if (arena.RulesVersion >= 10)
                {
                    header.Write(petBond != null);
                    if (petBond != null)
                    {
                        if (!assignedPets.Add(petBond.PetId))
                            throw new ArgumentException("One pet cannot be assigned to two heroes.");
                        petBond.Write(header);
                    }
                }
                side.Add(new BattleFighter(catalog, definition, side.Count + 1, member.Level, member.Stars,
                    onRight, false, 0, arena.HealthMultiplier, 1, gear, default(CampaignRankStats), CanTargetUltimate, member.Rank,
                    (unit, skillId) => learned.TryGetValue(skillId, out int level) ? level : -1, true,
                    rulesVersion: arena.RulesVersion, petBond: petBond, enchantmentLevels:enchantments));
            }
            var ordered = new List<BattleFighter>(side);
            ordered.Sort(FormationOrder);
            for (int i = 0; i < ordered.Count; i++) ordered[i].ResetForWave(i, true);
        }

        // One intent per fighter and tick. Readiness and range are evaluated at that tick.
        // Duplicate deliveries, late messages and attempts to drive a bot return false.
        public bool QueueArenaUltimate(long tick, int side, int unitId)
        {
            if (arena == null || Status != BattleStatus.Running || tick <= CurrentTick ||
                tick > (long)arena.TimeoutSeconds * ArenaTicksPerSecond || side < 0 || side > 1 || arena.IsBot(side)) return false;
            var party = side == 0 ? heroes : enemies;
            var actor = party.Find(f => f.UnitId == unitId && !f.IsSummon);
            if (actor == null || actor.UltimateSkillId == 0) return false;
            int bit = 1 << (side * 5 + actor.Slot - 1);
            arena.Commands.TryGetValue(tick, out int mask);
            if ((mask & bit) != 0) return false;
            arena.Commands[tick] = mask | bit;
            return true;
        }

        private void ApplyArenaCommands()
        {
            if (!arena.Commands.TryGetValue(stepNumber, out int mask)) return;
            arena.Commands.Remove(stepNumber);
            for (int side = 0; side < 2; side++)
                foreach (var actor in side == 0 ? heroes : enemies)
                    if (!actor.IsSummon && (mask & (1 << (side * 5 + actor.Slot - 1))) != 0 && actor.CanUseUltimate)
                        TryCastUltimate(actor, Opponents(actor));
        }

        private void AdvanceArenaTeams()
        {
            ApplyArenaCommands();
            // Both teams perceive the same positions at the start of the tick. Committing movement
            // after all decisions keeps identical melee fighters from gaining a frame by side alone.
            PlanArenaMovement(heroes);
            PlanArenaMovement(enemies);
            CommitArenaMovement(heroes);
            CommitArenaMovement(enemies);
        }

        private void PlanArenaMovement(List<BattleFighter> team)
        {
            foreach (var actor in team)
            {
                float x = actor.PositionX, y = actor.PositionY;
                Advance(actor, Opponents(actor));
                actor.NextArenaX = actor.PositionX;
                actor.NextArenaY = actor.PositionY;
                actor.PositionX = x;
                actor.PositionY = y;
            }
        }

        private void CommitArenaMovement(List<BattleFighter> team)
        {
            foreach (var actor in team)
            {
                actor.PositionX = actor.NextArenaX;
                actor.PositionY = actor.NextArenaY;
                // Both attacks which matured this tick land, including a pair of lethal hits.
                actor.ArenaImpactGeneration = actor.IsAlive ? actor.CastGeneration : -1;
            }
        }

        // Network callers advance only after accepting both players' inputs for the confirmed tick.
        public void AdvanceArenaTo(long confirmedTick)
        {
            if (arena == null) throw new InvalidOperationException("This battle is a campaign encounter.");
            if (processing || Status != BattleStatus.Running || confirmedTick <= stepNumber) return;
            processing = true;
            try
            {
                AnnounceInitialWave();
                while (stepNumber < confirmedTick && Status == BattleStatus.Running) AdvanceOneStep();
            }
            finally { processing = false; }
        }

        // SHA-256 over canonical little-endian values at the last completed tick. Future input
        // delivery, local presentation and sub-tick frame time may legitimately differ on two clients.
        public string ArenaStateHash()
        {
            if (arena == null || processing) throw new InvalidOperationException("An arena tick boundary is required.");
            using (var bytes = new MemoryStream())
            using (var writer = new BinaryWriter(bytes))
            using (var sha = SHA256.Create())
            {
                writer.Write(2); // Checkpoint format.
                writer.Write(arena.Seed);
                writer.Write(arena.TimeoutSeconds);
                writer.Write(arena.HealthMultiplier);
                writer.Write(arena.LeftBot);
                writer.Write(arena.RightBot);
                writer.Write(arena.InitialState);
                writer.Write(stepNumber);
                writer.Write((int)Status);
                writer.Write(selectionState);
                if (arena.RulesVersion>=13) writer.Write(accuracyState);
                if (arena.RulesVersion>=14) writer.Write(criticalState);
                if (arena.RulesVersion>=21) writer.Write(ravenWoundsState);
                foreach (var fighter in heroes) WriteFighterState(writer, fighter);
                foreach (var fighter in enemies) WriteFighterState(writer, fighter);
                if (summonSerial > 0) WriteSummonState(writer);
                writer.Write(impacts.Count);
                foreach (var impact in impacts)
                {
                    writer.Write(impact.actor.IsEnemy); writer.Write(impact.actor.Slot);
                    writer.Write(impact.target.IsEnemy); writer.Write(impact.target.Slot);
                    writer.Write(impact.skill.Id); writer.Write(impact.generation);
                    writer.Write(impact.index); writer.Write(impact.due);
                    if (impact.skill.Id == MerlinLightBeam) WriteLightBeamState(writer, impact.beam);
                }
                if (projectiles.Count != 0) WriteProjectileState(writer);
                if (periodicEffects.Count != 0) WritePeriodicState(writer);
                if (arena.RulesVersion >= 11)
                {
                    WritePetTimers(writer, leftPet);
                    WritePetTimers(writer, rightPet);
                }
                bytes.Position = 0;
                return BitConverter.ToString(sha.ComputeHash(bytes)).Replace("-", "").ToLowerInvariant();
            }
        }

        private void WriteFighterState(BinaryWriter writer, BattleFighter f)
        {
            if (f.Displacement != null) f.Displacement.Write(writer);
            writer.Write(f.Health); writer.Write(f.Energy);
            if (arena.RulesVersion>=14) writer.Write(f.CatSpyFinishes);
            writer.Write(f.PositionX); writer.Write(f.PositionY);
            writer.Write(f.StunRemaining); writer.Write(f.SlowRemaining);
            if (arena.RulesVersion>=12) writer.Write(Math.Max(0L,f.PetRootUntil-stepNumber));
            writer.Write(f.SilenceRemaining); writer.Write(f.CharmRemaining);
            writer.Write(f.PhysicalShield); writer.Write(f.ShieldRemaining);
            writer.Write(f.AttackTimer); writer.Write(f.UltimateTimer);
            writer.Write(f.GlobalTimer); writer.Write(f.CastTime);
            writer.Write(f.CastGeneration); writer.Write(f.BasicCount);
            writer.Write(f.AutomaticAbilities.Count);
            foreach (var ability in f.AutomaticAbilities) writer.Write(ability.CooldownRemaining);
            if (IsOriginalPhysicalAttackAura(f.EmittedAuraSkillId))
            {
                // The original five keep their archived checkpoint encoding.
                writer.Write("physical-attack-aura-v1");
                writer.Write(f.EmittedAuraValue);
            }
            else if (f.EmittedAuraAttribute != null)
            {
                writer.Write("allied-aura-v5");
                writer.Write(f.EmittedAuraSkillId);
                writer.Write(f.EmittedAuraValue);
            }
            if (f.HostileAura != null) f.HostileAura.Write(writer);
            if (f.DeathEffect != null) f.DeathEffect.Write(writer);
        }
    }
}
