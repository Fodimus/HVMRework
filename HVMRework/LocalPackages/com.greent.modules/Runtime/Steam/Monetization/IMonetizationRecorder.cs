using System.Threading;
using Cysharp.Threading.Tasks;

namespace GreenT.Modules.Steam.Monetization
{
    public interface IMonetizationRecorder<in TPaymentData>
    {
        void Record(TPaymentData data);
        UniTask Approve(TPaymentData data, CancellationToken cancellationToken = default);
        UniTask ApproveLast(CancellationToken cancellationToken = default);
    }
}
