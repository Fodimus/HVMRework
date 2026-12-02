using System;
using BattleArena.Collection;
namespace BattleArena.Progression
{
    internal sealed class HeroAppearanceProgressComponent
    {

        readonly PlayerJourney core;
        internal HeroAppearanceProgressComponent(PlayerJourney core) => this.core = core;

        // client/config.lua and the hero card apply this gate to the entire wardrobe.
        // An explicit choice in an older Unity save preserves that player's access.
        public bool CanViewHeroWardrobe => core.teamLevel>=15 || core.skinsUnlocked ||
            core.heroes.Exists(hero=>!string.IsNullOrEmpty(hero.selectedAppearance));
    }

    internal sealed class HeroProgressHeroAppearanceProgress
    {

        readonly HeroProgress core;
        internal HeroProgressHeroAppearanceProgress(HeroProgress core) => this.core = core;

        // The three starters wear these costumes in both the opening battle and
        // the owned cards captured after it. Older profiles have no saved choice.
        public static bool HasStarterCostume(int id) => id is 1 or 2 or 45;

        public string CurrentAppearance(HeroAppearanceSet looks)
        {
            if(looks==null || looks.unitId!=core.unitId) return null;
            if(!HasStarterCostume(core.unitId) || core.selectedAppearance==looks.baseKey) return looks.baseKey;
            return looks.baseKey+"_rare_1";
        }

        public bool CanWear(HeroAppearanceSet looks,string key) => looks!=null && looks.unitId==core.unitId &&
            (key==looks.baseKey || HasStarterCostume(core.unitId) && key==looks.baseKey+"_rare_1");
    }

    internal sealed class HeroAppearanceProgress
    {

        readonly CampaignProgress core;
        internal HeroAppearanceProgress(CampaignProgress core) => this.core = core;
        public void WearHeroAppearance(int id,string key)
        {
            if(!HeroAppearanceCatalog.Load().TryGetHero(id,out var looks)) throw new InvalidOperationException("Облик не найден.");
            core.Profile=core.store.Change(p=>
            {
                var hero=p.Hero(id);
                if(hero==null || !hero.HeroProgressHeroAppearanceProgress.CanWear(looks,key) || CampaignProgress.Pending(p))
                    throw new InvalidOperationException("Сейчас этот облик недоступен.");
                hero.selectedAppearance=key;
            });
        }
    }
}
