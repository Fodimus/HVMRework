using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
using BattleArena.Collection;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using BattleArena.Ports;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        void BindBossRaid()
        {
            view.BossRaidView.BossRaidRequested += ShowBossRaid;
            view.BossRaidView.BossRaidStageSelected += ShowBossRaidSquad;
        }

        void ShowBossRaid()
        {
            current = Screen.BossRaid;
            var catalog = BossRaidCatalog.Load();
            var p = progress.Profile;
            var cards = catalog.Stages.Select(raid => new BossRaidCard
            {
                Raid = raid, BossPortrait = Portrait(raid.BossUnitId), Wins = p.BossRaidWinCount(raid.Battle.Id),
                Eligible = catalog.CanEnter(p.teamLevel, raid), Energy = p.energy
            }).ToArray();
            string requestId = Guid.NewGuid().ToString("N");
            view.BossRaidView.ShowBossRaids(ProfileText(), cards, p.BossRaidChestCount(4), p.BossRaidChestCount(5),
                type => OpenRaidChest(type,requestId), p.LastBossRaidChestReceipt == null ? null :
                    () => ShowRaidChestLoot(progress.Profile.LastBossRaidChestReceipt));
        }

        void OpenRaidChest(int type,string requestId)
        {
            if (current != Screen.BossRaid) return;
            try { ShowRaidChestLoot(progress.OpenBossRaidChest(type,requestId)); }
            catch (Exception failure) { ShowError(failure); }
        }

        void ShowRaidChestLoot(BossRaidChestReceipt receipt)
        {
            current = Screen.BossRaidChest;
            view.BossRaidView.ShowRaidChestLoot(ProfileText(),receipt.chestId,progress.Profile.gems,ChestLootRows(receipt.rewards),ShowBossRaid);
        }

        RaidLootRow[] ChestLootRows(IEnumerable<BossRaidChestReward> rewards)
        {
            var items = ItemCatalog.Load();
            return rewards.Select(reward =>
            {
                if (reward.type == 10 || reward.type == 29)
                {
                    bool gems = reward.type == 10;
                    string name = gems ? "Самоцветы" : Campaign.CampaignTrophyMilestone.SignName(reward.itemId);
                    string art = gems ? "ChestGems" : "ChestSign" + reward.itemId;
                    return new RaidLootRow { Name = name, Amount = reward.amount,
                        Icon = GameAssets.Load<UnityEngine.Texture2D>("BattleArena/Presentation/Interface/" + art) };
                }
                if (reward.type != 1 || !items.TryGetItem(reward.itemId,out var item)) throw new InvalidOperationException("Неизвестная награда сундука " + reward.itemId);
                var icon = ItemIcon(item);
                if (!icon && item.Category == 4)
                {
                    var hero = HeroCollectionRules.Load().Heroes.FirstOrDefault(h => h.SoulStoneId == item.Id);
                    if (hero != null) icon = Portrait(hero.UnitId);
                }
                return new RaidLootRow { Name = item.Category == 4 ? "Кванты · " + item.Name : item.Name,
                    Amount = reward.amount, Icon = icon };
            }).ToArray();
        }

        void ShowBossRaidSquad(int id)
        {
            var catalog = BossRaidCatalog.Load();
            if (!catalog.TryGetStage(id, out var raid) || !catalog.CanEnter(progress.Profile.teamLevel, raid)) return;
            stage = raid.Battle;
            current = Screen.BossRaidSquad;
            var p = progress.Profile;
            view.CampaignMenuView.ShowSquad(new SquadPage { StageName = $"{stage.Name} · уровень {raid.Level}", Profile = ProfileText(), Capacity = 5,
                Boss = ArenaCard(raid.BossUnitId, raid.Level), Fighters = SquadCards(p), CanFight = p.team.Length > 0 && p.energy >= stage.EnergyCost });
        }

        void ResumeBossRaid()
        {
            if (!BossRaidCatalog.Load().TryGetStage(progress.Profile.attempt.stageId, out var raid))
                throw new InvalidOperationException("Не найден сохранённый бой с боссом.");
            stage = raid.Battle;
            current = Screen.BossRaidSquad;
            StartBattle();
        }

        void ConcludeBossRaid(bool won)
        {
            var prize = progress.FinishBossRaid(stage.Id, attemptToken, won);
            current = Screen.BossRaidResult;
            if (won && rewardSound) sound.PlayOneShot(rewardSound, .5f);
            var reward = won ? $"{BossRaidStage.ChestDisplayName(prize.ChestKey)} × 1   ·   Золото +{prize.Gold}\n" +
                $"Опыт каждого героя +{prize.ExperiencePerHero}" : $"Энергия потрачена: {stage.EnergyCost}";
            view.CampaignMenuView.ShowResult(new ResultPage { Victory = won, StageName = stage.Name,
                Summary = $"Волна {battle.WaveNumber} из {battle.WaveCount}", Reward = reward, BackText = "К боссам" });
        }
    }
}
