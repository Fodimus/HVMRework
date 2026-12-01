using System;
using System.Linq;
using UnityEngine;

namespace BattleArena.CityEvents
{
    [Serializable] public sealed class MailTrigger { public int type, value; }
    [Serializable] public sealed class MailPeriod { public int start, stop; }
    [Serializable] public sealed class MailSeason { public int trigger, level, id; public long start, end; }
    [Serializable] public sealed class MailPrize { public int type, amount, level_from, level_to; }
    [Serializable] public sealed class MailOffer
    {
        public int id;
        public string title, description, icon;
        public MailTrigger[] triggers;
        public MailPeriod show_time;
        public MailPrize[] rewards;
        public int Value(int type, int fallback=0) => triggers.FirstOrDefault(t=>t.type==type)?.value ?? fallback;
        public MailPrize Prize(int level) => rewards.FirstOrDefault(p=>level>=p.level_from && (p.level_to==0 || level<=p.level_to));
        public string Description(int level)
        {
            int amount=Prize(level)?.amount ?? 0;
            return description.Replace("${energy}",amount.ToString()).Replace("${tournament_tickets}",amount.ToString())
                .Replace("${bastion_tickets}",amount.ToString()).Replace("${time_after}",TimeSpan.FromSeconds(Value(2)).ToString(@"hh\:mm"))
                .Replace("${time_before}",TimeSpan.FromSeconds(Value(3)).ToString(@"hh\:mm"));
        }
    }
    [Serializable] public sealed class ExpeditionOpponent
    {
        public int opponent_id, opponent_team_power_from, opponent_team_power_to, hp_mod, pd_mod;
        public bool is_clon;
        public string chest_type_name;
    }
    [Serializable] public sealed class Expedition
    {
        public int id, spaceport_complexity, map_size, scan_type, bonus_gold;
        public string final_chest_type_name;
        public ExpeditionOpponent[] opponents;
    }
    [Serializable] public sealed class PortHexRow { public int y; public int[] row; }
    [Serializable] public sealed class ValorSeason
    {
        public int id, level, points_by_quest;
        public long start_at, length;
        public string skin, rewards_config, pass_config;
        public bool IsOpen(int teamLevel,long now) => teamLevel>=level && now>=start_at && now<=start_at+length;
    }
    [Serializable] public sealed class ValorPrize
    {
        public int num, type, id, amount, level, points;
        public int[] prev_rewards;
        public string tag;
        public bool choose, pass_lock, is_big;
    }
    [Serializable] public sealed class ValorTree { public string name; public ValorPrize[] nodes; }
    [Serializable] public sealed class ValorWidget { public string name; public int[] bounds; }

    [Serializable] public sealed class CityEventCatalog
    {
        public int spaceportLevel;
        public int[] spaceportPracticeXp;
        public Expedition[] flights;
        public MailOffer[] mail;
        public MailSeason[] mailSeasons;
        public PortHexRow[] hexRows;
        public ValorSeason[] seasons;
        public ValorTree[] trees;
        public ValorWidget[] treeLayout;
        public int[] valorDailyQuests;
        static CityEventCatalog cached;

        public static CityEventCatalog Load()
        {
            if(cached!=null) return cached;
            var file=Resources.Load<TextAsset>("BattleArena/CityEvents");
            if(!file) throw new InvalidOperationException("Не найдены данные событий города.");
            var data=JsonUtility.FromJson<CityEventCatalog>(file.text);
            if(data?.seasons==null || data.spaceportLevel<=0 || data.flights.Length==0 ||
                data.mail.Length==0 || data.seasons.Any(s=>data.trees.All(t=>t.name!=s.rewards_config)))
                throw new InvalidOperationException("Повреждены данные событий города.");
            return cached=data;
        }
        public ValorSeason Season(int level,long now) => seasons.LastOrDefault(s=>s.IsOpen(level,now));
        public ValorPrize[] Prizes(ValorSeason season) => trees.Single(t=>t.name==season.rewards_config).nodes;
    }
}
