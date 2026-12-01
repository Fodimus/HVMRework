using System;
using System.Collections.Generic;
using BattleArena.Campaign;

namespace BattleArena.Combat
{
    // An encounter owns its simulation clock. Views and profile storage only consume its events and state.
    public sealed partial class BattleSession
    {
        private const double Step = 1.0 / ArenaTicksPerSecond;
        private readonly FighterCatalog catalog;
        private readonly CampaignCatalog campaign;
        private readonly CampaignStage stage;
        private readonly List<BattleFighter> heroes = new List<BattleFighter>();
        private readonly List<BattleFighter> formation = new List<BattleFighter>();
        private readonly List<BattleFighter> enemies = new List<BattleFighter>();
        private readonly List<BattleFighter> left = new List<BattleFighter>();
        private readonly List<BattleFighter> right = new List<BattleFighter>();
        private uint selectionState;
        private readonly List<Impact> impacts = new List<Impact>();
        private double pendingTime;
        private double campaignTravelSeconds;
        private readonly bool introductoryEpisode;
        private long stepNumber;
        private bool announceWave = true;
        private bool processing;

        private struct Impact
        {
            public BattleFighter actor, target;
            public FighterSkill skill;
            public int generation, index;
            public long due;
            public LightBeamPath beam;
        }

        public BattleStatus Status { get; private set; }
        public bool AutoPartyUltimates { get; set; }
        public int WaveNumber { get; private set; }
        public int WaveCount => arena == null ? stage.Waves.Length : 1;
        public float ElapsedSeconds => (float)(stepNumber * Step);
        private int TimeoutSeconds => arena == null ? stage.TimeoutSeconds : arena.TimeoutSeconds;
        public float? RemainingSeconds => TimeoutSeconds > 0 ? DomainMath.Max(0, TimeoutSeconds - ElapsedSeconds - (float)campaignTravelSeconds) : (float?)null;
        internal void RetireFromCampaign()
        {
            if(arena==null && Status==BattleStatus.Running) Finish(BattleStatus.Defeat);
        }
        internal void CountEpisodeTravel(float seconds)
        {
            if (stage?.Id != 1 || stage.ChapterId != 1 || seconds <= 0 || Status != BattleStatus.Running) return;
            campaignTravelSeconds += seconds;
            if (TimeoutSeconds > 0 && RemainingSeconds <= 0) Finish(BattleStatus.Defeat);
        }
        public IReadOnlyList<BattleFighter> Heroes => heroes;
        public IReadOnlyList<BattleFighter> Enemies => enemies;
        public event Action<BattleEvent> EventRaised;

        public BattleSession(FighterCatalog catalog, CampaignCatalog campaign, CampaignStage stage,
            IReadOnlyList<int> heroIds, Func<int, int> heroLevelById = null,
            Func<int, IReadOnlyList<int>> equippedItemIds = null, Func<int, int> heroRankById = null,
            Func<int, int, int> heroSkillLevelById = null, Func<int, int> heroStarsById = null, uint? encounterSeed = null,
            Func<int, ArenaPetBond> petBondByHero = null, CampaignPetLoadout companion = null,
            Func<int, IReadOnlyList<int>> enchantmentLevels = null, bool introductoryEpisode = false, int borrowedHeroId = 0)
        {
            this.catalog = catalog ?? throw new ArgumentNullException(nameof(catalog));
            this.campaign = campaign ?? throw new ArgumentNullException(nameof(campaign));
            this.stage = stage ?? throw new ArgumentNullException(nameof(stage));
            this.introductoryEpisode = introductoryEpisode && stage.Id == 1 && stage.ChapterId == 1;
            SetCampaignCompanion(companion);
            selectionState = encounterSeed ?? ((uint)stage.Id | 1u);
            SeedAccuracy(selectionState);
            SeedCritical(selectionState);
            SeedRavenWounds(selectionState);
            if (stage.Waves == null || stage.Waves.Length == 0) throw new ArgumentException("Stage has no waves.", nameof(stage));
            if (heroIds == null || heroIds.Count == 0) throw new ArgumentException("The party is empty.", nameof(heroIds));
            var selected = new HashSet<int>();
            var assignedPets = new HashSet<int>();
            foreach (int unitId in heroIds)
            {
                if (!catalog.TryGetFighter(unitId, out var definition) || definition.UnitType != 1 || !selected.Add(unitId))
                    throw new ArgumentException($"Invalid or repeated hero ID {unitId}.", nameof(heroIds));
                CampaignStartingHero startingHero = null;
                foreach (var starter in campaign.StartingHeroes)
                    if (starter.UnitId == unitId) { startingHero = starter; break; }
                int level = heroLevelById?.Invoke(unitId) ?? startingHero?.Level ?? 1;
                var items = equippedItemIds == null ? startingHero?.Equipment : equippedItemIds(unitId);
                int stars = heroStarsById?.Invoke(unitId) ?? startingHero?.Stars ?? (int)definition.UnitFields.Number("initial_stars", 1);
                var petBond = petBondByHero?.Invoke(unitId);
                if (petBond != null && unitId!=borrowedHeroId && !assignedPets.Add(petBond.PetId))
                    throw new ArgumentException("One pet cannot be assigned to two heroes.");
                heroes.Add(new BattleFighter(catalog, definition, heroes.Count + 1, level, stars, false, false,
                    0, 1, 1, items, new CampaignRankStats(), CanTargetUltimate,
                    heroRankById?.Invoke(unitId) ?? startingHero?.Rank ?? 1, heroSkillLevelById, petBond: petBond,
                    enchantmentLevels:enchantmentLevels?.Invoke(unitId)));
            }
            formation.AddRange(heroes);
            ApplyEncounterAuras(heroes);
            // Keep the player's order within each table-defined rank (back, center, front).
            formation.Sort(FormationOrder);
            StartNextWave();
        }

