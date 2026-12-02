using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        CampaignItemSources itemSources;
        int sourceItem, sourcePage, sourceBattleStage;
        bool sourceFromRecipe;
        CampaignItemSources ItemSources => itemSources ??= new CampaignItemSources(campaign);

        EquipmentSourceReturn SourceForAttempt(int stageId) => sourceBattleStage != stageId ? null :
            new EquipmentSourceReturn { itemId=sourceItem, heroId=inspectingHero, page=sourcePage,
                recipes=sourceFromRecipe ? craftingPath.ToArray() : Array.Empty<int>() };

        void RestoreSourceRoute(StageAttempt attempt)
        {
            var origin = attempt.equipmentSource;
            if (sourceBattleStage != 0 || origin == null || origin.itemId <= 0 ||
                progress.Profile.Hero(origin.heroId) == null ||
                !ItemSources.ForItem(origin.itemId).Any(s => s.Stage.Id == attempt.stageId)) return;
            sourceItem = origin.itemId;
            sourcePage = origin.page;
            sourceBattleStage = attempt.stageId;
            inspectingHero = origin.heroId;
            craftingPath.Clear();
            if (origin.recipes != null && origin.recipes.All(id =>
                Items.Crafting.EquipmentCraftingCatalog.Load().TryGetRecipe(id, out _)))
                craftingPath.AddRange(origin.recipes);
            sourceFromRecipe = craftingPath.Count > 0;
        }

        void OpenItemSources(int item)
        {
            if ((current != Screen.Equipment && current != Screen.Crafting) || !ItemSources.HasItem(item)) return;
            sourceFromRecipe = current == Screen.Crafting;
            sourceItem = item;
            sourcePage = 0;
            ShowItemSources();
        }

        void ShowItemSources()
        {
            if (!ItemCatalog.Load().TryGetItem(sourceItem, out var item)) return;
            current = Screen.ItemSources;
            sourceBattleStage = 0;
            var profile = progress.Profile;
            var sources = ItemSources.ForItem(sourceItem)
                .Where(s => s.Repeat.Count > 0 || !profile.completedStages.Contains(s.Stage.Id))
                .OrderByDescending(s => progress.IsUnlocked(s.Stage))
                .ThenBy(s => s.Stage.Level).ThenBy(s => s.Stage.ChapterId).ThenBy(s => s.Stage.StageNumber).ToArray();
            const int pageSize = 5;
            int pages = Math.Max(1, (sources.Length + pageSize - 1) / pageSize);
            sourcePage = Math.Max(0, Math.Min(sourcePage, pages - 1));
            var rows = sources.Skip(sourcePage * pageSize).Take(pageSize).Select(s =>
            {
                var level = s.Stage;
                bool completed = profile.completedStages.Contains(level.Id);
                string first = !completed && s.First.Count > 0 ? "Первая победа: " + CampaignItemSources.DescribeRolls(s.First) : "";
                string repeat = s.Repeat.Count > 0 ? "За победу: " + CampaignItemSources.DescribeRolls(s.Repeat) : "";
                if (level.Id == 1 && !profile.introductoryBattleWon && !completed && repeat.Length > 0)
                    repeat = "При повторе: " + CampaignItemSources.DescribeRolls(s.Repeat);
                string difficulty = level.Level == 1 ? "Обычная" : level.Level == 2 ? "Трудная" : "Экспертная";
                return new EquipmentSourceRow { Id=level.Id, Name=level.DisplayName,
                    Location=$"{level.ChapterId}–{level.StageNumber} · {difficulty} · Энергия {progress.EntryCost(level)}",
                    Reward=string.Join("\n", new[]{first,repeat}.Where(t => t.Length > 0)),
                    Unlocked=progress.IsUnlocked(level) };
            }).ToArray();
            view.EquipmentSourcesView.ShowEquipmentSources(ProfileText(), item.Name, ItemIcon(item), profile.GetItemCount(item.Id), rows,
                sourcePage, pages, delta => { sourcePage += delta; ShowItemSources(); }, id =>
                {
                    if (current != Screen.ItemSources || !rows.Any(r => r.Id == id && r.Unlocked)) return;
                    sourceBattleStage = id;
                    ShowSquad(id);
                });
        }

        bool LeaveEquipmentSourceRoute()
        {
            if (current == Screen.TeamReward && sourceBattleStage != 0)
            {
                ShowItemSources();
                return true;
            }
            if (current == Screen.ItemSources)
            {
                sourceItem = 0;
                if (sourceFromRecipe) { current = Screen.Crafting; DrawRecipe(""); }
                else ShowEquipment(inspectingHero);
                return true;
            }
            if (sourceBattleStage == 0 || stage?.Id != sourceBattleStage ||
                (current != Screen.Squad && current != Screen.Result)) return false;
            if (current == Screen.Result && progress.GetPendingTeamReward() is { } reward)
                ShowTeamReward(reward);
            else ShowItemSources();
            return true;
        }
    }
}
