using UnityEngine;

namespace GreenT.Modules.Analytics.Infrastructure
{
    public class DeviceSystem
    {
        public string GetId()
        {
            string device_id = string.Empty;
            if (PlayerPrefs.HasKey("amp_deviceID"))
            {
                device_id = PlayerPrefs.GetString("amp_deviceID");
            }
            else
            {
                device_id = System.Guid.NewGuid().ToString();
                PlayerPrefs.SetString("amp_deviceID", device_id);
                PlayerPrefs.Save();
            }
            return device_id;
        }

        public string GetPlatform()
        {
            string Platform = string.Empty;
#if UNITY_EDITOR
            Platform = "editor";
#elif UNITY_IOS
            Platform = "iOS";
#elif UNITY_ANDROID
            Platform = "Android";
#elif UNITY_STANDALONE_WIN
            Platform = "Windows";
#elif UNITY_STANDALONE_OSX
            Platform = "macOS";
#elif UNITY_STANDALONE_LINUX
            Platform = "Linux";
#elif UNITY_WEBGL
            Platform = "WebGL";
#elif UNITY_TVOS
            Platform = "tvOS";
#else
            Platform = "unknown";
#endif
            return Platform;
        }

        public string GetSessionId() => System.DateTimeOffset.UtcNow.ToUnixTimeMilliseconds().ToString();
    }
}
