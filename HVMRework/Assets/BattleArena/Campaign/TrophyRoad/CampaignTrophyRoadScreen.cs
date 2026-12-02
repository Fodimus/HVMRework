using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;

namespace BattleArena
{
    internal sealed class CampaignTrophyRoadScreen
    {

        readonly CampaignScene core;
        internal CampaignTrophyRoadScreen(CampaignScene core) => this.core = core;
        internal int trophyPage;
        internal         const int TrophyPageSize = 5;

        internal void BindCampaignTrophyRoad()
        {
            core.view.CampaignTrophyRoadView.CampaignTrophiesRequested += () =>
            {
                if (core.current != CampaignScreen.Quests) return;
                var rows = CampaignTrophyRoadCatalog.Load().Milestones;
                int first = 0;
                while (first < rows.Count - 1 && core.progress.Profile.CampaignTrophyRoadProgressComponent.HasCampaignTrophy(rows[first].Id)) ++first;
                ShowCampaignTrophyRoad(first / TrophyPageSize);
            };
            core.view.CampaignTrophyRoadView.CampaignTrophyPageRequested += page =>
            {
                if (core.current == CampaignScreen.TrophyRoad) ShowCampaignTrophyRoad(page);
            };
            core.view.CampaignTrophyRoadView.CampaignTrophyClaimRequested += id =>
            {
                if (core.current != CampaignScreen.TrophyRoad) return;
                try
                {
                    var paid = core.progress.CampaignTrophyRoadProgress.ClaimCampaignTrophy(id);
                    CampaignTrophyRoadCatalog.Load().TryGet(id, out var row);
                    ShowCampaignTrophyRoad(trophyPage, paid ? $"Получено · {row.RewardName} × {row.Amount:N0}" : "Награда уже получена");
                }
                catch (InvalidOperationException e) { ShowCampaignTrophyRoad(trophyPage, e.Message); }
                catch (Exception e) { core.CampaignFlow.ShowError(e); }
            };
        }

        internal void ReturnFromCampaignTrophyRoad()
        {
            if (core.CampaignQuestsScreen.dailyQuestTab) core.CampaignQuestsScreen.ShowDailyQuests(""); else core.CampaignQuestsScreen.ShowQuests();
        }

        internal void ShowCampaignTrophyRoad(int page, string notice = "")
        {
            var rows = CampaignTrophyRoadCatalog.Load().Milestones;
            int pages = (rows.Count + TrophyPageSize - 1) / TrophyPageSize;
            trophyPage = Math.Max(0, Math.Min(page, pages - 1));
            int stars = core.progress.CampaignTrophyRoadProgress.CampaignTrophyStars(out int ungraded);
            var cards = rows.Skip(trophyPage * TrophyPageSize).Take(TrophyPageSize).Select(row => new CampaignTrophyCard
            {
                Milestone = row, Claimed = core.progress.Profile.CampaignTrophyRoadProgressComponent.HasCampaignTrophy(row.Id),
                Balance = core.progress.Profile.CampaignTrophyRoadProgressComponent.CampaignTrophyBalance(row)
            }).ToArray();
            core.current = CampaignScreen.TrophyRoad;
            core.view.CampaignTrophyRoadView.ShowCampaignTrophyRoad(core.CampaignFlow.ProfileText(), stars, ungraded, cards, trophyPage, pages, notice);
        }
    }
}
