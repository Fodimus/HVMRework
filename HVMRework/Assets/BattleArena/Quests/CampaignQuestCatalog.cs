using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Progression;
using BattleArena.Items;
using UnityEngine;

namespace BattleArena.Quests
{
    [Serializable]
    public sealed class CampaignQuestReward
    {
        public int ItemId, Amount, Type;
        public string Name;
        // The original campaign-only resource contains exclusively item rewards and omits Type.
        public bool IsItem => Type == 0 || Type == 1;
    }

    [Serializable]
    public sealed class CampaignQuestDefinition
    {
        public int Id, LineId, StageId, RequiredTeamLevel, RequiredStageId;
        public int Target, HeroRank;
        public string Objective;
        public string StageName, RequiredStageName, Title, Description;
        public CampaignQuestReward[] Rewards;
    }

    public sealed class CampaignQuestView
    {
        public CampaignQuestDefinition Definition { get; }
        public int Id => Definition.Id;
        public int LineId => Definition.LineId;
        public int StageId => Definition.StageId;
        public string Title => Definition.Title;
        public string Description => Definition.Description;
        public CampaignQuestReward[] Rewards => Definition.Rewards;
        public bool Claimed { get; }
        public bool Claimable { get; }
        public int Progress { get; }
        public int Target => Definition.Target > 0 ? Definition.Target : 1;
        public string RequirementText { get; }
        public string RewardText => string.Join(", ", Rewards.Select(reward =>
            !reward.IsItem ? $"{reward.Name} +{reward.Amount}"
            : ItemCatalog.Load().TryGetItem(reward.ItemId,out var item) && item.Category==4
                ? $"Кванты «{item.Name}» ×{reward.Amount}" : $"{reward.Name} ×{reward.Amount}"));

        internal CampaignQuestView(CampaignQuestDefinition definition, bool claimed, bool claimable, string requirement, int progress)
        {
            Definition = definition;
            Claimed = claimed;
            Claimable = claimable;
            RequirementText = requirement;
            Progress = progress;
        }
    }

    public sealed class CampaignQuestCatalog
    {
        [Serializable]
        private sealed class Content { public CampaignQuestDefinition[] Quests; }
        private static CampaignQuestCatalog instance;
        private readonly Dictionary<int, CampaignQuestDefinition> byId;
        private readonly CampaignQuestDefinition[][] lines;
        private readonly Dictionary<int, CampaignQuestDefinition[]> itemSources;

        private CampaignQuestCatalog(CampaignQuestDefinition[] quests)
        {
            byId = quests.ToDictionary(q => q.Id);
            // Keep the introductory stage quest first. The hard and expert chains have stage prerequisites.
            lines = quests.GroupBy(q => q.LineId).Select(line => line.OrderBy(q => q.Id).ToArray())
                .OrderBy(line => line[0].RequiredStageId > 0 ? 2 : line[0].StageId > 0 ? 0 : 1)
                .ThenBy(line => line[0].StageId).ThenBy(line => line[0].LineId).ToArray();
            itemSources = quests.SelectMany(q => q.Rewards.Where(r => r.IsItem).Select(reward => new { reward.ItemId, Quest = q }))
                .GroupBy(r => r.ItemId).ToDictionary(group => group.Key,
                    group => group.Select(r => r.Quest).Distinct().OrderBy(q => q.StageId).ToArray());
        }

        public static CampaignQuestCatalog Load()
        {
            if (instance != null) return instance;
            var stageQuests = Read("CampaignQuests");
            var heroQuests = Read("HeroProgressionQuests");
            var tournament = BattleArena.Tournaments.TournamentCatalog.Load();
            var opening = tournament.OpeningQuest;
            var gladiator = new CampaignQuestDefinition { Id = opening.Id, LineId = opening.LineId, Title = opening.Title,
                Description = opening.Description, Objective = "team_level", Target = 1, RequiredTeamLevel = tournament.RequiredTeamLevel,
                Rewards = new[] { new CampaignQuestReward { Type = opening.RewardType, Amount = opening.RewardAmount, Name = "Турнирные билеты" } } };
            instance = new CampaignQuestCatalog(stageQuests.Concat(heroQuests).Append(gladiator).ToArray());
            return instance;
        }

