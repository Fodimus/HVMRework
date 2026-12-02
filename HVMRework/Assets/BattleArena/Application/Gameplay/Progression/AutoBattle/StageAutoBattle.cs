using System;
using BattleArena.Campaign;
namespace BattleArena.Progression
{
    internal sealed class StageAutoBattleComponent
    {

        readonly PlayerJourney core;
        internal StageAutoBattleComponent(PlayerJourney core) => this.core = core;
    }

    public sealed class StageRaidReceipt
    {
        public StageOutcome Outcome { get; } = new StageOutcome();
        public ItemQuantity[] Trophies { get; internal set; }
        public ItemQuantity[] ExperiencePotions { get; internal set; }
    }

    internal sealed class StageAutoBattle
    {

        readonly CampaignProgress core;
        internal StageAutoBattle(CampaignProgress core) => this.core = core;
        public StageAutoBattleOffer GetStageAutoBattle(int stageId)
        {
            if (!core.campaign.TryGetStage(stageId, out var stage)) throw new ArgumentOutOfRangeException(nameof(stageId));
            return AutoBattleOffer(core.Profile, stage);
        }

        internal StageAutoBattleOffer AutoBattleOffer(PlayerJourney player, CampaignStage stage)
        {
            var offer = new StageAutoBattleOffer { StageId = stage.Id, Cost = stage.EnergyCost, Sequence = player.autoBattleSequence };
            if (!CampaignProgress.Available(player, stage) || !player.completedStages.Contains(stage.Id) || player.CampaignStageStars.BestStageStars(stage.Id) < 3)
                offer.Unavailable = "Соберите 3 звезды, чтобы открыть автобой";
            else if (CampaignProgress.Pending(player)) offer.Unavailable = "Сначала завершите текущий бой";
            else if (player.energy < offer.Cost) offer.Unavailable = "Недостаточно энергии";
            return offer;
        }

        public StageOutcome RunStageAutoBattle(int stageId, long expectedSequence)
            => SettleStageRaid(stageId, expectedSequence).Outcome;

        public StageRaidReceipt SettleStageRaid(int stageId, long expectedSequence)
        {
            if (!core.campaign.TryGetStage(stageId, out var stage)) throw new ArgumentOutOfRangeException(nameof(stageId));
            var receipt = new StageRaidReceipt();
            var outcome = receipt.Outcome;
            outcome.TeamExperience = stage.ExperienceReward;
            core.Profile = core.store.Change(p =>
            {
                if (p.autoBattleSequence != expectedSequence)
                    throw new InvalidOperationException("Этот автобой уже завершён. Откройте эпизод для следующего автобоя.");
                core.Regenerate(p);
                var offer = AutoBattleOffer(p, stage);
                if (!offer.CanRun) throw new InvalidOperationException(offer.Unavailable);
                p.energy -= offer.Cost;
                p.IntroQuestProgressComponent.RecordIntroSpend(7,offer.Cost);
                p.DailyQuestProgressComponent.RecordDailyStageVictory(stage, core.DailyQuestProgress.CurrentQuestDay);
                core.GrantTeamExperience(p, outcome.TeamExperience);
                core.GrantCampaignLoot(p, stage, outcome, new System.Random(Guid.NewGuid().GetHashCode()));
                receipt.Trophies = outcome.Items.ConvertAll(row => new ItemQuantity { id = row.id, count = row.count }).ToArray();
                receipt.ExperiencePotions = GrantAutoBattlePotions(p, stage.HeroExperienceReward, outcome);
                p.IntroQuestProgressComponent.RecordIntroWin();
                p.autoBattleSequence = checked(p.autoBattleSequence + 1);
            });
            return receipt;
        }

        internal 
        static ItemQuantity[] GrantAutoBattlePotions(PlayerJourney player, int experience, StageOutcome outcome)
        {
            // Calculated per settlement. Six original 28-XP runs produced six 24-XP potions.
            var potions = new System.Collections.Generic.List<ItemQuantity>();
            int balance = experience;
            for (int i = CampaignProgress.HeroPotionValues.Length - 1; i >= 0; i--)
            {
                var potion = CampaignProgress.HeroPotionValues[i];
                int count = balance / potion.Experience;
                if (count <= 0) continue;
                balance %= potion.Experience;
                player.AddItem(potion.ItemId, count);
                potions.Add(new ItemQuantity { id = potion.ItemId, count = count });
                var existing = outcome.Items.Find(row => row.id == potion.ItemId);
                if (existing != null) existing.count += count;
                else outcome.Items.Add(new ItemQuantity { id = potion.ItemId, count = count });
            }
            return potions.ToArray();
        }
    }
}
