using System;
using System.Collections.Generic;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        readonly Dictionary<Screen, Action> windowOrigins = new();

        void RememberWindowOrigin(Screen destination, Action returnTo = null)
        {
            int hero = inspectingHero;
            windowOrigins[destination] = returnTo ?? (current switch
            {
                Screen.Equipment => () => ShowEquipment(hero),
                Screen.City => ShowCity,
                Screen.Arena => OpenArena,
                Screen.World => ShowWorldMap,
                Screen.Campaign => ShowCampaign,
                _ => (Action)ReturnToMap
            });
        }

        bool TryReturnFromWindow()
        {
            if (!windowOrigins.TryGetValue(current, out var restore)) return false;
            windowOrigins.Remove(current);
            restore();
            return true;
        }
    }
}