        public void Tick(float deltaSeconds)
        {
            if (processing || Status != BattleStatus.Running || deltaSeconds <= 0 ||
                float.IsNaN(deltaSeconds) || float.IsInfinity(deltaSeconds)) return;
            processing = true;
            try
            {
                AnnounceInitialWave();
                pendingTime += deltaSeconds;
                while (pendingTime + 1e-9 >= Step && Status == BattleStatus.Running)
                {
                    pendingTime -= Step;
                    AdvanceOneStep();
                }
            }
            finally { processing = false; }
        }

        private static int FormationOrder(BattleFighter a, BattleFighter b)
        {
            int row = a.Definition.UnitFields.Number("position").CompareTo(b.Definition.UnitFields.Number("position"));
            return row == 0 ? a.Slot.CompareTo(b.Slot) : row;
        }

        private void AnnounceInitialWave()
        {
            if (!announceWave) return;
            announceWave = false;
            Emit(BattleEventKind.WaveStarted, null, null, WaveNumber);
        }

        private void AdvanceOneStep()
        {
            stepNumber++;
            foreach (var hero in heroes) hero.CharmRemaining = DomainMath.Max(0, hero.CharmRemaining - (float)Step);
            foreach (var enemy in enemies) enemy.CharmRemaining = DomainMath.Max(0, enemy.CharmRemaining - (float)Step);
            RefreshSides();
            if (arena == null)
            {
                foreach (var hero in heroes) Advance(hero, Opponents(hero));
                foreach (var enemy in enemies) Advance(enemy, Opponents(enemy));
            }
            else AdvanceArenaTeams();
            if (hasKnockback) AdvanceDisplacements();
            ResolveImpacts();
            if (projectiles.Count != 0) AdvanceProjectiles();
            if (periodicEffects.Count != 0) AdvancePeriodicEffects();
            if (leftPet != null) AdvanceCompanion(leftPet, right);
            if (rightPet != null) AdvanceCompanion(rightPet, left);
            if (stage != null) AdvanceTrialSupply();
            AdvanceRecovery();
            if (summonSerial > 0) UpdateSummonRosters();
            bool leftAlive = AnyAlive(heroes);
            bool rightAlive = AnyAlive(enemies);
            if (!leftAlive) Finish(arena != null && !rightAlive ? BattleStatus.Draw : BattleStatus.Defeat);
            else if (!rightAlive)
            {
                if (WaveNumber == WaveCount) Finish(BattleStatus.Victory);
                else
                {
                    RecoverBetweenWaves();
                    StartNextWave();
                }
            }
            if (Status == BattleStatus.Running && TimeoutSeconds > 0 && stepNumber >= (TimeoutSeconds-campaignTravelSeconds) * ArenaTicksPerSecond)
                Finish(arena == null ? BattleStatus.Defeat : BattleStatus.Draw);
        }

        public bool TryUseUltimate(int heroUnitId)
        {
            if (processing || Status != BattleStatus.Running) return false;
            foreach (var hero in heroes)
            {
                if (hero.IsSummon || hero.UnitId != heroUnitId || !hero.CanUseUltimate) continue;
                if (arena != null) return QueueArenaUltimate(stepNumber + 1, 0, heroUnitId);
                processing = true;
                try { return TryCastUltimate(hero, Opponents(hero)); }
                finally { processing = false; }
            }
            return false;
        }

        private void StartNextWave()
        {
            ClearCompanionWave(leftPet);
            impacts.Clear();
            periodicEffects.Clear();
            ClearProjectiles();
            if (hasKnockback) ClearDisplacements();
            if (summonSerial > 0) UpdateSummonRosters(endEncounter: true);
            int nextWave = WaveNumber + 1;
            for (int i = 0; i < formation.Count; i++) ResetCampaignPosition(formation[i], i, nextWave);
            enemies.Clear();
            var wave = stage.Waves[WaveNumber++];
            foreach (var entry in wave.Enemies)
            {
                if (!catalog.TryGetFighter(entry.UnitId, out var definition))
                    throw new InvalidOperationException($"Missing campaign unit {entry.UnitId} in wave {wave.Id}.");
                if (!campaign.TryGetRankStats(entry.UnitId, entry.Level, out var rank)) rank = new CampaignRankStats();
                var fighter = new BattleFighter(catalog, definition, entry.Slot, entry.Level, entry.Stars, true,
                    entry.IsBoss, entry.StartingEnergy, entry.HealthMultiplier, entry.DamageMultiplier, null, rank, CanTargetUltimate,
                    skillLevelById: entry.FixedStats?.AbilityLevel > 0 ? (_, __) => entry.FixedStats.AbilityLevel : null,
                    fixedStats: entry.FixedStats, firstEpisodeEnemy: stage.Id==1 && stage.ChapterId==1)
                    { VisualScale = entry.VisualScale, FigureForm = entry.FigureForm };
                ResetCampaignPosition(fighter, entry.Slot - 1, nextWave);
                enemies.Add(fighter);
            }
            ApplyEncounterAuras(enemies);
            RefreshSides();
            if (!announceWave) Emit(BattleEventKind.WaveStarted, null, null, WaveNumber);
        }

