using System;
using System.Collections.Generic;
using BattleArena.Items;
using UnityEngine;

namespace BattleArena.Campaign
{
    [Serializable]
    public sealed class CampaignTrophyMilestone
    {
        public int Id, Stars, Type, RewardId, ChestId, Amount;
        public string ChestKey;
        public bool Major;

        public string RewardName
        {
            get
            {
                if (Type == 1 && ItemCatalog.Load().TryGetItem(RewardId, out var item))
                    return item.Category == 4 ? "Кванты · " + item.Name : item.Name;
                return Type switch
                {
                    0 => ChestKey switch
                    {
                        "money_silver_shop" => "Серебряный денежный сундук",
                        "money_gold_shop" => "Золотой денежный сундук",
                        "skin_silver_shop" => "Серебряный сундук обликов",
                        "skin_gold_shop" => "Золотой сундук обликов",
                        "legend" => "Легендарный сундук",
                        _ => "Сундук №" + ChestId
                    },
                    3 => "Золото", 9 => "Энергия", >= 22 and <= 26 => SignName(Type),
                    100 => "Парный сундук №" + RewardId,
                    _ => throw new InvalidOperationException("Неизвестная награда дорожки.")
                };
            }
        }

        internal static string SignName(int id) => id switch
        {
            22 => "Знак хаоса", 23 => "Знак порядка", 24 => "Знак природы",
            25 => "Знак тьмы", 26 => "Знак души", _ => throw new ArgumentOutOfRangeException(nameof(id))
        };
    }

    public sealed class CampaignTrophyRoadCatalog
    {
        [Serializable] sealed class Data { public CampaignTrophyMilestone[] Milestones; }
        static CampaignTrophyRoadCatalog instance;
        readonly CampaignTrophyMilestone[] milestones;
        readonly Dictionary<int, CampaignTrophyMilestone> byId = new();
        CampaignTrophyRoadCatalog(Data data)
        {
            milestones = data.Milestones;
            foreach (var row in milestones) byId.Add(row.Id, row);
        }
        public IReadOnlyList<CampaignTrophyMilestone> Milestones => milestones;
        public bool TryGet(int id, out CampaignTrophyMilestone row) => byId.TryGetValue(id, out row);
        public static CampaignTrophyRoadCatalog Load()
        {
            if (instance != null) return instance;
            var text = Resources.Load<TextAsset>("BattleArena/CampaignTrophyRoad");
            if (text == null) throw new InvalidOperationException("Не найден каталог наград за звёзды.");
            return instance = new CampaignTrophyRoadCatalog(JsonUtility.FromJson<Data>(text.text));
        }
    }
}
