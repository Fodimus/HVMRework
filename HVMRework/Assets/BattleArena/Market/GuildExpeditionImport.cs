using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using BattleArena.Progression;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace BattleArena.Market
{
    internal static class GuildExpeditionImport
    {
        // Unity serialization handles the profile. The web shop has numeric property names instead of an array.
        public static void Read(PlayerJourney player,string json)
        {
            if(json.IndexOf("\"shop_guild_expedition\"",StringComparison.Ordinal)<0 &&
                json.IndexOf("\"expedition_coins\"",StringComparison.Ordinal)<0) return;
            var source=JObject.Parse(json);
            if(source["user"] is JObject user && user["resources"] is JObject resources &&
                resources["expedition_coins"]?.Type==JTokenType.Integer &&
                long.TryParse(resources["expedition_coins"].ToString(),out long balance))
                player.expeditionCoins=Math.Max(0,balance);
            if(source["shop_guild_expedition"] is not JObject shop) return;
            var config=shop["config"] as JObject;
            var rows=new List<GuildExpeditionRow>();
            var groups=(source["markets"] as JArray)?.OfType<JObject>()
                .FirstOrDefault(m=>(string)m["name"]=="guild_expedition")?["slots"] as JArray;
            for(int cell=1;shop[cell.ToString(System.Globalization.CultureInfo.InvariantCulture)] is JObject raw;cell++)
            {
                if(Number(raw,"id")<=0) break;
                int group=Number(raw,"slot_id");
                var slot=groups?.OfType<JObject>().FirstOrDefault(s=>Number(s,"id")==group);
                // Some exports include the resolved level. An ID-only group carries no access information.
                int level=Number(raw,"unlock_level",Number(slot,"unlock_level",-1));
                rows.Add(new GuildExpeditionRow { cell=cell,id=Number(raw,"id"),type=Number(raw,"type"),
                    slot_id=group,count=Number(raw,"count"),buy_price=Number(raw,"buy_price"),
                    currency=Number(raw,"currency"),discount=Number(raw,"discount"),buy_count=Number(raw,"buy_count"),
                    hasUnlockLevel=level>=0,unlockLevel=Math.Max(0,level) });
            }
            using var hash=SHA256.Create();
            player.guildExpeditionShop=new GuildExpeditionStock {level=Number(config,"level"),line=Number(config,"line"),
                newLevel=Number(config,"new_level"),resetTimes=Number(config,"reset_times"),lastResetAt=Number(config,"last_reset_at"),
                batch=Convert.ToBase64String(hash.ComputeHash(Encoding.UTF8.GetBytes(shop.ToString(Formatting.None)))),rows=rows};
        }

        static int Number(JObject value,string key,int fallback=0) =>
            value?[key]?.Type==JTokenType.Integer && int.TryParse(value[key].ToString(),out int number) ? number : fallback;
    }
}
