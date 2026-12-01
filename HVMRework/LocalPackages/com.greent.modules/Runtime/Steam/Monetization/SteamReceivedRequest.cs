using System.Collections.Generic;
using System.Threading;
using Cysharp.Threading.Tasks;
using GreenT.Modules.Net;

namespace GreenT.Modules.Steam.Monetization
{
    public class SteamReceivedRequest : PostJsonRequest<Response>
    {
        public SteamReceivedRequest(string url) : base(url) { }

        public UniTask<Response> Post(SteamPaymentData data, CancellationToken cancellationToken = default)
        {
            this.SendLog($"order_id : {data.order_id}", LogType.Payments);
            IDictionary<string, string> form = new Dictionary<string, string>
            {
                { "order_id", data.order_id.ToString() }
            };
            return base.Post(form, cancellationToken);
        }
    }
}
