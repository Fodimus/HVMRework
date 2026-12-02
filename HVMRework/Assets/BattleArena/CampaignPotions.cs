using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;

namespace BattleArena
{
    internal sealed class CampaignPotions
    {

        readonly CampaignScene core;
        internal CampaignPotions(CampaignScene core) => this.core = core;
        internal bool potionsFromSkills;

        internal void OpenHeroExperience()
        {
            potionsFromSkills=core.current==CampaignScreen.Skills;
            ShowHeroExperience();
        }

        internal void ShowHeroExperience()
        {
            var hero=core.progress.Profile.Hero(core.inspectingHero);
            if(hero==null || !core.fighters.TryGetFighter(core.inspectingHero,out var fighter)) return;
            core.current=CampaignScreen.Potions;
            var catalog=ItemCatalog.Load();
            var cards=core.progress.HeroPotions.GetHeroPotions(core.inspectingHero).Select(p=>
            {
                catalog.TryGetItem(p.ItemId,out var item);
                return new PotionCard {Id=p.ItemId,Name=p.Name,Experience=p.Experience,Owned=p.Owned,
                    CanUse=p.CanUse,Reason=p.UnavailableReason,Icon=core.HeroCards.ItemIcon(item)};
            }).ToArray();
            core.view.HeroExperienceView.ShowExperience(core.CampaignFlow.ProfileText(),fighter.DisplayName,core.CampaignCollection.OwnedHeroPortrait(core.inspectingHero),hero.level,hero.experience,
                core.progress.HeroExperienceRequired(hero.level),cards);
        }

        internal void UsePotion(int itemId)
        {
            if(core.current!=CampaignScreen.Potions) return;
            try { core.progress.HeroPotions.UseHeroPotion(core.inspectingHero,itemId); ShowHeroExperience(); }
            catch(Exception failure) { core.CampaignFlow.ShowError(failure); }
        }
    }
}
