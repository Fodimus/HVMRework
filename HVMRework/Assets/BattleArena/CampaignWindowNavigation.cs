using System;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    internal sealed class CampaignWindowNavigation
    {

        readonly CampaignScene core;
        internal CampaignWindowNavigation(CampaignScene core) => this.core = core;
        internal         readonly WindowOrigins<CampaignScreen> windowOrigins = new WindowOrigins<CampaignScreen>();

        internal void RememberWindowOrigin(CampaignScreen destination, Action returnTo = null)
        {
            int hero = core.inspectingHero;
            windowOrigins.Remember(destination, returnTo ?? (core.current switch
            {
                CampaignScreen.Equipment => () => core.HeroEquipmentScreen.ShowEquipment(hero),
                CampaignScreen.City => core.CampaignNavigation.ShowCity,
                CampaignScreen.Arena => core.CampaignArena.OpenArena,
                CampaignScreen.World => core.CampaignNavigation.ShowWorldMap,
                CampaignScreen.Campaign => core.CampaignFlow.ShowCampaign,
                _ => (Action)core.CampaignNavigation.ReturnToMap
            }));
        }

        internal bool TryReturnFromWindow() => windowOrigins.TryReturn(core.current);
    }
}