        private static CampaignQuestDefinition[] Read(string resource)
        {
            var asset = Resources.Load<TextAsset>("BattleArena/" + resource);
            if (asset == null) throw new InvalidOperationException("В проекте отсутствует каталог заданий " + resource);
            return JsonUtility.FromJson<Content>(asset.text).Quests;
        }

        public IReadOnlyList<CampaignQuestDefinition> FindByRewardItem(int itemId) =>
            itemSources.TryGetValue(itemId, out var result) ? result : Array.Empty<CampaignQuestDefinition>();

        public IReadOnlyList<CampaignQuestView> Current(PlayerJourney profile)
        {
            var completed = new HashSet<int>(profile.completedStages);
            var claimed = new HashSet<int>(profile.claimedCampaignQuests ?? Enumerable.Empty<int>());
            var available = new List<CampaignQuestView>(lines.Length);
            foreach (var line in lines)
            {
                var objective = line.FirstOrDefault(q => !claimed.Contains(q.Id)) ?? line[line.Length - 1];
                if (objective.Id == BattleArena.Tournaments.TournamentCatalog.Load().OpeningQuest.Id && profile.teamLevel < objective.RequiredTeamLevel) continue;
                available.Add(Describe(objective, profile, completed, claimed.Contains(objective.Id), true));
            }
            return available;
        }

        internal CampaignQuestView Get(PlayerJourney profile, int id)
        {
            if (!byId.TryGetValue(id, out var quest)) throw new ArgumentOutOfRangeException(nameof(id), "Неизвестное задание кампании.");
            var claimed = new HashSet<int>(profile.claimedCampaignQuests ?? Enumerable.Empty<int>());
            var line = lines.First(group => group[0].LineId == quest.LineId);
            bool current = line.FirstOrDefault(q => !claimed.Contains(q.Id))?.Id == id;
            return Describe(quest, profile, new HashSet<int>(profile.completedStages), claimed.Contains(id), current);
        }

        private static CampaignQuestView Describe(CampaignQuestDefinition quest, PlayerJourney profile,
            HashSet<int> completed, bool claimed, bool current)
        {
            int target = quest.Target > 0 ? quest.Target : 1;
            int progress;
            switch (quest.Objective)
            {
                case "team_level":
                    progress = profile.teamLevel;
                    break;
                case "event_improve_skill":
                    progress = profile.SkillPurchasesForQuests();
                    break;
                case "multi_hero_rank":
                    progress = profile.heroes.Where(h => h.rank >= quest.HeroRank).Select(h => h.unitId).Distinct().Count();
                    break;
                default:
                    progress = completed.Contains(quest.StageId) ? 1 : 0;
                    break;
            }
            progress = Math.Min(progress, target);
            string requirement;
            if (claimed) requirement = "Награда получена";
            else if (!current) requirement = "Сначала получите награду за предыдущее задание этой линии.";
            else if (profile.teamLevel < quest.RequiredTeamLevel) requirement = $"Требуется уровень команды {quest.RequiredTeamLevel}.";
            else if (quest.RequiredStageId > 0 && !completed.Contains(quest.RequiredStageId))
                requirement = $"Сначала пройдите эпизод «{quest.RequiredStageName}» (№{quest.RequiredStageId}).";
            else if (progress < target)
                requirement = quest.StageId > 0 ? quest.Description : $"{quest.Description} · {progress}/{target}";
            else if (CampaignProgress.Pending(profile)) requirement = "Завершите текущий бой, чтобы получить награду.";
            else return new CampaignQuestView(quest, false, true, "Можно получить награду", progress);
            return new CampaignQuestView(quest, claimed, false, requirement, progress);
        }
    }
}
