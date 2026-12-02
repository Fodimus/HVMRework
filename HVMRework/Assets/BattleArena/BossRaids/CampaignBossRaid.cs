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
    internal sealed class CampaignBossRaid
    {

        readonly CampaignScene core;
        internal CampaignBossRaid(CampaignScene core) => this.core = core;
        internal void BindBossRaid()
        {
            core.view.BossRaidView.BossRaidRequested += ShowBossRaid;
            core.view.BossRaidView.BossRaidStageSelected += ShowBossRaidSquad;
        }

        internal void ShowBossRaid()
        {
            core.current = CampaignScreen.BossRaid;
            var catalog = BossRaidCatalog.Load();
            var p = core.progress.Profile;
            var cards = catalog.Stages.Select(raid => new BossRaidCard
            {
                Raid = raid, BossPortrait = core.HeroCards.Portrait(raid.BossUnitId), Wins = p.BossRaidProgressComponent.BossRaidWinCount(raid.Battle.Id),
                Eligible = catalog.CanEnter(p.teamLevel, raid), Energy = p.energy
            }).ToArray();
            string requestId = Guid.NewGuid().ToString("N");
            core.view.BossRaidView.ShowBossRaids(core.CampaignFlow.ProfileText(), cards, p.BossRaidProgressComponent.BossRaidChestCount(4), p.BossRaidProgressComponent.BossRaidChestCount(5),
                type => OpenRaidChest(type,requestId), p.BossRaidChestOpeningComponent.LastBossRaidChestReceipt == null ? null :
                    () => ShowRaidChestLoot(core.progress.Profile.BossRaidChestOpeningComponent.LastBossRaidChestReceipt));
        }

        internal void OpenRaidChest(int type,string requestId)
        {
            if (core.current != CampaignScreen.BossRaid) return;
            try { ShowRaidChestLoot(core.progress.BossRaidChestOpening.OpenBossRaidChest(type,requestId)); }
            catch (Exception failure) { core.CampaignFlow.ShowError(failure); }
        }

        internal void ShowRaidChestLoot(BossRaidChestReceipt receipt)
        {
            core.current = CampaignScreen.BossRaidChest;
            core.view.BossRaidView.ShowRaidChestLoot(core.CampaignFlow.ProfileText(),receipt.chestId,core.progress.Profile.gems,ChestLootRows(receipt.rewards),ShowBossRaid);
        }

        internal RaidLootRow[] ChestLootRows(IEnumerable<BossRaidChestReward> rewards)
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
                var icon = core.HeroCards.ItemIcon(item);
                if (!icon && item.Category == 4)
                {
                    var hero = HeroCollectionRules.Load().Heroes.FirstOrDefault(h => h.SoulStoneId == item.Id);
                    if (hero != null) icon = core.HeroCards.Portrait(hero.UnitId);
                }
                return new RaidLootRow { Name = item.Category == 4 ? "Кванты · " + item.Name : item.Name,
                    Amount = reward.amount, Icon = icon };
            }).ToArray();
        }

        internal void ShowBossRaidSquad(int id)
        {
            var catalog = BossRaidCatalog.Load();
            if (!catalog.TryGetStage(id, out var raid) || !catalog.CanEnter(core.progress.Profile.teamLevel, raid)) return;
            core.stage = raid.Battle;
            core.current = CampaignScreen.BossRaidSquad;
            var p = core.progress.Profile;
            core.view.CampaignMenuView.ShowSquad(new SquadPage { StageName = $"{core.stage.Name} · уровень {raid.Level}", Profile = core.CampaignFlow.ProfileText(), Capacity = 5,
                Boss = core.CampaignArena.ArenaCard(raid.BossUnitId, raid.Level), Fighters = core.SquadScreen.SquadCards(p), CanFight = p.team.Length > 0 && p.energy >= core.stage.EnergyCost });
        }

        internal void ResumeBossRaid()
        {
            if (!BossRaidCatalog.Load().TryGetStage(core.progress.Profile.attempt.stageId, out var raid))
                throw new InvalidOperationException("Не найден сохранённый бой с боссом.");
            core.stage = raid.Battle;
            core.current = CampaignScreen.BossRaidSquad;
            core.BattleFlow.StartBattle();
        }

        internal void ConcludeBossRaid(bool won)
        {
            var prize = core.progress.BossRaidProgress.FinishBossRaid(core.stage.Id, core.attemptToken, won);
            core.current = CampaignScreen.BossRaidResult;
            if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound, .5f);
            var reward = won ? $"{BossRaidStage.ChestDisplayName(prize.ChestKey)} × 1   ·   Золото +{prize.Gold}\n" +
                $"Опыт каждого героя +{prize.ExperiencePerHero}" : $"Энергия потрачена: {core.stage.EnergyCost}";
            core.view.CampaignMenuView.ShowResult(new ResultPage { Victory = won, StageName = core.stage.Name,
                Summary = $"Волна {core.battle.WaveNumber} из {core.battle.WaveCount}", Reward = reward, BackText = "К боссам" });
        }
    }
}
