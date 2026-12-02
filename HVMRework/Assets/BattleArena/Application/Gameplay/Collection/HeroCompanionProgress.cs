using System;
using System.Linq;
using BattleArena.Pets;
namespace BattleArena.Progression
{
    internal sealed class HeroCompanionProgress
    {

        readonly CampaignProgress core;
        internal HeroCompanionProgress(CampaignProgress core) => this.core = core;
        // A selection in the hero's card can replace a bond. Validate both pets before
        // changing either, and record the whole swap under the pet module's single receipt.
        public void ChangeHeroCompanion(int heroId,int petId,long revision)
        {
            var catalog=PetCatalog.Load();
            core.PetProgressComponent.CommitPetCommand($"hero-owner/{heroId}/{petId}",revision,(profile,ledger)=>
            {
                if(profile.Hero(heroId)==null) throw new InvalidOperationException("Герой ещё не призван.");
                var previous=ledger.roster.FirstOrDefault(p=>p.ownerHeroId==heroId);
                var next=petId>0?profile.PlayerJourneyPetProgress.GetPet(petId):null;
                if(petId!=0 && (next==null || !catalog.TryGet(petId,out var def) ||
                    !def.CanHaveOwner(heroId) || next.rank<def.SkillUnlockRanks[4]))
                    throw new InvalidOperationException("Питомец не может создать связь с этим героем.");
                if(next!=null && next.ownerHeroId!=0 && next.ownerHeroId!=heroId)
                    throw new InvalidOperationException("У этого питомца уже есть хозяин.");
                if(previous==next) return;
                if(previous!=null)
                {
                    previous.ownerHeroId=0;
                    previous.connectionLevel=catalog.Get(previous.id).SkillInitialLevels[4];
                }
                if(next!=null)
                {
                    next.ownerHeroId=heroId;
                    next.connectionLevel=catalog.Get(next.id).SkillInitialLevels[4];
                }
            },allowOwnedBelowLevel:true);
        }
    }
}
