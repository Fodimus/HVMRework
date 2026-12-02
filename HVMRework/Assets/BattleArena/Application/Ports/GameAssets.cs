using System;
using UnityEngine;

namespace BattleArena.Ports
{
    // Transitional access to the container's IAssetProvider for presentation code that is not injected yet
    // (the CampaignCanvas partials and their static helpers). Stage 6 injects IAssetProvider into each screen
    // and removes this class.
    public static class GameAssets
    {
        public static IAssetProvider Provider { get; set; }

        public static T Load<T>(string address) where T : UnityEngine.Object => Current.Load<T>(address);

        public static void Release(UnityEngine.Object asset) => Current.Release(asset);

        private static IAssetProvider Current => Provider ?? throw new InvalidOperationException(
            "No asset provider is installed. The ProjectContext must be loaded before content is requested.");
    }
}
