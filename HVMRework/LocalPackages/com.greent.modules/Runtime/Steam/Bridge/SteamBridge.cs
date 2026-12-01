using System;
using GreenT.Modules.Steam.Achievements;

namespace GreenT.Modules.Steam
{
    public class SteamBridge : ISteamBridge, IDisposable
    {
        private readonly SteamSDKService _steamSDKService;
        private readonly SteamWarningMessageHandler _steamWarningMessageHandler;
        private readonly SteamPaymentAuthorization _steamPaymentAuthorization;
        private readonly SteamAuthTicketForWebApi _steamAuthTicketForWebApi;
        private readonly AchievementEntryPoint _achievementEntryPoint;
        private readonly IExceptionHandler _exceptionHandler;

        private Action<User> _pendingOnSuccess;
        private bool _subscribed;

        public SteamBridge(
            SteamSDKService steamSDKService,
            SteamWarningMessageHandler steamWarningMessageHandler,
            SteamPaymentAuthorization steamPaymentAuthorization,
            SteamAuthTicketForWebApi steamAuthTicketForWebApi,
            IExceptionHandler exceptionHandler,
            AchievementEntryPoint achievementEntryPoint)
        {
            _steamSDKService = steamSDKService;
            _steamWarningMessageHandler = steamWarningMessageHandler;
            _steamPaymentAuthorization = steamPaymentAuthorization;
            _steamAuthTicketForWebApi = steamAuthTicketForWebApi;
            _exceptionHandler = exceptionHandler;
            _achievementEntryPoint = achievementEntryPoint;
        }

        public void InitAuth(Action<User> onSuccess)
        {
            _steamSDKService.Initialize();
            if (!SteamState.Initialized) return;

            ConnectAccountWithServer(onSuccess);
            _steamWarningMessageHandler.SetWarningMessageHook();
        }

        private void ConnectAccountWithServer(Action<User> onSuccess)
        {
            UnsubscribeAuth();
            _pendingOnSuccess = onSuccess;

            _steamAuthTicketForWebApi.OnSuccess += HandleAuthSuccess;
            _steamAuthTicketForWebApi.OnFail += HandleAuthFail;
            _subscribed = true;

            _steamPaymentAuthorization.PaymentTransactionAuth();
            _steamAuthTicketForWebApi.AuthTicketForWebApiResponse();
        }

        private void HandleAuthSuccess(SteamAuthTicketResult result)
        {
            var callback = _pendingOnSuccess;
            UnsubscribeAuth();
            OnAuth(result.User, callback);
        }

        private void HandleAuthFail(string error)
        {
            UnsubscribeAuth();
            _exceptionHandler.Handle(new Exception(error));
        }

        public void OnAuth(User user, Action<User> onSuccess)
        {
            _achievementEntryPoint.Initialize();
            OnSuccess(user, onSuccess);
        }

        public void OnSuccess(User user, Action<User> onSuccess)
        {
            onSuccess?.Invoke(user);
        }

        private void UnsubscribeAuth()
        {
            if (!_subscribed) return;
            _steamAuthTicketForWebApi.OnSuccess -= HandleAuthSuccess;
            _steamAuthTicketForWebApi.OnFail -= HandleAuthFail;
            _pendingOnSuccess = null;
            _subscribed = false;
        }

        public void Dispose()
        {
            UnsubscribeAuth();
        }
    }
}
