using System.Collections.Generic;

using Newtonsoft.Json;

namespace GreenT.Modules.Analytics
{
    public class AmplitudePropertiesEvent : AnalyticsEvent
    {
        const string DEVICE_ID_KEY = "device_id";
        const string USER_PROPERTIES_KEY = "user_properties";

        public AmplitudePropertiesEvent() : base("", "", "")
        {
        }

        public void SetDeviceId(string deviceID)
        {
            values[DEVICE_ID_KEY] = deviceID;
        }

        public void AddProperty(string key, object value)
        {
            CheckKey(DEVICE_ID_KEY);
            CheckKey(USER_PROPERTIES_KEY);

            var innerDictProp = AnalyticTools.InnerDict(values, USER_PROPERTIES_KEY);
            innerDictProp.Add(key, value);

            void CheckKey(string _key)
            {
                if (!values.ContainsKey(_key))
                    values.Add(_key, new Dictionary<string, object>());
            }
        }

        public override string ToJSON()
        {
            return JsonConvert.SerializeObject(values);
        }
    }
}