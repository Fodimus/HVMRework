using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class CompanionPart
    {

        readonly BattleSession core;
        internal CompanionPart(BattleSession core) => this.core = core;
        internal CompanionState Companion(bool rightSide) => rightSide ? core.rightPet : core.leftPet;
        public BattleFighter PetActor(bool rightSide) => Companion(rightSide)?.Actor;
        public BattleFighter PetTarget(bool rightSide) => Companion(rightSide)?.Target;
        public int PetAuraSkillId(bool rightSide) => Companion(rightSide)?.AuraSkillId ?? 0;
        public float PetAuraStrength(bool rightSide) => Companion(rightSide)?.AuraPower ?? 0;

        public static float TaggedPetAuraPower(CampaignPetLoadout loadout,FighterDefinition definition,BattleAbility aura)
        {
            if (loadout==null || definition==null || aura==null || loadout.Id!=definition.UnitId ||
                definition.AssignedSkills.Count<4 || definition.AssignedSkills[3].SkillId!=aura.SkillId)
                throw new ArgumentException("The pet and its assigned aura must match.");
            float sourceAttribute=loadout.Attribute(definition,aura.Skill.Fields.Text("plus_attr"));
            return aura.Number("base_value")+aura.Number("plus_mul")*sourceAttribute;
        }
        public long PetLastCastTick(bool rightSide)
        {
            var pet=Companion(rightSide);
            return pet==null || pet.NextCast==pet.Interval ? -1 : pet.NextCast-pet.Interval;
        }
        public int PetRemainingSeconds(bool rightSide)
        {
            var pet = Companion(rightSide);
            if (pet == null) return 0;
            long due = pet.Target != null ? pet.Explodes : pet.NextCast;
            return (int)Math.Ceiling(Math.Max(0,due-core.stepNumber)/(double)BattleSession.ArenaTicksPerSecond);
        }

        public int CampaignPetId => core.leftPet?.Actor.UnitId ?? 0;
        public bool IsCampaignPet(BattleFighter actor) => actor != null && (actor == core.leftPet?.Actor || actor == core.rightPet?.Actor);
        public BattleFighter CampaignPetTarget => PetTarget(false);
        public bool HasArmedMine => CampaignPetTarget != null;
        public int PetSecondsRemaining => PetRemainingSeconds(false);

        internal void SetCampaignCompanion(CampaignPetLoadout pet) => core.leftPet = CreateCompanion(pet,false);

        internal CompanionState ReadArenaCompanion(CampaignPetLoadout pet, bool onRight, BinaryWriter writer)
        {
            if (core.arena.RulesVersion==11 && pet?.Id!=BombardierMine.PetId) pet=null;
            if (pet!=null && TaggedCompanionAuras.MinimumVersion(pet.Id)>core.arena.RulesVersion) pet=null;
            writer.Write(pet != null);
            if (pet == null) return null;
            if (core.arena.RulesVersion==11 && (pet.ThirdLevel!=0 || pet.AuraLevel!=0))
                pet=new CampaignPetLoadout(pet.Id,pet.Rank,pet.Level,pet.Stars,pet.EquippedMask,pet.PrimaryLevel,pet.SupportLevel);
            pet.ValidateArena(core.arena.RulesVersion);
            writer.Write(pet.Id);
            writer.Write(pet.Level);
            writer.Write(pet.Rank);
            writer.Write(pet.Stars);
            writer.Write(pet.EquippedMask);
            writer.Write(pet.PrimaryLevel);
            writer.Write(pet.SupportLevel);
            if (core.arena.RulesVersion>=12)
            {
                writer.Write(pet.ThirdLevel);
                writer.Write(pet.AuraLevel);
            }
            return CreateCompanion(pet,onRight);
        }

        internal CompanionState CreateCompanion(CampaignPetLoadout loadout, bool rightSide)
        {
            if (loadout==null || !CampaignPetLoadout.SupportsActivePet(loadout.Id,core.arena?.RulesVersion ?? BattleSession.CurrentRulesVersion)) return null;
            if (!core.catalog.TryGetFighter(loadout.Id,out var definition) || definition.AssignedSkills.Count!=5)
                throw new InvalidOperationException("Missing companion definition.");
            var pet = new CompanionState {
                Actor = new BattleFighter(core.catalog,definition,0,loadout.Level,loadout.Stars,rightSide,false,0,1,1,
                    null,default,_=>false,loadout.Rank),
                Loadout=loadout,Ingenuity=loadout.Attribute(definition,"INGENUITY"),Spirit=loadout.Attribute(definition,"SPIRIT"),
                Quickness=loadout.Attribute(definition,"QUICKNESS")
            };
            if (core.arena==null || core.arena.RulesVersion>=12) pet.Actor.PositionX=rightSide ? 400 : -400;
            string taggedAttribute=TaggedCompanionAuras.AttributeFor(loadout.Id);
            if (taggedAttribute.Length==0)
            {
                if (!core.catalog.TryGetSkill(definition.BasicSkillId,out pet.Skill) ||
                    !core.catalog.TryGetSkill(definition.AssignedSkills[1].SkillId,out pet.Support))
                    throw new InvalidOperationException("Missing companion skill assignment.");
                float interval=pet.Skill.Fields.Number("cost_mp_select["+DomainMath.Clamp(loadout.Stars,1,8)+"]");
                if (interval<=BombardierMine.DelaySeconds) throw new InvalidOperationException("Invalid pet interval.");
                pet.NextCast=pet.Interval=(long)Math.Round(interval*BattleSession.ArenaTicksPerSecond);
            }
            if (loadout.Id==BombardierMine.PetId)
            {
                pet.Mine=BombardierMine.Create(core.catalog,loadout.Rank,loadout.PrimaryLevel,loadout.SupportLevel,pet.Ingenuity,pet.Spirit);
                pet.Magnetic=CompanionAbility(pet,2,loadout.ThirdLevel);
            }
            var aura=CompanionAbility(pet,3,loadout.AuraLevel);
            if (taggedAttribute.Length!=0 && (loadout.AuraLevel<definition.AssignedSkills[3].Fields.Number("init_level") ||
                loadout.AuraLevel>loadout.Level)) aura=null;
            if (aura!=null)
            {
                pet.AuraSkillId=aura.SkillId;
                pet.AuraAttribute=aura.Skill.Fields.Text("passive_attr");
                pet.AuraTag=aura.Skill.Fields.Text("aura_tag");
                if (taggedAttribute.Length!=0 &&
                    (aura.SkillId!=loadout.Id*10+4 || pet.AuraAttribute!=taggedAttribute ||
                     string.IsNullOrEmpty(pet.AuraTag) || pet.AuraTag.Contains(";") ||
                     aura.Number("affected_camp")!=1 || aura.Number("target_camp")!=1 || aura.Number("active_type")!=3))
                    throw new InvalidOperationException("Invalid faction aura assignment for pet "+loadout.Id+".");
                pet.AuraPower=TaggedPetAuraPower(loadout,definition,aura);
            }
            return pet;
        }

        internal BattleAbility CompanionAbility(CompanionState pet,int slot,int level)
        {
            var assigned=pet.Actor.Definition.AssignedSkills[slot];
            if (level<=0 || pet.Loadout.Rank<assigned.Fields.Number("unlock",1)) return null;
            if (!core.catalog.TryGetSkill(assigned.SkillId,out var skill)) throw new InvalidOperationException("Missing pet slot.");
            return new BattleAbility(skill,assigned,slot,level);
        }

        internal void ClearCompanionWave(CompanionState pet)
        {
            if (pet==null) return;
            pet.Target=null;
            if (pet.Actor.UnitId==5104) core.ScreamerPart.ClearScreamerWave(pet);
            if (pet.Actor.UnitId==5105) core.OctopusPart.ClearOctopusWave(pet);
        }

        internal void AdvanceCompanion(CompanionState pet,List<BattleFighter> opponents)
        {
            if (pet.Skill==null) return;
            if (pet.Mine!=null) { AdvanceBombardier(pet,opponents); return; }
            if (pet.Actor.UnitId==5104) core.ScreamerPart.AdvanceScreamer(pet,opponents);
            else core.OctopusPart.AdvanceOctopus(pet,opponents);
            if (core.stepNumber<pet.NextCast || !opponents.Exists(t=>t.IsAlive && t.CombatEnemySide!=pet.Actor.CombatEnemySide)) return;
            pet.NextCast=core.stepNumber+pet.Interval;
            if (pet.Actor.UnitId==5104) core.ScreamerPart.CastScreamer(pet,opponents);
            else core.OctopusPart.CastOctopus(pet,opponents);
        }

        internal void AdvanceBombardier(CompanionState pet,List<BattleFighter> opponents)
        {
            if (pet.Target!=null && pet.Magnetic!=null) core.PetModifiersPart.AdvanceMagneticMine(pet,opponents);
            if (pet.Target != null && core.stepNumber >= pet.Explodes)
            {
                var center = pet.Target;
                pet.Target = null;
                core.Emit(BattleEventKind.PetMineExploded,pet.Actor,center,skillId:pet.Skill.Id);
                foreach (var target in opponents)
                {
                    if (!target.IsAlive || target.CombatEnemySide == pet.Actor.CombatEnemySide ||
                        !pet.Mine.Contains(center.PositionX,center.PositionY,target.PositionX,target.PositionY)) continue;
                    core.ApplyImpact(new Impact {actor=pet.Actor,skill=pet.Skill},target,false,triggeredPower:pet.Mine.BaseDamage);
                    if (target.IsAlive && pet.Mine.TankBonus>0 && target.Definition.UnitFields.Number("role")==2)
                        core.ApplyImpact(new Impact {actor=pet.Actor,skill=pet.Support},target,false,triggeredPower:pet.Mine.TankBonus);
                }
            }
            if (core.stepNumber < pet.NextCast) return;
            pet.Target=BombardierMine.SelectTarget(opponents, !pet.Actor.CombatEnemySide);
            if (pet.Target==null) return;
            pet.NextCast=core.stepNumber+pet.Interval;
            pet.Explodes=core.stepNumber+(long)Math.Round(BombardierMine.DelaySeconds*BattleSession.ArenaTicksPerSecond);
            core.Emit(BattleEventKind.PetMineArmed,pet.Actor,pet.Target,skillId:pet.Skill.Id);
        }

        internal void WritePetTimers(BinaryWriter writer, CompanionState pet)
        {
            if (pet==null) return;
            writer.Write(pet.NextCast);
            if (core.arena.RulesVersion>=12)
            {
                if (pet.Actor.UnitId==5104) core.ScreamerPart.WriteScreamerState(writer,pet);
                if (pet.Actor.UnitId==5105) core.OctopusPart.WriteOctopusState(writer,pet);
            }
            writer.Write(pet.Target!=null);
            if (pet.Target==null) return;
            writer.Write(pet.Explodes);
            writer.Write(pet.Target.IsEnemy);
            writer.Write(pet.Target.Slot);
            writer.Write(pet.Target.UnitId);
            writer.Write(pet.Target.PositionX);
            writer.Write(pet.Target.PositionY);
        }
    }

    internal sealed class CompanionState
        {
            public BattleFighter Actor, Target;
            public FighterSkill Skill, Support;
            public BombardierMine Mine;
            public long Interval, NextCast, Explodes;
            public CampaignPetLoadout Loadout;
            public float Ingenuity, Spirit, Quickness;
            public BattleAbility Magnetic;
            public string AuraAttribute, AuraTag;
            public int AuraSkillId;
            public float AuraPower;
            internal List<OctopusContact> OctopusContacts;
            internal OctopusValues Octopus;
            public ScreamerVolley Volley;
        [System.NonSerialized] BattleSessionOctopusComponent battleSessionOctopusComponentComponent;
        internal BattleSessionOctopusComponent BattleSessionOctopusComponent => battleSessionOctopusComponentComponent ??= new BattleSessionOctopusComponent(this);
        [System.NonSerialized] BattleSessionScreamer battleSessionScreamerComponent;
        internal BattleSessionScreamer BattleSessionScreamer => battleSessionScreamerComponent ??= new BattleSessionScreamer(this);
        }
}