        private void ResetCampaignPosition(BattleFighter fighter, int slot, int wave)
        {
            fighter.ResetForWave(slot);
            if (!introductoryEpisode) return;
            if (!fighter.IsEnemy)
            {
                // The three heroes attack together on first entry. Returning heroes have
                // already passed their initial cooldown during the run to the next group.
                fighter.GlobalTimer = 0;
                fighter.AttackTimer = wave == 1 ? DomainMath.Max(2.5f, fighter.BasicSkill.Fields.Number("init_cd")) : 0;
                return;
            }
            fighter.GlobalTimer = 0;
            fighter.AttackTimer = fighter.BasicSkill.Fields.Number("init_cd");
            if (fighter.UnitId == 108 || wave == 2 && fighter.UnitId == 168)
                fighter.AttackTimer = DomainMath.Max(fighter.AttackTimer, fighter.Definition.UnitFields.Number("init_global_cd"));
            if (wave == 2)
            {
                // In the recorded second approach the two skeletons lead in opposite
                // lanes. The archer and lich follow roughly one formation rank behind.
                fighter.PositionX += 100;
                if (slot >= 2) fighter.PositionX += 100;
            }
        }

        private bool EpisodeBasicEnergyOnRelease(BattleFighter actor, FighterSkill skill) =>
            introductoryEpisode && !actor.IsEnemy && (skill.Id == 11 || skill.Id == 21 || skill.Id == 451);

        // Ordinary attacks and kills fill the portrait sector. Only explicit energy
        // spells produce the separate floating energy text.
        private static void CreditEpisodeEnergy(BattleFighter actor, float amount) =>
            actor.Energy = DomainMath.Min(actor.MaxEnergy, actor.Energy + amount);

        private void RefreshSides()
        {
            left.Clear();
            right.Clear();
            foreach (var hero in heroes) Allies(hero).Add(hero);
            foreach (var enemy in enemies) Allies(enemy).Add(enemy);
        }

        private List<BattleFighter> Allies(BattleFighter actor) => actor.CombatEnemySide ? right : left;
        private List<BattleFighter> Opponents(BattleFighter actor) => actor.CombatEnemySide ? left : right;

        private void Advance(BattleFighter actor, List<BattleFighter> opponents)
        {
            if (!actor.IsAlive) return;
            float dt = (float)Step;
            actor.LichHasteRemaining=DomainMath.Max(0,actor.LichHasteRemaining-dt);
            actor.StunRemaining = DomainMath.Max(0, actor.StunRemaining - dt);
            actor.AttackTimer = DomainMath.Max(0, actor.AttackTimer - dt);
            actor.UltimateTimer = DomainMath.Max(0, actor.UltimateTimer - dt);
            actor.GlobalTimer = DomainMath.Max(0, actor.GlobalTimer - dt);
            actor.SlowRemaining = DomainMath.Max(0, actor.SlowRemaining - dt);
            actor.SilenceRemaining = DomainMath.Max(0, actor.SilenceRemaining - dt);
            if (actor.ShieldRemaining > 0)
            {
                actor.ShieldRemaining = DomainMath.Max(0, actor.ShieldRemaining - dt);
                if (actor.ShieldRemaining <= 0) actor.PhysicalShield = 0;
            }
            foreach (var ability in actor.AutomaticAbilities)
                ability.CooldownRemaining = DomainMath.Max(0, ability.CooldownRemaining - dt);
            actor.CastTime = DomainMath.Max(0, actor.CastTime - dt);
            if (actor.StunRemaining > 0 || actor.CastTime > 0) return;
            bool autoUltimate = arena == null ? actor.IsEnemy || (AutoPartyUltimates && !actor.IsSummon)
                : arena.IsBot(actor.IsEnemy ? 1 : 0);
            if (autoUltimate && actor.CanUseUltimate && TryCastUltimate(actor, opponents)) return;
            if (actor.GlobalTimer <= 0 && actor.SilenceRemaining <= 0)
            {
                foreach (var ability in actor.AutomaticAbilities)
                {
                    if (ability.CooldownRemaining > 0 || actor.Energy < ability.Number("cost_mp")) continue;
                    var recipient = SkillTarget(actor, ability.Skill, opponents, true);
                    if (recipient == null) continue;
                    Cast(actor, recipient, ability.Skill, false);
                    ability.CooldownRemaining = ability.Number("cd");
                    return;
                }
            }
            bool ready = actor.GlobalTimer <= 0 && actor.AttackTimer <= 0;
            var target = SkillTarget(actor, actor.BasicSkill, opponents, ready);
            if (target != null && ready)
            {
                Cast(actor, target, actor.BasicSkill, false);
                return;
            }
            ApproachBasicTarget(actor,opponents,target,dt);
        }

