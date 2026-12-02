using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int trophyPage;
        const int TrophyPageSize = 5;

        void BindCampaignTrophyRoad()
        {
            view.CampaignTrophyRoadView.CampaignTrophiesRequested += () =>
            {
                if (current != Screen.Quests) return;
                var rows = CampaignTrophyRoadCatalog.Load().Milestones;
                int first = 0;
                while (first < rows.Count - 1 && progress.Profile.HasCampaignTrophy(rows[first].Id)) ++first;
                ShowCampaignTrophyRoad(first / TrophyPageSize);
            };
            view.CampaignTrophyRoadView.CampaignTrophyPageRequested += page =>
            {
                if (current == Screen.TrophyRoad) ShowCampaignTrophyRoad(page);
            };
            view.CampaignTrophyRoadView.CampaignTrophyClaimRequested += id =>
            {
                if (current != Screen.TrophyRoad) return;
                try
                {
                    var paid = progress.ClaimCampaignTrophy(id);
                    CampaignTrophyRoadCatalog.Load().TryGet(id, out var row);
                    ShowCampaignTrophyRoad(trophyPage, paid ? $"Получено · {row.RewardName} × {row.Amount:N0}" : "Награда уже получена");
                }
                catch (InvalidOperationException e) { ShowCampaignTrophyRoad(trophyPage, e.Message); }
                catch (Exception e) { ShowError(e); }
            };
        }

        void ReturnFromCampaignTrophyRoad()
        {
            if (dailyQuestTab) ShowDailyQuests(""); else ShowQuests();
        }

        void ShowCampaignTrophyRoad(int page, string notice = "")
        {
            var rows = CampaignTrophyRoadCatalog.Load().Milestones;
            int pages = (rows.Count + TrophyPageSize - 1) / TrophyPageSize;
            trophyPage = Math.Max(0, Math.Min(page, pages - 1));
            int stars = progress.CampaignTrophyStars(out int ungraded);
            var cards = rows.Skip(trophyPage * TrophyPageSize).Take(TrophyPageSize).Select(row => new CampaignTrophyCard
            {
                Milestone = row, Claimed = progress.Profile.HasCampaignTrophy(row.Id),
                Balance = progress.Profile.CampaignTrophyBalance(row)
            }).ToArray();
            current = Screen.TrophyRoad;
            view.CampaignTrophyRoadView.ShowCampaignTrophyRoad(ProfileText(), stars, ungraded, cards, trophyPage, pages, notice);
        }
    }
}
