using System;

namespace GreenT.Modules.Steam.Monetization
{
    [Serializable]
    public class SteamPaymentData
    {
        public string id;               // "6620e160bcef45458cef5428",
        public long order_id;           // 1713430880153192000,
        public string steam_id;         // "76561199655377058",
        public string player_id;        // "661f5b80d65c4447d06ed606",
        public string transaction_id;   // "4154083065525274244",
        public string app_id;           // "2903690",
        public string item_id;          // "123",
        public int qty;                 // 1,
        public int amount;              // 999,
        public bool dev;                // true,
        public string status;           // "done",
        public bool received;           // false,
        public int time_int;            // 1713430880
    }
}