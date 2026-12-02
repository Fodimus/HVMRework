using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Pets;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignHeroOverview
    {

        readonly CampaignGame core;
        internal CampaignHeroOverview(CampaignGame core) => this.core = core;
        internal HeroOverviewPage ReadHeroOverview(FighterDefinition fighter,HeroProgress hero)
        {
            var profile=core.progress.Profile;
            var pets=PetCatalog.Load();
            var choices=(profile.pets?.roster ?? Enumerable.Empty<PetProgress>())
                .Where(p=>p.level>0 && pets.TryGet(p.id,out var def) && def.CanHaveOwner(hero.unitId) &&
                    p.rank>=def.SkillUnlockRanks[4])
                .OrderByDescending(p=>p.level).ThenBy(p=>p.id)
                .Select(p=>new HeroBondPet
                {
                    Id=p.id,Level=p.level,Stars=p.stars,Owner=p.ownerHeroId,Name=pets.Get(p.id).Name,
                    OwnerName=p.ownerHeroId>0 && core.fighters.TryGetFighter(p.ownerHeroId,out var owner)?owner.DisplayName:"",
                    Portrait=core.Portrait(p.id)
                }).ToArray();
            long Currency(int type)=>profile.eventCurrencies?.Where(c=>c.type==type).Sum(c=>c.amount)??0;
            var page=new HeroOverviewPage
            {
                HeroId=hero.unitId,Name=fighter.DisplayName,Portrait=core.CampaignCollection.OwnedHeroPortrait(hero.unitId),
                StarterLook=core.CampaignCollection.UsesStarterAppearance(hero.unitId),
                Level=hero.level,Rank=hero.rank,Stars=hero.stars,Tags=HeroSkillDetails.ReadTags(fighter),
                Potential=hero.potential,Paragon=hero.paragon,
                HasParagon=fighter.UnitFields.TryGetText("paragon",out var group) && !string.IsNullOrEmpty(group),
                TrainedSkillLevels=core.CampaignSkillDetails.CollectionSkills(fighter).Where(s=>!s.Basic).Sum(s=>s.Level),
                PotentialUnlocked=profile.teamLevel>=HeroOverviewPage.PotentialTeamLevel,
                ParagonUnlocked=profile.teamLevel>=HeroOverviewPage.ParagonTeamLevel,
                Essence=Currency(46),Mana=Currency(44),RareMana=Currency(54),
                Pets=choices,BondedPet=choices.FirstOrDefault(p=>p.Owner==hero.unitId)
            };
            long revision=profile.pets?.revision??0;
            page.Open=tab=>
            {
                if(core.current!=CampaignGameScreen.CollectionHero || core.CampaignCollection.collectionHero!=hero.unitId) return;
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignGameScreen.HeroOverviewWindow,()=>core.CampaignCollection.ShowCollectionHero(hero.unitId));
                core.current=CampaignGameScreen.HeroOverviewWindow;
                core.view.CollectionOverviewView.ShowHeroOverviewWindow(page,tab,core.Back,petId=>
                {
                    if(core.current!=CampaignGameScreen.HeroOverviewWindow || core.CampaignCollection.collectionHero!=hero.unitId) return;
                    try
                    {
                        core.progress.HeroCompanionProgress.ChangeHeroCompanion(hero.unitId,petId,revision);
                        core.Back();
                    }
                    catch(InvalidOperationException error) { core.ShowError(error); }
                });
            };
            return page;
        }
    }
}
