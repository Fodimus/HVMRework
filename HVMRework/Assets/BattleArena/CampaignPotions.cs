using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool potionsFromSkills;

        void OpenHeroExperience()
        {
            potionsFromSkills=current==Screen.Skills;
            ShowHeroExperience();
        }

        void ShowHeroExperience()
        {
            var hero=progress.Profile.Hero(inspectingHero);
            if(hero==null || !fighters.TryGetFighter(inspectingHero,out var fighter)) return;
            current=Screen.Potions;
            var catalog=ItemCatalog.Load();
            var cards=progress.GetHeroPotions(inspectingHero).Select(p=>
            {
                catalog.TryGetItem(p.ItemId,out var item);
                return new PotionCard {Id=p.ItemId,Name=p.Name,Experience=p.Experience,Owned=p.Owned,
                    CanUse=p.CanUse,Reason=p.UnavailableReason,Icon=ItemIcon(item)};
            }).ToArray();
            view.HeroExperienceView.ShowExperience(ProfileText(),fighter.DisplayName,OwnedHeroPortrait(inspectingHero),hero.level,hero.experience,
                progress.HeroExperienceRequired(hero.level),cards);
        }

        void UsePotion(int itemId)
        {
            if(current!=Screen.Potions) return;
            try { progress.UseHeroPotion(inspectingHero,itemId); ShowHeroExperience(); }
            catch(Exception failure) { ShowError(failure); }
        }
    }
}
