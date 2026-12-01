using System;
using BattleArena.Pets;

namespace BattleArena.Combat
{
    // A companion acts outside the five hero slots. It is separate from the owner's passive bond.
    public sealed class CampaignPetLoadout
    {
        public readonly int Id, Rank, Level, Stars, EquippedMask, PrimaryLevel, SupportLevel, ThirdLevel, AuraLevel;

        public CampaignPetLoadout(int id,int rank,int level,int stars,int equippedMask,int primaryLevel,int supportLevel,
            int thirdLevel=0,int auraLevel=0)
        {
            Id=id; Rank=rank; Level=level; Stars=stars; EquippedMask=equippedMask;
            PrimaryLevel=primaryLevel; SupportLevel=supportLevel;
            ThirdLevel=thirdLevel; AuraLevel=auraLevel;
        }

        public float Attribute(FighterDefinition fighter,string key)
        {
            var rules=PetCatalog.Load();
            if (fighter.UnitId!=Id || !rules.TryGet(Id,out var pet) || Rank<1 || Rank>rules.MaxRank ||
                Level<1 || Stars<1 || Stars>15 || EquippedMask<0 || EquippedMask>63)
                throw new ArgumentException("Invalid campaign pet snapshot.");
            float value=fighter.UnitFields.Number(key)+Level*fighter.UnitFields.Number("INC_"+key+Stars);
            for (int rank=1;rank<=Rank;rank++)
                for (int slot=0;slot<6;slot++)
                {
                    if (rank==Rank && (EquippedMask & (1<<slot))==0) continue;
                    var gear=rules.Equipment(pet,rank,slot);
                    value+=key switch { "SPIRIT"=>gear.Spirit, "INGENUITY"=>gear.Ingenuity,
                        "QUICKNESS"=>gear.Quickness, _=>throw new ArgumentException("Unknown pet attribute.") };
                }
            return value;
        }

        public static bool SupportsTaggedAura(int id, int rulesVersion = BattleSession.CurrentRulesVersion) =>
            TaggedCompanionAuras.Supports(id, rulesVersion);

        public static bool SupportsActivePet(int id, int rulesVersion) =>
            rulesVersion >= 11 && id == BombardierMine.PetId || rulesVersion >= 12 && (id == 5104 || id == 5105)
            || SupportsTaggedAura(id, rulesVersion);

        internal void ValidateArena(int rulesVersion = BattleSession.CurrentRulesVersion)
        {
            var rules = PetCatalog.Load();
            if (!SupportsActivePet(Id,rulesVersion) || !rules.TryGet(Id,out var pet) || Rank < pet.InitialRank ||
                Rank > rules.MaxRank || Stars < pet.InitialStars || rules.Star(Stars) == null ||
                Level < 1 || Level > rules.MaxLevel(int.MaxValue) || EquippedMask < 0 || EquippedMask > 63 ||
                PrimaryLevel < pet.SkillInitialLevels[0] || PrimaryLevel > Level)
                throw new ArgumentException("Invalid active pet snapshot.");
            if (Rank < pet.SkillUnlockRanks[1] ? SupportLevel != 0 : SupportLevel < pet.SkillInitialLevels[1] || SupportLevel > Level)
                throw new ArgumentException("Invalid active pet supporting skill.");
            bool HasValidLevel(int slot, int skillLevel) =>
                rulesVersion < 12 || Rank < pet.SkillUnlockRanks[slot] ? skillLevel == 0 :
                    skillLevel >= pet.SkillInitialLevels[slot] && skillLevel <= Level;
            if (!HasValidLevel(2,ThirdLevel) || !HasValidLevel(3,AuraLevel))
                throw new ArgumentException("Invalid active pet third skill or aura.");
            for (int rank = 1; rank <= Rank; rank++)
            {
                if (Level < rules.MinimumLevelForRank(rank)) throw new ArgumentException("Invalid active pet rank.");
                for (int slot = 0; slot < 6; slot++)
                    if ((rank < Rank || (EquippedMask & (1 << slot)) != 0) && Level < rules.Equipment(pet,rank,slot).RequiredLevel)
                        throw new ArgumentException("Pet equipment requires a higher level.");
            }
        }
    }
}
