using System.Collections.Generic;
using System;

namespace GreenT.Modules.Analytics
{

    public class AmplitudeEvent : AnalyticsEvent
    {
        protected string userKey = "user_properties";
        //Simple Event
        public AmplitudeEvent(string event_type) : base("event_type", event_type, "event_properties")
        {
            Init();
        }

        //Purchase Event
        public AmplitudeEvent(string productId, decimal price, int quantity, RevenueType revenueType) : base("event_type", "purchase", "event_properties")
        {
            Init();
            AddEventCore("productId", productId);
            AddEventCore("price", revenueType == RevenueType.Refund ? -price : price);
            AddEventCore("quantity", quantity);
            AddEventCore("revenueType", revenueType.ToString());
        }

        void Init()
        {
            //Enable these for more specific user data

            //      Platform Properties (Must all be set in same event)
            //AddCoreProperty("os_name", Mobile OS Name);
            //AddCoreProperty("os_version", Mobile OS Version);
            //AddCoreProperty("device_brand", Mobile Device Brand);
            //AddCoreProperty("device_manufacturer", Mobile Device Manufacturer);
            //AddCoreProperty("device_model", Mobile Device Model);
            //AddCoreProperty("carrier", Mobile Carrier);

            //      Mobile Device Properties
            //AddCoreProperty("idfa", IOS Advertizing Identifier);
            //AddCoreProperty("idfv", IOS Vendor Identifier);
            //AddCoreProperty("adid", Android Google Play Advertising ID);
            //AddCoreProperty("android_id", Android ID (not advertising ID));

            //      Location Properties (Must all be set in same event)
            //AddCoreProperty("country", Country);
            //AddCoreProperty("region", Region);
            //AddCoreProperty("city", City);
            //AddCoreProperty("dma", Designated Market Area);

            //      Geolocation Properties
            //AddCoreProperty("location_lat", Latitude);
            //AddCoreProperty("location_lng", Longitude);

            //AddCoreProperty("language", Language);

            AddEventCore("time", DateTimeOffset.UtcNow.ToUnixTimeMilliseconds());
        }

        public void AddUserProperty(string key, object value)
        {
            if (!values.ContainsKey(userKey))
                values.Add(userKey, new Dictionary<string, object>());
            (values[userKey] as Dictionary<string, object>).Add(key, value);
        }

        string InsertID()
        {
            /* Alternative using MD5 Hash for GUID Creation

            string input = Amplitude.instance.user_id + Amplitude.instance.device_id + values["event_type"].ToString() + values["time"].ToString();
            byte[] hash = System.Security.Cryptography.MD5.Create().ComputeHash(System.Text.Encoding.Default.GetBytes(input));
            return new System.Guid(hash).ToString();

            */
            return Guid.NewGuid().ToString();
        }

        public enum RevenueType
        {
            Purchase,
            Refund
        }
    }
}