        private void ApproachBasicTarget(BattleFighter actor,List<BattleFighter> opponents,BattleFighter target,float dt)
        {
            if (actor.Displacement != null || stepNumber<actor.PetRootUntil) return;
            // Out of range, move toward an eligible target without consuming a targeting roll.
            target ??= SkillTarget(actor, actor.BasicSkill, opponents, false, approach: true);
            if (target == null) return;
            float distance = Distance(actor, target);
            float range = DomainMath.Max(1, actor.BasicSkill.Fields.Number("max_range"));
            if (distance > range + 0.01f)
            {
                // Preserve the walking lane while closing horizontal distance. A short-reach fighter may
                // need to cross lanes to reach an isolated opponent.
                float dx = target.PositionX - actor.PositionX;
                float dy = target.PositionY - actor.PositionY;
                float horizontalReach = DomainMath.Sqrt(DomainMath.Max(0, range * range - dy * dy));
                if (DomainMath.Abs(dx) > horizontalReach + 0.01f)
                    actor.PositionX += DomainMath.Sign(dx) * DomainMath.Min(actor.Speed * dt, DomainMath.Abs(dx) - horizontalReach);
                else
                    actor.PositionY += DomainMath.Sign(dy) * DomainMath.Min(actor.Speed * dt, DomainMath.Max(0, DomainMath.Abs(dy) - range));
            }

        }

        internal bool ApproachDialoguePositions(float elapsed)
        {
            // The displayed party closes to its own skill ranges before the story starts.
            // Only movement runs here. The combat clock, resources and attack queues stay put.
            bool Move(BattleFighter actor)
            {
                if (!actor.IsAlive) return false;
                float x=actor.PositionX,y=actor.PositionY;
                ApproachBasicTarget(actor,Opponents(actor),null,(float)System.Math.Min(elapsed,Step));
                return actor.PositionX!=x || actor.PositionY!=y;
            }
            while (elapsed>.0001f)
            {
                bool moved=false;
                foreach (var hero in heroes) moved|=Move(hero);
                foreach (var enemy in enemies) moved|=Move(enemy);
                if (!moved) return true;
                elapsed-=DomainMath.Min(elapsed,(float)Step);
            }
            return false;
        }

        private bool TryCastUltimate(BattleFighter actor, List<BattleFighter> opponents)
        {
            var skill = actor.ManualSkill;
            if (skill == null) return false;
            var target = SkillTarget(actor, skill, opponents, true);
            if (target == null || Distance(actor, target) > skill.Fields.Number("max_range") + 0.01f) return false;
            Cast(actor, target, skill, true);
            return true;
        }

        private bool CanTargetUltimate(BattleFighter actor)
        {
            if (Status != BattleStatus.Running) return false;
            var target = SkillTarget(actor, actor.ManualSkill, Opponents(actor), false);
            return target != null && Distance(actor, target) <= actor.ManualSkill.Fields.Number("max_range") + 0.01f;
        }

        private void Cast(BattleFighter actor, BattleFighter target, FighterSkill skill, bool ultimate)
        {
            var fields = skill.Fields;
            bool basic = skill.Id == actor.BasicSkill.Id;
            int variant = basic ? 1 + actor.BasicCount++ % 3 : 1;
            string action = fields.Text("actions[" + variant + "]");
            if (action.Length == 0) action = fields.Text("actions[1]");
            var clip = BattleTimings.Find(actor.Rig, action);
            actor.CastGeneration++;
            float speed = fields.Number("damage_type") == 2 && actor.SlowRemaining > 0
                ? DomainMath.Max(0.1f, 1 + actor.GetAttribute("MAGIC_SPEEDER") / 100) : 1;
            actor.CastTime = (clip?.duration ?? 0) / speed;
            actor.AudioAction = action;
            actor.AudioActionSpeed = speed;
            float globalCooldown = fields.Number("global_cd");
            actor.GlobalTimer = globalCooldown;
            actor.AttackTimer = basic ? fields.Number("cd") : actor.AttackTimer;
            if (ultimate) actor.UltimateTimer = fields.Number("cd");
            float gain = EpisodeBasicEnergyOnRelease(actor, skill) ? 0 : fields.Number("gain_mp") * EnergyGainMultiplier(actor);
            actor.Energy = DomainMath.Clamp(actor.Energy - fields.Number("cost_mp") + gain, 0, actor.MaxEnergy);
            Emit(ultimate ? BattleEventKind.Ultimate : BattleEventKind.Attack, actor, target, 0, skill.Id);
            if (UsePhysicalAccuracy && skill.Id==5780)
            {
                ScheduleJokerRupture(actor,target,skill,clip);
                return;
            }
            int hitCount = clip?.times.Length ?? 1;
            for (int index = 0; index < hitCount; index++)
            {
                float delay = clip == null ? 0 : clip.times[index] / speed;
                impacts.Add(new Impact { actor = actor, target = target, skill = skill, generation = actor.CastGeneration,
                    index = index, due = stepNumber + (long)Math.Ceiling(delay / Step - 1e-5) });
            }
        }

