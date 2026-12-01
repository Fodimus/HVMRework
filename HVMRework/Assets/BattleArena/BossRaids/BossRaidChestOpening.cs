using System;
using System.Collections.Generic;
using System.IO;
using BattleArena.BossRaids;
using BattleArena.Items;

namespace BattleArena.Progression
{
    [Serializable] public sealed class BossRaidChestReward { public int type, itemId, amount; public string tag; }

    [Serializable]
    public sealed class BossRaidChestReceipt
    {
        public string requestId;
        public int chestId, level;
        public List<BossRaidChestReward> rewards;
    }

    public sealed partial class PlayerJourney
    {
        public List<BossRaidChestReceipt> bossRaidChestReceipts;
        public BossRaidChestReceipt LastBossRaidChestReceipt =>
            bossRaidChestReceipts != null && bossRaidChestReceipts.Count > 0 ? bossRaidChestReceipts[bossRaidChestReceipts.Count - 1] : null;

        internal void GrantChestLoot(List<BossRaidChestReward> rewards)
        {
            foreach (var prize in rewards)
            {
                if (prize.amount <= 0) throw new InvalidDataException("Некорректное количество награды сундука.");
                switch (prize.type)
                {
                    case 10: gems = checked(gems + prize.amount); break;
                    case 13: CreditHeroRelic(new HeroRelicStack { variantId = prize.itemId, tag = prize.tag }, prize.amount); break;
                    case 1 when ItemCatalog.Load().TryGetItem(prize.itemId, out _): AddItem(prize.itemId, prize.amount); break;
                    case 29 when prize.itemId >= 22 && prize.itemId <= 26: AddQuantity(ref signs, prize.itemId, prize.amount); break;
                    default: throw new InvalidDataException("Неизвестная награда сундука.");
                }
            }
        }
    }

    public sealed partial class CampaignProgress
    {
        public BossRaidChestReceipt OpenBossRaidChest(int chestId, string requestId)
        {
            if (chestId != 4 && chestId != 5)
                throw new InvalidOperationException("Этот сундук не относится к наградам Охотницы за черепами.");
            if (!Guid.TryParseExact(requestId, "N", out var request) || request == Guid.Empty)
                throw new InvalidOperationException("У открытия сундука отсутствует номер подтверждения.");
            string id = request.ToString("N");
            BossRaidChestReceipt receipt = null;
            Profile = store.Change(p =>
            {
                receipt = p.bossRaidChestReceipts?.Find(r => r.requestId == id);
                if (receipt != null)
                {
                    if (receipt.chestId != chestId) throw new InvalidOperationException("Это подтверждение относится к другому сундуку.");
                    return;
                }
                if (Pending(p)) throw new InvalidOperationException("Сначала завершите текущий бой.");
                var stack = p.bossRaidChests?.Find(c => c.chestId == chestId && c.count > 0);
                if (stack == null) throw new InvalidOperationException("В запасе нет такого сундука.");

                var rewards = BossRaidChestCatalog.Load().Roll(chestId, DateTimeOffset.UtcNow.ToUnixTimeSeconds(),
                    new System.Random(request.GetHashCode()));
                p.GrantChestLoot(rewards);
                --stack.count;
                receipt = new BossRaidChestReceipt { requestId = id, chestId = chestId, level = 1, rewards = rewards };
                (p.bossRaidChestReceipts ??= new List<BossRaidChestReceipt>()).Add(receipt);
            });
            return receipt;
        }
    }
}
