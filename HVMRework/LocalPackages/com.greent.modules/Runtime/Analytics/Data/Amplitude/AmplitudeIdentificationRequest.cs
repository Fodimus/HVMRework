using GreenT.Modules.Analytics.Infrastructure;

namespace GreenT.Modules.Analytics
{
    // Identification uses the same bounded, owned transport queue as events.
    public class AmplitudeIdentificationRequest
    {
        readonly AmplitudeEventRequest request;
        readonly string deviceId;
        readonly IAnalyticUser user;

        public AmplitudeIdentificationRequest(AmplitudeEventRequest request, string deviceId, IAnalyticUser user)
        { this.request = request; this.deviceId = deviceId; this.user = user; }

        public void AddToQueueProperty(AmplitudePropertiesEvent analyticsEvent)
        {
            analyticsEvent.SetDeviceId(deviceId);
            if (!string.IsNullOrEmpty(user?.UserID)) analyticsEvent.AddProperty("playerId", user.UserID);
            request.Enqueue(analyticsEvent);
        }
    }
}