        private void ResolveImpacts()
        {
            for (int i = 0; i < impacts.Count;)
            {
                var impact = impacts[i];
                if (impact.due > stepNumber) { i++; continue; }
                impacts.RemoveAt(i);
                if (impact.skill.Id == RavenFlock && impact.index > 0)
                {
                    // A launched flock continues while the caster starts a later action.
                    if (impact.actor.IsAlive) ResolveRavenFlock(impact);
                    continue;
                }
                if (arena == null)
                {
                    if (!impact.actor.IsAlive || impact.actor.CastGeneration != impact.generation) continue;
                }
                else if (impact.actor.ArenaImpactGeneration != impact.generation) continue;
                if (impact.index == 0 && EpisodeBasicEnergyOnRelease(impact.actor, impact.skill))
                    CreditEpisodeEnergy(impact.actor, impact.skill.Fields.Number("gain_mp") * EnergyGainMultiplier(impact.actor));
                if (impact.index == 0 && impact.actor.UnitId == 3) ReleaseFlameRitual(impact);
                if (impact.skill.Id == EnchantressVolley && UsesEnchantressVolley)
                {
                    ResolveEnchantressVolleyShot(impact);
                    continue;
                }
                if (impact.skill.Id == NosferatuBats && UsesNosferatuBats)
                {
                    if (impact.actor.IsAlive) ReleaseNosferatuBats(impact);
                    continue;
                }
                if (UsePhysicalAccuracy && impact.skill.Id==5780)
                {
                    ResolveJokerRupture(impact);
                    continue;
                }
                if (impact.skill.Id == 5500 && (arena==null || arena.RulesVersion>=14))
                {
                    ResolveCatSpyTripleShot(impact);
                    continue;
                }
                if (IsFirstEpisodeBow(impact) || UsesEarlyHomingSkill(impact.skill.Id) ||
                    impact.skill.Id == 102 || impact.skill.Id == 5472 || impact.skill.Id==5823 && (arena==null || arena.RulesVersion>=14) ||
                    IsPeriodicProjectile(impact) || UsesPiercingSpells && IsPiercingSpell(impact.skill.Id))
                {
                    LaunchProjectile(impact);
                    continue;
                }
                if (impact.skill.Id == RavenFlock)
                {
                    ResolveRavenFlock(impact);
                    continue;
                }
                if (impact.skill.Id == NightKingSummons)
                {
                    RaiseIceSkeletons(impact.actor);
                    continue;
                }
                if (impact.skill.Id == MerlinLightBeam)
                {
                    ResolveLightBeam(impact);
                    continue;
                }
                if (UsesSingleLinkSpells && IsSingleLinkSpell(impact.skill.Id))
                {
                    ResolveSingleLinkSpell(impact);
                    continue;
                }
                if (impact.skill.Id == IroncladClaws)
                {
                    ApplyIroncladStrike(impact);
                    continue;
                }
                var fields = impact.skill.Fields;
                bool heal = fields.Number("damage_type") == 3;
                bool friendly = heal || fields.Number("affected_camp") == 1;
                var targets = friendly ? Allies(impact.actor) : Opponents(impact.actor);
                var target = impact.target;
                bool selfOrigin = target == impact.actor && fields.Text("aoe_origin") == "self";
                if (!selfOrigin && target != null && (target.CombatEnemySide == impact.actor.CombatEnemySide) != friendly) continue;
                if (impact.skill.Id == 20)
                {
                    // Arrow's volley can continue across the surviving enemies.
                    if (targets.Count == 0) continue;
                    var start = impact.index % targets.Count;
                    target = null;
                    for (int offset = 0; offset < targets.Count; offset++)
                    {
                        var candidate = targets[(start + offset) % targets.Count];
                        if (candidate.IsAlive && Distance(impact.actor, candidate) <= fields.Number("max_range") + 0.01f)
                        { target = candidate; break; }
                    }
                }
                if (target == null) continue;
                ResolveImpactArea(impact, target, targets, impact.actor.CombatEnemySide, friendly, heal);
            }
        }

        private void ResolveImpactArea(Impact impact, BattleFighter target, List<BattleFighter> targets,
            bool sourceSide, bool friendly, bool heal, BattleProjectile shot = null)
        {
            var fields = impact.skill.Fields;
            float radius = impact.actor.TryGetAbility(impact.skill.Id, out var ability)
                ? ability.Number("aoe_radius") : fields.Number("aoe_radius");
            var form = fields.Text("aoe_form");
            if (radius <= 0 || form.Length == 0)
            {
                if (target.IsAlive) ApplyImpact(impact, target, heal, projectile: shot);
                return;
            }
            var origin = fields.Text("aoe_origin") == "self" ? impact.actor : target;
            float facingX = target.PositionX - impact.actor.PositionX;
            float facingY = target.PositionY - impact.actor.PositionY;
            if (facingX == 0 && facingY == 0) facingX = sourceSide ? -1 : 1;
            foreach (var candidate in targets)
            {
                bool casterSide = shot == null ? impact.actor.CombatEnemySide : sourceSide;
                if ((candidate.CombatEnemySide == casterSide) != friendly) continue;
                if (!candidate.IsAlive || Distance(origin, candidate) > radius + 0.01f) continue;
                if (form == "halfcircle" && (candidate.PositionX-origin.PositionX)*facingX +
                    (candidate.PositionY-origin.PositionY)*facingY < 0) continue;
                ApplyImpact(impact, candidate, heal, projectile: shot);
            }
        }

