using System;
using BattleArena.Collection;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public bool skinsUnlocked;

        // client/config.lua and the hero card apply this gate to the entire wardrobe.
        // An explicit choice in an older Unity save preserves that player's access.
        public bool CanViewHeroWardrobe => teamLevel>=15 || skinsUnlocked ||
            heroes.Exists(hero=>!string.IsNullOrEmpty(hero.selectedAppearance));
    }

    public sealed partial class HeroProgress
    {
        public string selectedAppearance;

        // The three starters wear these costumes in both the opening battle and
        // the owned cards captured after it. Older profiles have no saved choice.
        public static bool HasStarterCostume(int id) => id is 1 or 2 or 45;

        public string CurrentAppearance(HeroAppearanceSet looks)
        {
            if(looks==null || looks.unitId!=unitId) return null;
            if(!HasStarterCostume(unitId) || selectedAppearance==looks.baseKey) return looks.baseKey;
            return looks.baseKey+"_rare_1";
        }

        public bool CanWear(HeroAppearanceSet looks,string key) => looks!=null && looks.unitId==unitId &&
            (key==looks.baseKey || HasStarterCostume(unitId) && key==looks.baseKey+"_rare_1");
    }

    public sealed partial class CampaignProgress
    {
        public void WearHeroAppearance(int id,string key)
        {
            if(!HeroAppearanceCatalog.Load().TryGetHero(id,out var looks)) throw new InvalidOperationException("Облик не найден.");
            Profile=store.Change(p=>
            {
                var hero=p.Hero(id);
                if(hero==null || !hero.CanWear(looks,key) || Pending(p))
                    throw new InvalidOperationException("Сейчас этот облик недоступен.");
                hero.selectedAppearance=key;
            });
        }
    }
}
