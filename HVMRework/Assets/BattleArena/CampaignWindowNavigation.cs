using System;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    internal sealed class CampaignWindowNavigation
    {

        readonly CampaignGame core;
        internal CampaignWindowNavigation(CampaignGame core) => this.core = core;
        internal         readonly WindowOrigins<CampaignGameScreen> windowOrigins = new WindowOrigins<CampaignGameScreen>();

        internal void RememberWindowOrigin(CampaignGameScreen destination, Action returnTo = null)
        {
            int hero = core.inspectingHero;
            windowOrigins.Remember(destination, returnTo ?? (core.current switch
            {
                CampaignGameScreen.Equipment => () => core.ShowEquipment(hero),
                CampaignGameScreen.City => core.CampaignNavigation.ShowCity,
                CampaignGameScreen.Arena => core.CampaignArena.OpenArena,
                CampaignGameScreen.World => core.CampaignNavigation.ShowWorldMap,
                CampaignGameScreen.Campaign => core.ShowCampaign,
                _ => (Action)core.CampaignNavigation.ReturnToMap
            }));
        }

        internal bool TryReturnFromWindow() => windowOrigins.TryReturn(core.current);
    }
}
