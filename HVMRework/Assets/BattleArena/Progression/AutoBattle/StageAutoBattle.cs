using System;
using BattleArena.Campaign;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public long autoBattleSequence;
    }

    public sealed class StageAutoBattleOffer
    {
        public int StageId, Cost;
        public long Sequence;
        public string Unavailable;
        public bool CanRun => Unavailable == null;
    }

    public sealed class StageRaidReceipt
    {
        public StageOutcome Outcome { get; } = new StageOutcome();
        public ItemQuantity[] Trophies { get; internal set; }
        public ItemQuantity[] ExperiencePotions { get; internal set; }
    }

    public sealed partial class CampaignProgress
    {
        public StageAutoBattleOffer GetStageAutoBattle(int stageId)
        {
            if (!campaign.TryGetStage(stageId, out var stage)) throw new ArgumentOutOfRangeException(nameof(stageId));
            return AutoBattleOffer(Profile, stage);
        }

        StageAutoBattleOffer AutoBattleOffer(PlayerJourney player, CampaignStage stage)
        {
            var offer = new StageAutoBattleOffer { StageId = stage.Id, Cost = stage.EnergyCost, Sequence = player.autoBattleSequence };
            if (!Available(player, stage) || !player.completedStages.Contains(stage.Id) || player.BestStageStars(stage.Id) < 3)
                offer.Unavailable = "Соберите 3 звезды, чтобы открыть автобой";
            else if (Pending(player)) offer.Unavailable = "Сначала завершите текущий бой";
            else if (player.energy < offer.Cost) offer.Unavailable = "Недостаточно энергии";
            return offer;
        }

        public StageOutcome RunStageAutoBattle(int stageId, long expectedSequence)
            => SettleStageRaid(stageId, expectedSequence).Outcome;

        public StageRaidReceipt SettleStageRaid(int stageId, long expectedSequence)
        {
            if (!campaign.TryGetStage(stageId, out var stage)) throw new ArgumentOutOfRangeException(nameof(stageId));
            var receipt = new StageRaidReceipt();
            var outcome = receipt.Outcome;
            outcome.TeamExperience = stage.ExperienceReward;
            Profile = store.Change(p =>
            {
                if (p.autoBattleSequence != expectedSequence)
                    throw new InvalidOperationException("Этот автобой уже завершён. Откройте эпизод для следующего автобоя.");
                Regenerate(p);
                var offer = AutoBattleOffer(p, stage);
                if (!offer.CanRun) throw new InvalidOperationException(offer.Unavailable);
                p.energy -= offer.Cost;
                p.RecordIntroSpend(7,offer.Cost);
                p.RecordDailyStageVictory(stage);
                GrantTeamExperience(p, outcome.TeamExperience);
                GrantCampaignLoot(p, stage, outcome, new System.Random(Guid.NewGuid().GetHashCode()));
                receipt.Trophies = outcome.Items.ConvertAll(row => new ItemQuantity { id = row.id, count = row.count }).ToArray();
                receipt.ExperiencePotions = GrantAutoBattlePotions(p, stage.HeroExperienceReward, outcome);
                p.RecordIntroWin();
                p.autoBattleSequence = checked(p.autoBattleSequence + 1);
            });
            return receipt;
        }

        static ItemQuantity[] GrantAutoBattlePotions(PlayerJourney player, int experience, StageOutcome outcome)
        {
            // Calculated per settlement. Six original 28-XP runs produced six 24-XP potions.
            var potions = new System.Collections.Generic.List<ItemQuantity>();
            int balance = experience;
            for (int i = HeroPotionValues.Length - 1; i >= 0; i--)
            {
                var potion = HeroPotionValues[i];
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