        private void ApplyImpact(Impact impact, BattleFighter target, bool heal, BattleFighter beamOrigin = null,
            BattleProjectile projectile = null, float? triggeredPower = null, bool execute = false, int? damageTypeOverride = null,
            BatStrikeSource? bats = null)
        {
            var actor = impact.actor;
            var skill = impact.skill;
            var fields = skill.Fields;
            int damageType=damageTypeOverride ?? (int)fields.Number("damage_type");
            actor.TryGetAbility(skill.Id, out var ability);
            if (ability != null && ability.HasPeriodicEffect && !ability.PeriodicEffect.HasDirectHit)
            {
                ApplyPeriodicEffect(actor, target, ability);
                return;
            }
            float baseValue = ability?.Number("base_value") ?? fields.Number("base_value");
            float coefficient = ability?.Number("plus_mul") ?? fields.Number("plus_mul");
            float power = triggeredPower ?? projectile?.Power ?? (baseValue + coefficient * actor.GetAttribute(fields.Text("plus_attr")));
            // Measured on two first clears. The L1 fire arrow hits the rear pair for 29/28,
            // then 14/14 in the final wave. Published NPC rank stats alone overstate these hits.
            bool tutorialEnemyStrike = introductoryEpisode && actor.IsEnemy && !heal &&
                !triggeredPower.HasValue && (damageType == 1 || damageType == 2);
            if (tutorialEnemyStrike) power = baseValue + (power - baseValue) * .683f;
            if (introductoryEpisode && !actor.IsEnemy && skill.Id==actor.BasicSkill.Id && !triggeredPower.HasValue)
                power *= .72f; // The opening melee skeleton takes three visible hits totaling its 117 HP.
            if (UseCriticalHits) power += CatSpyTripleShotBonus(actor, skill.Id);
            if (skill.Id == 392)
            {
                ChangeEnergy(actor, target, DomainMath.Round(power), skill.Id);
                return;
            }
            if (skill.Id == 163)
            {
                float available = DomainMath.Min(target.Energy, DomainMath.Round(power));
                float amount = DomainMath.Min(available, actor.MaxEnergy - actor.Energy);
                if (amount > 0)
                {
                    ChangeEnergy(actor, target, -amount, skill.Id);
                    ChangeEnergy(actor, actor, amount, skill.Id);
                }
                return;
            }
            if (damageType == 0 || power <= 0)
            {
                ApplyControl(impact, target, ability);
                return;
            }
            if (heal)
            {
                if (skill.Id==6030 && actor.TryGetAbility(MoonlightDodge,out var moonlight))
                    power+=moonlight.Number("script_args[1]");
                if (UseRecovery) power=DomainMath.Max(0,power+actor.GetAttribute("HEAL"));
                RestoreHealth(actor, target, DomainMath.Round(power), skill.Id);
                return;
            }
            bool immune = !execute && stage != null && IsTrialImmune(target,damageType);
            var wounds = skill.Id == RavenUltimate && !immune && !execute && !triggeredPower.HasValue &&
                actor.CombatEnemySide != target.CombatEnemySide ? actor.RavenEnergyWounds : null;
            if (wounds != null) power += RavenWoundsPower(actor);
            var injury = InjuryForContact(actor, target, skill, immune, execute, triggeredPower.HasValue);
            if (injury != null) power += InjuryContactBonus(actor, injury);
            if (UsePhysicalAccuracy && damageType==1 && !execute && !immune &&
                (bats?.EnemySide ?? projectile?.EnemySide ?? actor.CombatEnemySide)!=target.CombatEnemySide &&
                RollsPhysicalMiss(bats?.Hit ?? projectile?.HitRating ?? actor.GetAttribute("HIT"),target.GetAttribute("DODGE")))
            {
                Emit(BattleEventKind.Miss,actor,target,0,skill.Id,beamOrigin,projectile);
                if (skill.Id==5780) ApplyJokerMissSupport(impact,target);
                return;
            }
            // A bounded mitigation curve for this port. Physical and magical defense remain distinct.
            float defense = damageType == 2
                ? target.Resistance - (projectile?.Penetration ?? actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"))
                : target.Armor - (bats?.Penetration ?? projectile?.Penetration ?? actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
            // These strikes explicitly ignore both physical armour and magic resistance.
            if (skill.Id==5400 || skill.Id==6570 || skill.Id==7010) defense=0;
            if (triggeredPower.HasValue && damageType == 4) defense = 0;
            float waveMultiplier = damageType == 1 || tutorialEnemyStrike ? actor.PhysicalDamageMultiplier : 1f;
            int volleyShot = skill.Id == EnchantressVolley && UsesEnchantressVolley && !triggeredPower.HasValue && !execute
                ? impact.index + 1 : 0;
            bool critical = UseCriticalHits && !immune && !execute && (damageType == 1 || damageType == 2) &&
                (bats?.EnemySide ?? projectile?.EnemySide ?? actor.CombatEnemySide) != target.CombatEnemySide &&
                (volleyShot == 2 || volleyShot == 4 ||
                 RollsCritical(bats?.Critical ?? projectile?.CriticalRating ?? actor.GetAttribute(damageType == 1 ? "PHYSICAL_CRIT" : "MAGICAL_CRIT"),
                    ability?.Number("crit") ?? fields.Number("crit"), skill.Id));
            var modifier = UltimateModifierForContact(actor, target, skill, immune, execute, triggeredPower.HasValue);
            float parentPower = power, ordinary = 0, bypass = 0;
            bool bypassEligible = false;
            if (modifier != null)
            {
                UltimateDamageChannels(modifier.SkillId, modifier.Number("base_value"), modifier.Number("plus_mul"),
                    actor.GetAttribute(modifier.Skill.Fields.Text("plus_attr")), modifier.Number("script_args[1]"),
                    out ordinary, out bypass);
                bypassEligible = EligibleForUltimateBypass(modifier, target);
                if (!bypassEligible) bypass = 0;
                power += ordinary;
            }
            if (critical) power *= CriticalDamageMultiplier;
            float mitigated = power * waveMultiplier * 100 / (100 + DomainMath.Max(0, defense));
            UltimateDamageBreakdown breakdown = null;
            float combined = mitigated;
            if (modifier != null)
            {
                float bypassAmount = bypass * (critical ? CriticalDamageMultiplier : 1f) * waveMultiplier;
                combined += bypassAmount;
                breakdown = new UltimateDamageBreakdown(modifier.SkillId, bypassEligible, parentPower, ordinary, bypass,
                    DomainMath.Max(0, defense), mitigated, bypassAmount);
            }
            float damage = DomainMath.Max(1, DomainMath.Round(combined));
            if (execute) damage = target.Health;
            var earlyShot = projectile != null && projectile.IsEarlyHoming ? projectile : null;
            if (immune)
            {
                Emit(BattleEventKind.Absorb, actor, target, damage, skill.Id, projectile:earlyShot, volleyShotNumber:volleyShot);
                damage = 0;
            }
            else if (damageType == 1 && target.PhysicalShield > 0)
            {
                float absorbed = DomainMath.Min(damage, target.PhysicalShield);
                target.PhysicalShield -= absorbed;
                damage -= absorbed;
                Emit(BattleEventKind.Absorb, actor, target, absorbed, skill.Id, projectile:earlyShot, ultimateModifier:breakdown, volleyShotNumber:volleyShot);
            }
            damage = DomainMath.Min(target.Health, damage);
            if (damage >= target.Health) target.DeathEffect?.CaptureFinalPower(target);
            float healthBefore = target.Health;
            target.Health -= damage;
            if (UseRecovery) damage=healthBefore-target.Health;
            target.Energy = DomainMath.Min(target.MaxEnergy, target.Energy +
                damage / target.MaxHealth * target.EnergyOnDamage * EnergyGainMultiplier(target));
            if (!immune) Emit(BattleEventKind.Damage, actor, target, damage, skill.Id, beamOrigin, projectile,
                isCritical: critical && damage > 0, ultimateModifier:breakdown, volleyShotNumber:volleyShot);
            if (bats.HasValue)
            {
                if (damage > 0 && actor.IsAlive) RestoreHealth(actor, actor, damage, skill.Id, isLifeSteal:true);
            }
            else ApplyLifeSteal(actor, target, skill, damageType, damage, projectile, execute);
            if (skill.Id == 180 && actor.IsAlive && !immune) RestoreHealth(actor, actor, damage, skill.Id);
            if (skill.Id == 5733 && actor.IsAlive && ability != null)
                RestoreHealth(actor, actor, ability.Number("script_args[1]"), skill.Id);
            if (!target.IsAlive) { target.Displacement = null; Emit(BattleEventKind.Death, actor, target, 0, skill.Id); return; }
            if (wounds != null && damage > 0) TryBurnRavenEnergy(actor,target,wounds);
            if (injury != null && damage > 0) ApplyUltimateInjury(actor,target,injury,damageType);
            if (ability != null && ability.HasPeriodicEffect) ApplyPeriodicEffect(actor, target, ability);
            if (ApplyStunningStrike(impact,target,ability,immune)) return;
            ApplyControl(impact, target, ability, earlyShot);
            if (IsKnockbackStrike(skill.Id) || UsesSingleLinkSpells && skill.Id == 1000012) BeginDisplacement(impact, target);
        }

        private void RestoreHealth(BattleFighter actor, BattleFighter target, float amount, int skillId,
            bool isRecovery=false, bool isLifeSteal=false, bool isWaveRecovery=false)
        {
            float modifier = target.GetAttribute("HEAL_MOD");
            if (modifier != 0) amount = DomainMath.Round(amount * DomainMath.Max(0, 1 + modifier));
            float restored = DomainMath.Min(target.MaxHealth - target.Health, amount);
            if ((isRecovery || isLifeSteal || isWaveRecovery) && (restored <= 0 || !target.IsAlive)) return;
            float before=target.Health;
            target.Health += restored;
            if (UseRecovery) restored=target.Health-before;
            if (restored==0 && (isRecovery || isLifeSteal || isWaveRecovery)) return;
            var effect = isWaveRecovery ? ResourceEffect.WaveRecovery : isRecovery ? ResourceEffect.Recovery :
                isLifeSteal ? ResourceEffect.LifeSteal : ResourceEffect.None;
            Emit(BattleEventKind.Heal, actor, target, restored, skillId, resourceEffect:effect);
        }

        private void ChangeEnergy(BattleFighter actor,BattleFighter target,float delta,int skillId,bool isRecovery=false,
            bool isWaveRecovery=false)
        {
            float before=target.Energy;
            target.Energy=DomainMath.Clamp(before+delta,0,target.MaxEnergy);
            if(target.Energy!=before) Emit(BattleEventKind.Energy,actor,target,target.Energy-before,skillId,
                resourceEffect:isWaveRecovery ? ResourceEffect.WaveRecovery : isRecovery ? ResourceEffect.Recovery : ResourceEffect.None);
        }

        private void ApplyControl(Impact impact, BattleFighter target, BattleAbility ability, BattleProjectile shot = null)
        {
            var actor = impact.actor;
            var skill = impact.skill;
            int buff = (int)skill.Fields.Number("buff_id");
            if(skill.Id==10020 && buff==1004 && actor.UnitId==117 && stage?.Id==1)
            {
                // The visible aura lasts at least 4.4 seconds before its recipient dies in the reference.
                const float observedHasteWindow=5;
                target.LichHasteRemaining=observedHasteWindow;
                Emit(BattleEventKind.Haste,actor,target,observedHasteWindow,skill.Id);
                return;
            }
            if (buff == 33)
            {
                // Published physical shield, ten seconds and 250 absorption before slot growth.
                target.PhysicalShield = 250 + (ability?.Number("shield_value") ?? 0);
                target.ShieldRemaining = 10;
                Emit(BattleEventKind.Shield, actor, target, target.PhysicalShield, skill.Id);
                return;
            }
            if (buff == 10)
            {
                target.SlowRemaining = DomainMath.Max(5, target.SlowRemaining);
                Emit(BattleEventKind.Slow, actor, target, 5, skill.Id, projectile:shot);
                return;
            }
            float threshold = ability?.Number("script_args[6]") ?? skill.Fields.Number("script_args[6]");
            if (skill.Id == 453 && ability != null) threshold = DomainMath.Max(threshold, ability.Number("base_value"));
            if (buff == 1010 && ability != null) threshold = ability.Number("base_value");
            // Unlike the level-probed stuns, AccFang and GnomeBerserk have no level_check_probe.
            bool introductoryBossStun = introductoryEpisode && actor.IsEnemy && actor.UnitId == 19 && skill.Id == 190 && buff == 7;
            if (buff != 14 && buff != 52 && !introductoryBossStun && target.Level > threshold) return;
            if (skill.Id == 320 && actor.IsAlive)
            {
                float x = actor.PositionX, y = actor.PositionY;
                actor.PositionX = target.PositionX;
                actor.PositionY = target.PositionY;
                target.PositionX = x;
                target.PositionY = y;
                Emit(BattleEventKind.Exchange, actor, target, 0, skill.Id);
                return;
            }
            switch (buff)
            {
                case 3: case 5: case 6: case 7: case 14: case 18: case 35: case 52: case 258: case 1010:
                    float seconds = StunSeconds(buff);
                    target.StunRemaining = DomainMath.Max(target.StunRemaining, seconds);
                    target.CastGeneration++;
                    target.CastTime = 0;
                    Emit(BattleEventKind.Stun, actor, target, seconds, skill.Id, projectile:shot);
                    break;
                case 21:
                    target.SilenceRemaining = DomainMath.Max(target.SilenceRemaining, 4);
                    Emit(BattleEventKind.Silence, actor, target, 4, skill.Id);
                    break;
                case 32:
                    target.CharmRemaining = DomainMath.Max(target.CharmRemaining, 3);
                    target.SilenceRemaining = DomainMath.Max(target.SilenceRemaining, 3);
                    target.CastGeneration++;
                    target.CastTime = 0;
                    Emit(BattleEventKind.Charm, actor, target, 3, skill.Id);
                    break;
                case 68:
                    // The public buff records MAGIC_SPEEDER -60 for three seconds.
                    target.SlowRemaining = DomainMath.Max(target.SlowRemaining, 3);
                    Emit(BattleEventKind.Slow, actor, target, 3, skill.Id);
                    break;
            }
        }

        private static float StunSeconds(int buff)
        {
            switch (buff)
            {
                case 3: return 0.8f;
                case 5: return 1;
                case 6: return 3;
                case 7: case 1010: return 5;
                case 14: case 18: return 2;
                case 35: return 0.3f;
                case 52: return 4.5f;
                case 258: return 6;
                default: return 0;
            }
        }

        private static bool AnyAlive(List<BattleFighter> group)
        {
            foreach (var fighter in group) if (fighter.IsAlive) return true;
            return false;
        }

        private static float Distance(BattleFighter a, BattleFighter b)
        {
            float x = a.PositionX - b.PositionX, y = a.PositionY - b.PositionY;
            return DomainMath.Sqrt(x * x + y * y);
        }

        private void Finish(BattleStatus outcome)
        {
            Status = outcome;
            if (arena==null || arena.RulesVersion>=12)
            {
                ClearCompanionWave(leftPet);
                ClearCompanionWave(rightPet);
            }
            impacts.Clear();
            periodicEffects.Clear();
            ClearProjectiles();
            if (hasKnockback) ClearDisplacements();
            if (summonSerial > 0) UpdateSummonRosters(endEncounter: true);
            Emit(BattleEventKind.Finished, null, null);
        }

        private float EnergyGainMultiplier(BattleFighter fighter) => arena != null || fighter.IsEnemy ? 1 : stage.EnergyGainMultiplier;

        private void Emit(BattleEventKind kind, BattleFighter actor, BattleFighter target, float amount = 0, int skillId = 0,
            BattleFighter beamOrigin = null, BattleProjectile projectile = null, bool isPeriodic = false, bool isCritical = false,
            ResourceEffect resourceEffect = ResourceEffect.None, UltimateDamageBreakdown ultimateModifier = null, int volleyShotNumber = 0)
        {
            if (UseCriticalHits && kind == BattleEventKind.Death) CreditCatSpyFinisher(actor, target, skillId);
            if (introductoryEpisode && kind == BattleEventKind.Death && actor != null && actor.IsAlive &&
                !actor.IsEnemy && !actor.IsSummon && target != null && target.IsEnemy && !target.IsSummon)
                CreditEpisodeEnergy(actor, 300);
            EventRaised?.Invoke(new BattleEvent(kind, actor, target, amount, skillId, beamOrigin, projectile,
                isPeriodic, isCritical, resourceEffect, ultimateModifier, volleyShotNumber));
            if (!hasDeathEffects || target == null) return;
            if ((kind == BattleEventKind.Damage || kind == BattleEventKind.Absorb) && actor != null &&
                actor.CombatEnemySide != target.CombatEnemySide) actor.DeathEffect?.RememberTarget(target);
            if (kind == BattleEventKind.Death) QueueDeathEffects(target, actor);
        }
    }
}
