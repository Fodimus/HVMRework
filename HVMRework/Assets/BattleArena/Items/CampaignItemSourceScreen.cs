using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignItemSourceScreen
    {

        readonly CampaignScene core;
        internal CampaignItemSourceScreen(CampaignScene core) => this.core = core;
        internal CampaignItemSources itemSources;
        internal int sourceItem, sourcePage, sourceBattleStage;
        internal bool sourceFromRecipe;
        internal CampaignItemSources ItemSources => itemSources ??= new CampaignItemSources(core.campaign);

        internal EquipmentSourceReturn SourceForAttempt(int stageId) => sourceBattleStage != stageId ? null :
            new EquipmentSourceReturn { itemId=sourceItem, heroId=core.inspectingHero, page=sourcePage,
                recipes=sourceFromRecipe ? core.CampaignCrafting.craftingPath.ToArray() : Array.Empty<int>() };

        internal void RestoreSourceRoute(StageAttempt attempt)
        {
            var origin = attempt.equipmentSource;
            if (sourceBattleStage != 0 || origin == null || origin.itemId <= 0 ||
                core.progress.Profile.Hero(origin.heroId) == null ||
                !ItemSources.ForItem(origin.itemId).Any(s => s.Stage.Id == attempt.stageId)) return;
            sourceItem = origin.itemId;
            sourcePage = origin.page;
            sourceBattleStage = attempt.stageId;
            core.inspectingHero = origin.heroId;
            core.CampaignCrafting.craftingPath.Clear();
            if (origin.recipes != null && origin.recipes.All(id =>
                Items.Crafting.EquipmentCraftingCatalog.Load().TryGetRecipe(id, out _)))
                core.CampaignCrafting.craftingPath.AddRange(origin.recipes);
            sourceFromRecipe = core.CampaignCrafting.craftingPath.Count > 0;
        }

        internal void OpenItemSources(int item)
        {
            if ((core.current != CampaignScreen.Equipment && core.current != CampaignScreen.Crafting) || !ItemSources.HasItem(item)) return;
            sourceFromRecipe = core.current == CampaignScreen.Crafting;
            sourceItem = item;
            sourcePage = 0;
            ShowItemSources();
        }

        internal void ShowItemSources()
        {
            if (!ItemCatalog.Load().TryGetItem(sourceItem, out var item)) return;
            core.current = CampaignScreen.ItemSources;
            sourceBattleStage = 0;
            var profile = core.progress.Profile;
            var sources = ItemSources.ForItem(sourceItem)
                .Where(s => s.Repeat.Count > 0 || !profile.completedStages.Contains(s.Stage.Id))
                .OrderByDescending(s => core.progress.IsUnlocked(s.Stage))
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
                    Location=$"{level.ChapterId}–{level.StageNumber} · {difficulty} · Энергия {core.progress.EntryCost(level)}",
                    Reward=string.Join("\n", new[]{first,repeat}.Where(t => t.Length > 0)),
                    Unlocked=core.progress.IsUnlocked(level) };
            }).ToArray();
            core.view.EquipmentSourcesView.ShowEquipmentSources(core.CampaignFlow.ProfileText(), item.Name, core.HeroCards.ItemIcon(item), profile.GetItemCount(item.Id), rows,
                sourcePage, pages, delta => { sourcePage += delta; ShowItemSources(); }, id =>
                {
                    if (core.current != CampaignScreen.ItemSources || !rows.Any(r => r.Id == id && r.Unlocked)) return;
                    sourceBattleStage = id;
                    core.SquadScreen.ShowSquad(id);
                });
        }

        internal bool LeaveEquipmentSourceRoute()
        {
            if (core.current == CampaignScreen.TeamReward && sourceBattleStage != 0)
            {
                ShowItemSources();
                return true;
            }
            if (core.current == CampaignScreen.ItemSources)
            {
                sourceItem = 0;
                if (sourceFromRecipe) { core.current = CampaignScreen.Crafting; core.CampaignCrafting.DrawRecipe(""); }
                else core.HeroEquipmentScreen.ShowEquipment(core.inspectingHero);
                return true;
            }
            if (sourceBattleStage == 0 || core.stage?.Id != sourceBattleStage ||
                (core.current != CampaignScreen.Squad && core.current != CampaignScreen.Result)) return false;
            if (core.current == CampaignScreen.Result && core.progress.TeamLevelRewards.GetPendingTeamReward() is { } reward)
                core.CampaignQuestsScreen.ShowTeamReward(reward);
            else ShowItemSources();
            return true;
        }
    }
}
