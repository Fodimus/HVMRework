using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Pets;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        HeroOverviewPage ReadHeroOverview(FighterDefinition fighter,HeroProgress hero)
        {
            var profile=progress.Profile;
            var pets=PetCatalog.Load();
            var choices=(profile.pets?.roster ?? Enumerable.Empty<PetProgress>())
                .Where(p=>p.level>0 && pets.TryGet(p.id,out var def) && def.CanHaveOwner(hero.unitId) &&
                    p.rank>=def.SkillUnlockRanks[4])
                .OrderByDescending(p=>p.level).ThenBy(p=>p.id)
                .Select(p=>new HeroBondPet
                {
                    Id=p.id,Level=p.level,Stars=p.stars,Owner=p.ownerHeroId,Name=pets.Get(p.id).Name,
                    OwnerName=p.ownerHeroId>0 && fighters.TryGetFighter(p.ownerHeroId,out var owner)?owner.DisplayName:"",
                    Portrait=Portrait(p.id)
                }).ToArray();
            long Currency(int type)=>profile.eventCurrencies?.Where(c=>c.type==type).Sum(c=>c.amount)??0;
            var page=new HeroOverviewPage
            {
                HeroId=hero.unitId,Name=fighter.DisplayName,Portrait=OwnedHeroPortrait(hero.unitId),
                StarterLook=UsesStarterAppearance(hero.unitId),
                Level=hero.level,Rank=hero.rank,Stars=hero.stars,Tags=HeroSkillDetails.ReadTags(fighter),
                Potential=hero.potential,Paragon=hero.paragon,
                HasParagon=fighter.UnitFields.TryGetText("paragon",out var group) && !string.IsNullOrEmpty(group),
                TrainedSkillLevels=CollectionSkills(fighter).Where(s=>!s.Basic).Sum(s=>s.Level),
                PotentialUnlocked=profile.teamLevel>=HeroOverviewPage.PotentialTeamLevel,
                ParagonUnlocked=profile.teamLevel>=HeroOverviewPage.ParagonTeamLevel,
                Essence=Currency(46),Mana=Currency(44),RareMana=Currency(54),
                Pets=choices,BondedPet=choices.FirstOrDefault(p=>p.Owner==hero.unitId)
            };
            long revision=profile.pets?.revision??0;
            page.Open=tab=>
            {
                if(current!=Screen.CollectionHero || collectionHero!=hero.unitId) return;
                RememberWindowOrigin(Screen.HeroOverviewWindow,()=>ShowCollectionHero(hero.unitId));
                current=Screen.HeroOverviewWindow;
                view.CollectionOverviewView.ShowHeroOverviewWindow(page,tab,Back,petId=>
                {
                    if(current!=Screen.HeroOverviewWindow || collectionHero!=hero.unitId) return;
                    try
                    {
                        progress.ChangeHeroCompanion(hero.unitId,petId,revision);
                        Back();
                    }
                    catch(InvalidOperationException error) { ShowError(error); }
                });
            };
            return page;
        }
    }
}
