using UnityEngine;

namespace GreenT.Modules.Analytics.Config
{
    [CreateAssetMenu(fileName = "AmplitudeConfig", menuName = "GreenT/Analytics/Amplitude Config")]
    public class AmplitudeConfig : ScriptableObject
    {
        [Header("Amplitude Settings")]
        [Tooltip("Amplitude API Key")]
        public string apiKey = "";

        [Header("Server Proxy")]
        [Tooltip("Explicit endpoint accepting the shared api_key/event(base64) envelope. Empty disables delivery.")]
        public string serverProxyUrl = "";

        [Tooltip("Allow requests from Play Mode in the Editor.")]
        public bool sendInEditor;

        [Header("Advanced Settings")]
        [Tooltip("Enable debug messages in console")]
        public bool debugMessages = true;

        [Tooltip("Interval in seconds to check event queue")]
        [Range(0.1f, 5f)]
        public float checkInterval = 0.25f;

        /// <summary>
        /// Returns the URL for sending events.
        /// Requires an explicitly configured proxy supporting the shared envelope.
        /// </summary>
        public string GetEventUrl()
        {
            return serverProxyUrl;
        }
    }
}
