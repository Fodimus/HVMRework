using System;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
using Steamworks;
#endif

namespace GreenT.Modules.Steam
{
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
    public interface ISteamPaymentAuthorizationCallback
    {
        void OnTxnAuthCallback(MicroTxnAuthorizationResponse_t response);
    }
#else
    public interface ISteamPaymentAuthorizationCallback
    {
    }
#endif

    public class SteamPaymentAuthorization : IDisposable
    {
        private readonly ISteamPaymentAuthorizationCallback _callback;
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
        private Callback<MicroTxnAuthorizationResponse_t> _txnCallback;
#endif

        public SteamPaymentAuthorization(ISteamPaymentAuthorizationCallback callback = null)
        {
            _callback = callback;
        }

        public void PaymentTransactionAuth()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            if (_callback == null || !SteamState.Initialized)
                return;

            _txnCallback?.Dispose();
            _txnCallback = Callback<MicroTxnAuthorizationResponse_t>.Create(_callback.OnTxnAuthCallback);
#endif
        }

        public void Dispose()
        {
#if HVM_STEAMWORKS_NET && !DISABLESTEAMWORKS && (UNITY_STANDALONE_WIN || UNITY_STANDALONE_LINUX || UNITY_STANDALONE_OSX || UNITY_EDITOR)
            _txnCallback?.Dispose();
            _txnCallback = null;
#endif
        }
    }
}
