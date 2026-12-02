using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
namespace BattleArena.Progression
{
    public sealed class TeamLevelRewardView
    {
        public int Level { get; }
        public int SourceLevel => Level - 1;
        public CampaignReward[] Rewards { get; }
        public bool Claimed { get; }
        public string RewardText => string.Join(", ", Rewards.Select(reward => $"{NameOf(reward)} +{reward.Amount}"));

        internal TeamLevelRewardView(int newLevel, CampaignReward[] rewards, bool claimed)
        {
            Level = newLevel;
            Rewards = rewards;
            Claimed = claimed;
        }

        public static string NameOf(CampaignReward reward)
        {
            switch (reward.Type)
            {
                case 3: return "Золото";
                case 9: return "Энергия";
                case 12: return "Монеты реликвий";
                case 100: return $"Парный сундук №{reward.ItemId}";
                default: throw new InvalidOperationException("Неизвестный тип награды за уровень команды: " + reward.Type);
            }
        }
    }
}
