using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Net;

namespace GreenT.Modules.Steam.Monetization.RegionalPricing
{
    public class SteamRegionRequest : PostObjectJsonRequest<Response<SteamMonetizationAuthData>>
    {
        private readonly User _user;

        public SteamRegionRequest(string url, User user) : base(url)
        {
            _user = user;
        }

        public UniTask<Response<SteamMonetizationAuthData>> Post(CancellationToken cancellationToken = default)
        {
            IDictionary<string, object> form = new Dictionary<string, object>
            {
#if STEAM_MONETIZATION
                { "appid", SteamConstants.GetSteamAppID() },
                { "steam_id", _user.PlayerID },
                { "is_dev", SteamConstants.GetIsDev() },
#endif
            };
            return base.Post(form, cancellationToken);
        }
    }
}
