using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;
namespace BattleArena.Pets
{
    [Serializable] public sealed class PetProgress
    {
        public int id, level, rank, stars, ownerHeroId, connectionLevel, equippedMask;
        public long experience;
        public int[] skillLevels;

        public int SkillLevel(PetDefinition definition,int slot)
        {
            if (slot==4) return connectionLevel;
            return Math.Max(definition.SkillInitialLevels[slot],
                skillLevels!=null && slot<skillLevels.Length ? skillLevels[slot] : 0);
        }

        public CampaignPetLoadout BattleLoadout(PetDefinition definition)
        {
            int UnlockedLevel(int slot) => rank >= definition.SkillUnlockRanks[slot] ? SkillLevel(definition,slot) : 0;
            return new CampaignPetLoadout(id,rank,level,stars,equippedMask,UnlockedLevel(0),
                UnlockedLevel(1),UnlockedLevel(2),UnlockedLevel(3));
        }
    }

    [Serializable] public sealed class PetLedger
    {
        public bool initialized;
        public long summonStones, powerScrolls, revision;
        public int activePetId;
        public List<PetProgress> roster = new List<PetProgress>();
        public string rollSeed, lastCommand;
        public long lastCommandRevision = -1;
        public ItemQuantity[] lastSphereDrops;
    }

    public sealed class PetGearOption
    {
        public int Index, EquipmentId, RequiredLevel, GoldCost, ScrollCost;
        public string Name, Reason;
        public bool Equipped;
    }

    public sealed class PetOptions
    {
        public PetDefinition Definition;
        public PetProgress Record;
        public long StonesOwned, EvolutionGold;
        public int RecruitStones, EvolutionStones, ExperienceRequired, TrainItemId, TrainItemCount, TrainExperience;
        public int RankLevelNeeded, ConnectionScrolls;
        public long Revision;
        public string RecruitReason, EvolveReason, TrainReason, PromoteReason, ConnectionReason;
        public PetGearOption[] Slots;
    }
}
