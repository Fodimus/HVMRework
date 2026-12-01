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

    public sealed partial class PlayerJourney
    {
        // New team levels are consecutive. Together these cursors persist the FIFO queue without
        // allocating a list or copying reward definitions to each player's save.
        public int teamRewardEarnedThrough = 1;
        public int teamRewardClaimedThrough = 1;
        public long relicCoins;
        // Pair chests have their own ID space in extra_reward_type, separate from inventory items.
        public List<ItemQuantity> teamRewardPairChests = new List<ItemQuantity>();
    }

    public sealed partial class CampaignProgress
    {
        // Called within the same save transaction that advances teamLevel.
        public static void EnqueueTeamLevelReward(PlayerJourney profile, int newLevel)
        {
            if (newLevel < 2 || newLevel > profile.teamLevel)
                throw new ArgumentOutOfRangeException(nameof(newLevel), "Неверный уровень для награды команды.");
            profile.teamRewardEarnedThrough = Math.Max(profile.teamRewardEarnedThrough, newLevel);
        }

        // Previously released local saves did not pay rewards on level-up. Migrating records only
        // the right to claim them; balances change when the corresponding level is accepted.
        public static void RestoreTeamLevelRewards(PlayerJourney profile)
        {
            profile.teamRewardClaimedThrough = Math.Max(1, profile.teamRewardClaimedThrough);
            profile.teamRewardEarnedThrough = Math.Max(profile.teamRewardEarnedThrough, Math.Max(1, profile.teamLevel));
        }

        public TeamLevelRewardView GetPendingTeamReward()
        {
            int claimed = Math.Max(1, Profile.teamRewardClaimedThrough);
            int earned = Math.Min(Profile.teamLevel, Profile.teamRewardEarnedThrough);
            return claimed < earned ? GetLevelReward(claimed + 1, false) : null;
        }

        public TeamLevelRewardView ClaimTeamLevelReward(int expectedLevel)
        {
            TeamLevelRewardView receipt = null;
            Profile = store.Change(profile =>
            {
                int claimed = Math.Max(1, profile.teamRewardClaimedThrough);
                int earned = Math.Min(profile.teamLevel, profile.teamRewardEarnedThrough);
                if (expectedLevel < 2 || expectedLevel > earned)
                    throw new InvalidOperationException("Награда за этот уровень ещё недоступна.");
                if (expectedLevel <= claimed)
                {
                    receipt = GetLevelReward(expectedLevel, true);
                    return;
                }
                if (expectedLevel != claimed + 1)
                    throw new InvalidOperationException("Сначала примите награду за предыдущий уровень команды.");
                if (Pending(profile))
                    throw new InvalidOperationException("Завершите текущий бой, чтобы принять награду команды.");
                receipt = GetLevelReward(expectedLevel, true);
                foreach (var reward in receipt.Rewards)
                {
                    switch (reward.Type)
                    {
                        case 3:
                            profile.coins = checked(profile.coins + reward.Amount);
                            break;
                        case 9:
                            Regenerate(profile);
                            profile.energy = checked(profile.energy + reward.Amount);
                            if (campaign.TryGetTeamLevel(profile.teamLevel, out var team) && profile.energy >= team.MaxEnergy)
                                profile.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                            break;
                        case 12:
                            profile.relicCoins = checked(profile.relicCoins + reward.Amount);
                            break;
                        case 100:
                            PlayerJourney.AddQuantity(ref profile.teamRewardPairChests, reward.ItemId, reward.Amount);
                            break;
                        default:
                            throw new InvalidOperationException("Неизвестный тип награды за уровень команды: " + reward.Type);
                    }
                }
                profile.teamRewardClaimedThrough = expectedLevel;
            });
            return receipt;
        }

        private TeamLevelRewardView GetLevelReward(int newLevel, bool claimed)
        {
            if (!campaign.TryGetTeamLevel(newLevel - 1, out var source) || !campaign.TryGetTeamLevel(newLevel, out _))
                throw new InvalidOperationException("Награда этого уровня отсутствует в каталоге команды.");
#if UNITY_ANDROID && !UNITY_EDITOR
            const string platform = "android";
#else
            const string platform = "";
#endif
            var rewards = source.Rewards.Where(r => r.Platforms == null || r.Platforms.Length == 0 ||
                r.Platforms.Contains(platform, StringComparer.OrdinalIgnoreCase)).ToArray();
            return new TeamLevelRewardView(newLevel, rewards, claimed);
        }
    }
}
