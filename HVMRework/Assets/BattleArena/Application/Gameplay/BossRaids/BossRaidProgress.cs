using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.BossRaids;
namespace BattleArena.Progression
{
    internal sealed class BossRaidProgressComponent
    {

        readonly PlayerJourney core;
        internal BossRaidProgressComponent(PlayerJourney core) => this.core = core;
        public int BossRaidWinCount(int stageId) => core.bossRaidWins?.Find(x => x.stageId == stageId)?.wins ?? 0;
        public long BossRaidChestCount(int chestId) =>
            core.bossRaidChests?.Where(x => x.chestId == chestId && x.count > 0).Sum(x => x.count) ?? 0;
    }

    internal sealed class BossRaidProgress
    {

        readonly CampaignProgress core;
        internal BossRaidProgress(CampaignProgress core) => this.core = core;
        public StageAttempt EnterBossRaid(int id)
        {
            var catalog = BossRaidCatalog.Load();
            if (!catalog.TryGetStage(id, out var raid)) throw new InvalidOperationException("Неизвестный бой с боссом.");
            core.Profile = core.store.Change(p =>
            {
                if (CampaignProgress.Pending(p))
                {
                    if (!p.attempt.IsBossRaid || p.attempt.stageId != id) throw new InvalidOperationException("Сначала завершите начатый бой.");
                    return;
                }
                if (!catalog.CanEnter(p.teamLevel, raid) || p.team.Length == 0)
                    throw new InvalidOperationException("Проверьте уровень команды и выберите героев.");
                core.Regenerate(p);
                int cost = raid.Battle.EnergyCost;
                if (p.energy < cost) throw new InvalidOperationException("Недостаточно энергии.");
                p.energy -= cost;
                p.IntroQuestProgressComponent.RecordIntroSpend(7,cost);
                p.attempt = new StageAttempt { kind = StageAttemptKind.BossRaid, stageId = id, energyPaid = cost,
                    token = Guid.NewGuid().ToString("N"), team = (int[])p.team.Clone() };
            });
            return core.Profile.attempt;
        }

        public BossRaidPrize FinishBossRaid(int id, string token, bool won)
        {
            if (!BossRaidCatalog.Load().TryGetStage(id, out var raid)) throw new InvalidOperationException("Неизвестный бой с боссом.");
            var result = new BossRaidPrize();
            core.Profile = core.store.Change(p =>
            {
                if (!CampaignProgress.Pending(p) || !p.attempt.IsBossRaid || p.attempt.stageId != id || p.attempt.token != token)
                    throw new InvalidOperationException("Попытка боя с боссом уже закрыта.");
                if (won)
                {
                    p.bossRaidWins ??= new List<BossRaidWin>();
                    var record = p.bossRaidWins.Find(x => x.stageId == id);
                    result.First = record == null || record.wins == 0;
                    if (record == null) p.bossRaidWins.Add(record = new BossRaidWin { stageId = id });
                    record.wins = checked(record.wins + 1);
                    result.ChestId = result.First ? raid.FirstChestId : raid.ChestId;
                    result.ChestKey = result.First ? raid.FirstChestKey : raid.ChestKey;
                    p.CampaignTrophyRoadProgressComponent.AddChest(result.ChestId, result.ChestKey, 1);
                    result.Gold = raid.BossMoney;
                    p.coins = checked(p.coins + result.Gold);
                    result.ExperiencePerHero = raid.Battle.HeroExperienceReward / p.attempt.team.Length;
                    if (!core.campaign.TryGetTeamLevel(p.teamLevel, out var level)) throw new InvalidOperationException("Неизвестный уровень команды.");
                    foreach (var unit in p.attempt.team) p.Hero(unit).GainExperience(result.ExperiencePerHero, core.heroThresholds, level.MaxHeroLevel);
                }
                p.attempt = null;
            });
            return result;
        }
    }
}
