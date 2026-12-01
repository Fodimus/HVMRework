using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;

namespace BattleArena.Items
{
    public sealed class CampaignItemSource
    {
        public CampaignStage Stage { get; }
        public readonly List<CampaignReward> First = new List<CampaignReward>();
        public readonly List<CampaignReward> Repeat = new List<CampaignReward>();

        internal CampaignItemSource(CampaignStage stage) { Stage = stage; }
    }

    public sealed class CampaignItemSources
    {
        readonly Dictionary<int,List<CampaignItemSource>> byItem = new Dictionary<int,List<CampaignItemSource>>();
        public CampaignItemSources(CampaignCatalog campaign)
        {
            foreach (var stage in campaign.Stages)
            {
                var atStage = new Dictionary<int,CampaignItemSource>();
                AddRewards(stage.FirstRewards, true);
                AddRewards(stage.Rewards, false);
                void AddRewards(CampaignReward[] rewards, bool first)
                {
                    foreach (var reward in rewards)
                    {
                        if (reward.Type != 1 || reward.Amount <= 0 || reward.ProbabilityPercent <= 0) continue;
                        if (!atStage.TryGetValue(reward.ItemId, out var source))
                        {
                            atStage.Add(reward.ItemId, source = new CampaignItemSource(stage));
                            if (!byItem.TryGetValue(reward.ItemId, out var sources))
                                byItem.Add(reward.ItemId, sources = new List<CampaignItemSource>());
                            sources.Add(source);
                        }
                        (first ? source.First : source.Repeat).Add(reward);
                    }
                }
            }
        }

        public IReadOnlyList<CampaignItemSource> ForItem(int itemId) =>
            byItem.TryGetValue(itemId, out var sources) ? sources : System.Array.Empty<CampaignItemSource>();

        public bool HasItem(int itemId) => byItem.ContainsKey(itemId);

        public static string DescribeRolls(IReadOnlyList<CampaignReward> rolls) =>
            string.Join(", ", rolls.GroupBy(r => (r.Amount, r.ProbabilityPercent)).Select(group =>
            {
                var reward = group.First();
                string drop = reward.ProbabilityPercent >= 100 ? $"×{reward.Amount} точно" :
                    $"×{reward.Amount} с шансом {reward.ProbabilityPercent:0.##}%";
                return group.Count() == 1 ? drop : $"{group.Count()} броска по {drop}";
            }));
    }
}
