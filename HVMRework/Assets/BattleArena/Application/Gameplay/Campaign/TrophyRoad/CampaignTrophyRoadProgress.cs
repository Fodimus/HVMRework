using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
namespace BattleArena.Progression
{
    internal sealed class CampaignTrophyRoadProgressComponent
    {

        readonly PlayerJourney core;
        internal CampaignTrophyRoadProgressComponent(PlayerJourney core) => this.core = core;

        public bool HasCampaignTrophy(int id) => core.claimedCampaignTrophies?.Contains(id) == true;

        internal static void AddQuantity(ref List<ItemQuantity> quantities, int id, int count)
        {
            if (count <= 0) return;
            quantities ??= new List<ItemQuantity>();
            // The trophy and daily signs wallets display the sum of all matching legacy rows.
            long current = quantities.Where(x => x.id == id).Sum(x => x.count);
            if (current > long.MaxValue - count) throw new OverflowException("Переполнен кошелёк награды.");
            var stack = quantities.Find(x => x.id == id);
            if (stack == null) quantities.Add(stack = new ItemQuantity { id = id });
            stack.count = checked(stack.count + count);
        }

        internal void AddChest(int id, string key, int count)
        {
            if (count <= 0) return;
            if (core.BossRaidProgressComponent.BossRaidChestCount(id) > long.MaxValue - count) throw new OverflowException("Переполнен запас сундуков.");
            core.bossRaidChests ??= new List<BossRaidChest>();
            var chest = core.bossRaidChests.Find(x => x.chestId == id && x.count >= 0);
            if (chest == null) core.bossRaidChests.Add(chest = new BossRaidChest { chestId = id, chestKey = key });
            chest.count = checked(chest.count + count);
        }

        public long CampaignTrophyBalance(CampaignTrophyMilestone row)
        {
            switch (row.Type)
            {
                case 0: return core.BossRaidProgressComponent.BossRaidChestCount(row.ChestId);
                case 1: return core.GetItemCount(row.RewardId);
                case 3: return core.coins;
                case 9: return core.energy;
                case 100: return core.teamRewardPairChests?.Where(s => s.id == row.RewardId).Sum(s => s.count) ?? 0;
                default: return core.signs?.Where(s => s.id == row.Type).Sum(s => s.count) ?? 0;
            }
        }
    }

    internal sealed class CampaignTrophyRoadProgress
    {

        readonly CampaignProgress core;
        internal CampaignTrophyRoadProgress(CampaignProgress core) => this.core = core;
        public int CampaignTrophyStars(out int ungraded) => CampaignTrophyStars(core.Profile, out ungraded);

        internal int CampaignTrophyStars(PlayerJourney p, out int ungraded)
        {
            var best = new Dictionary<int, int>();
            if (p.stageGrades != null)
                foreach (var grade in p.stageGrades)
                    if (grade != null && grade.stars >= 1 && grade.stars <= 3 &&
                        core.campaign.TryGetStage(grade.stageId, out _) &&
                        (!best.TryGetValue(grade.stageId, out int saved) || grade.stars > saved))
                        best[grade.stageId] = grade.stars;
            if (p.threeStarStages != null)
                foreach (int id in p.threeStarStages)
                    if (core.campaign.TryGetStage(id, out _)) best[id] = 3;
            ungraded = p.completedStages?.Distinct().Count(id => !best.ContainsKey(id) && core.campaign.TryGetStage(id, out _)) ?? 0;
            return best.Values.Sum();
        }

        public bool ClaimCampaignTrophy(int id)
        {
            if (!CampaignTrophyRoadCatalog.Load().TryGet(id, out var row))
                throw new InvalidOperationException("Награда не найдена.");
            bool granted = false;
            core.Profile = core.store.Change(p =>
            {
                if (p.CampaignTrophyRoadProgressComponent.HasCampaignTrophy(id)) return;
                if (CampaignProgress.Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                if (CampaignTrophyStars(p, out _) < row.Stars)
                    throw new InvalidOperationException("Для этой награды пока недостаточно звёзд.");
                switch (row.Type)
                {
                    case 0: p.CampaignTrophyRoadProgressComponent.AddChest(row.ChestId, row.ChestKey, row.Amount); break;
                    case 1: p.AddItem(row.RewardId, row.Amount); break;
                    case 3: p.coins = checked(p.coins + row.Amount); break;
                    case 9:
                        core.Regenerate(p);
                        p.energy = checked(p.energy + row.Amount);
                        break;
                    case 22: case 23: case 24: case 25: case 26:
                        CampaignTrophyRoadProgressComponent.AddQuantity(ref p.signs, row.Type, row.Amount);
                        break;
                    case 100: CampaignTrophyRoadProgressComponent.AddQuantity(ref p.teamRewardPairChests, row.RewardId, row.Amount); break;
                    default: throw new InvalidOperationException("Неподдерживаемый тип награды.");
                }
                (p.claimedCampaignTrophies ??= new List<int>()).Add(id);
                granted = true;
            });
            return granted;
        }
    }
}
