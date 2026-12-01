using System;
using System.Collections.Generic;
using BattleArena.Quests;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public List<int> claimedCampaignQuests = new List<int>();
    }

    public sealed partial class CampaignProgress
    {
        public IReadOnlyList<CampaignQuestView> GetCampaignQuests() => CampaignQuestCatalog.Load().Current(Profile);

        public CampaignQuestView ClaimCampaignQuest(int questId)
        {
            var catalog = CampaignQuestCatalog.Load();
            CampaignQuestView result = null;
            Profile = store.Change(profile =>
            {
                result = catalog.Get(profile, questId);
                // Retrying a successful claim returns the receipt and leaves inventory unchanged.
                if (result.Claimed) return;
                if (!result.Claimable) throw new InvalidOperationException(result.RequirementText);
                foreach (var reward in result.Rewards)
                {
                    if (reward.IsItem) profile.AddItem(reward.ItemId, reward.Amount);
                    else if (reward.Type == 3) profile.coins = checked(profile.coins + reward.Amount);
                    else if (reward.Type == 10) profile.gems = checked(profile.gems + reward.Amount);
                    else if (reward.Type == 18) profile.tournamentTickets = checked(profile.tournamentTickets + reward.Amount);
                    else throw new InvalidOperationException("Неизвестный тип награды задания: " + reward.Type);
                }
                if (profile.claimedCampaignQuests == null) profile.claimedCampaignQuests = new List<int>();
                profile.claimedCampaignQuests.Add(questId);
                result = catalog.Get(profile, questId);
            });
            return result;
        }
    }
}
