using System;
using System.IO;
using BattleArena.Pets;

namespace BattleArena.Combat
{
    [Serializable]
    public sealed class ArenaPetBond
    {
        public int PetId, PetLevel, PetRank, Level;

        // Unity's inline serializer can materialize an empty object for an absent bond.
        internal bool HasValues => PetId!=0 || PetLevel!=0 || PetRank!=0 || Level!=0;

        internal PetDefinition Validate(int ownerId)
        {
            var catalog = PetCatalog.Load();
            if (!catalog.TryGet(PetId, out var pet) || PetLevel < 1 || PetLevel > catalog.MaxLevel(int.MaxValue) ||
                PetRank < pet.SkillUnlockRanks[4] || PetRank > catalog.MaxRank || Level < pet.SkillInitialLevels[4] ||
                Level > PetLevel || !pet.CanHaveOwner(ownerId))
                throw new ArgumentException($"Invalid pet bond {PetId} for hero {ownerId}.");
            for (int rank = 1; rank <= PetRank; rank++)
                if (PetLevel < catalog.MinimumLevelForRank(rank))
                    throw new ArgumentException($"Pet {PetId} cannot reach rank {PetRank} at level {PetLevel}.");
            return pet;
        }

        internal void Write(BinaryWriter writer)
        {
            writer.Write(PetId);
            writer.Write(PetLevel);
            writer.Write(PetRank);
            writer.Write(Level);
        }
    }
}
