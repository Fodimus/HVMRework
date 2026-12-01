using System;
using BattleArena.Presentation.Core;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        readonly WindowOrigins<Screen> windowOrigins = new WindowOrigins<Screen>();

        void RememberWindowOrigin(Screen destination, Action returnTo = null)
        {
            int hero = inspectingHero;
            windowOrigins.Remember(destination, returnTo ?? (current switch
            {
                Screen.Equipment => () => ShowEquipment(hero),
                Screen.City => ShowCity,
                Screen.Arena => OpenArena,
                Screen.World => ShowWorldMap,
                Screen.Campaign => ShowCampaign,
                _ => (Action)ReturnToMap
            }));
        }

        bool TryReturnFromWindow() => windowOrigins.TryReturn(current);
    }
}
