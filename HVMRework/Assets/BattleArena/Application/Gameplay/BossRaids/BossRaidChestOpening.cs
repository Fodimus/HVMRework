using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.BossRaids;
using BattleArena.Items;
namespace BattleArena.Progression
{

    internal sealed class BossRaidChestOpeningComponent
    {

        readonly PlayerJourney core;
        internal BossRaidChestOpeningComponent(PlayerJourney core) => this.core = core;
        public BossRaidChestReceipt LastBossRaidChestReceipt =>
            core.bossRaidChestReceipts != null && core.bossRaidChestReceipts.Count > 0 ? core.bossRaidChestReceipts[core.bossRaidChestReceipts.Count - 1] : null;

        internal void GrantChestLoot(List<BossRaidChestReward> rewards)
        {
            foreach (var prize in rewards)
            {
                if (prize.amount <= 0) throw new InvalidDataException("Некорректное количество награды сундука.");
                switch (prize.type)
                {
                    case 10: core.gems = checked(core.gems + prize.amount); break;
                    case 13: core.HeroRelicProgressComponent.CreditHeroRelic(new HeroRelicStack { variantId = prize.itemId, tag = prize.tag }, prize.amount); break;
                    case 1 when ItemCatalog.Load().TryGetItem(prize.itemId, out _): core.AddItem(prize.itemId, prize.amount); break;
                    case 29 when prize.itemId >= 22 && prize.itemId <= 26: CampaignTrophyRoadProgressComponent.AddQuantity(ref core.signs, prize.itemId, prize.amount); break;
                    default: throw new InvalidDataException("Неизвестная награда сундука.");
                }
            }
        }
    }

    internal sealed class BossRaidChestOpening
    {

        readonly CampaignProgress core;
        internal BossRaidChestOpening(CampaignProgress core) => this.core = core;
        public BossRaidChestReceipt OpenBossRaidChest(int chestId, string requestId)
        {
            if (chestId != 4 && chestId != 5)
                throw new InvalidOperationException("Этот сундук не относится к наградам Охотницы за черепами.");
            if (!Guid.TryParseExact(requestId, "N", out var request) || request == Guid.Empty)
                throw new InvalidOperationException("У открытия сундука отсутствует номер подтверждения.");
            string id = request.ToString("N");
            BossRaidChestReceipt receipt = null;
            core.Profile = core.store.Change(p =>
            {
                receipt = p.bossRaidChestReceipts?.Find(r => r.requestId == id);
                if (receipt != null)
                {
                    if (receipt.chestId != chestId) throw new InvalidOperationException("Это подтверждение относится к другому сундуку.");
                    return;
                }
                if (CampaignProgress.Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                var stack = p.bossRaidChests?.Find(c => c.chestId == chestId && c.count > 0);
                if (stack == null) throw new InvalidOperationException("В запасе нет такого сундука.");

                var rewards = BossRaidChestCatalog.Load().Roll(chestId, core.UnixNow,
                    new System.Random(request.GetHashCode()));
                p.BossRaidChestOpeningComponent.GrantChestLoot(rewards);
                --stack.count;
                receipt = new BossRaidChestReceipt { requestId = id, chestId = chestId, level = 1, rewards = rewards };
                (p.bossRaidChestReceipts ??= new List<BossRaidChestReceipt>()).Add(receipt);
            });
            return receipt;
        }
    }
}
