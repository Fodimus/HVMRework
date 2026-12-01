using System.Threading;
using Cysharp.Threading.Tasks;
using UnityEngine;

namespace GreenT.Modules.Steam.Monetization
{
    public class MonetizationRecorder : IMonetizationRecorder<SteamPaymentData>
    {
        private readonly SteamReceivedRequest _receivedRequest;
        private readonly ISaveNotifier _saveNotifier;

        private SteamPaymentData _steamPaymentData;

        public MonetizationRecorder(
            SteamReceivedRequest receivedRequest,
            ISaveNotifier saveNotifier)
        {
            _receivedRequest = receivedRequest;
            _saveNotifier = saveNotifier;
        }

        public void Record(SteamPaymentData data)
        {
            _steamPaymentData = data;
            Debug.Log($"[Steam] Purchase recorded {data.order_id}");
        }

        public async UniTask Approve(SteamPaymentData data, CancellationToken cancellationToken = default)
        {
            await _saveNotifier.WaitForNextSaveAsync(cancellationToken);
            await _receivedRequest.Post(data, cancellationToken);
        }

        public UniTask ApproveLast(CancellationToken cancellationToken = default)
        {
            return Approve(_steamPaymentData, cancellationToken);
        }
    }
}
