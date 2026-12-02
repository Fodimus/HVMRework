using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;

namespace BattleArena
{
    internal sealed class CampaignPotions
    {

        readonly CampaignGame core;
        internal CampaignPotions(CampaignGame core) => this.core = core;
        internal bool potionsFromSkills;

        internal void OpenHeroExperience()
        {
            potionsFromSkills=core.current==CampaignGameScreen.Skills;
            ShowHeroExperience();
        }

        internal void ShowHeroExperience()
        {
            var hero=core.progress.Profile.Hero(core.inspectingHero);
            if(hero==null || !core.fighters.TryGetFighter(core.inspectingHero,out var fighter)) return;
            core.current=CampaignGameScreen.Potions;
            var catalog=ItemCatalog.Load();
            var cards=core.progress.HeroPotions.GetHeroPotions(core.inspectingHero).Select(p=>
            {
                catalog.TryGetItem(p.ItemId,out var item);
                return new PotionCard {Id=p.ItemId,Name=p.Name,Experience=p.Experience,Owned=p.Owned,
                    CanUse=p.CanUse,Reason=p.UnavailableReason,Icon=core.ItemIcon(item)};
            }).ToArray();
            core.view.HeroExperienceView.ShowExperience(core.ProfileText(),fighter.DisplayName,core.CampaignCollection.OwnedHeroPortrait(core.inspectingHero),hero.level,hero.experience,
                core.progress.HeroExperienceRequired(hero.level),cards);
        }

        internal void UsePotion(int itemId)
        {
            if(core.current!=CampaignGameScreen.Potions) return;
            try { core.progress.HeroPotions.UseHeroPotion(core.inspectingHero,itemId); ShowHeroExperience(); }
            catch(Exception failure) { core.ShowError(failure); }
        }
    }
}
