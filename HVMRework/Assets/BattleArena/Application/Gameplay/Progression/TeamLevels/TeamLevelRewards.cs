using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
namespace BattleArena.Progression
{

    internal sealed class TeamLevelRewardsComponent
    {

        readonly PlayerJourney core;
        internal TeamLevelRewardsComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class TeamLevelRewards
    {

        readonly CampaignProgress core;
        internal TeamLevelRewards(CampaignProgress core) => this.core = core;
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
            int claimed = Math.Max(1, core.Profile.teamRewardClaimedThrough);
            int earned = Math.Min(core.Profile.teamLevel, core.Profile.teamRewardEarnedThrough);
            return claimed < earned ? GetLevelReward(claimed + 1, false) : null;
        }

        public TeamLevelRewardView ClaimTeamLevelReward(int expectedLevel)
        {
            TeamLevelRewardView receipt = null;
            core.Profile = core.store.Change(profile =>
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
                if (CampaignProgress.Pending(profile))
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
                            core.Regenerate(profile);
                            profile.energy = checked(profile.energy + reward.Amount);
                            if (core.campaign.TryGetTeamLevel(profile.teamLevel, out var team) && profile.energy >= team.MaxEnergy)
                                profile.energyUpdatedAt = core.UnixNow;
                            break;
                        case 12:
                            profile.relicCoins = checked(profile.relicCoins + reward.Amount);
                            break;
                        case 100:
                            CampaignTrophyRoadProgressComponent.AddQuantity(ref profile.teamRewardPairChests, reward.ItemId, reward.Amount);
                            break;
                        default:
                            throw new InvalidOperationException("Неизвестный тип награды за уровень команды: " + reward.Type);
                    }
                }
                profile.teamRewardClaimedThrough = expectedLevel;
            });
            return receipt;
        }

        internal TeamLevelRewardView GetLevelReward(int newLevel, bool claimed)
        {
            if (!core.campaign.TryGetTeamLevel(newLevel - 1, out var source) || !core.campaign.TryGetTeamLevel(newLevel, out _))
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
