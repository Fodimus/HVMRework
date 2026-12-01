using System;
using BattleArena.Online;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class GuildRecruitmentOrder
    {
        public string guestId, guildId, requestId;
        public string[] tags;
        public int price;
    }

    public sealed partial class PlayerJourney
    {
        public GuildRecruitmentOrder guildRecruitmentOrder;
    }

    public sealed partial class CampaignProgress
    {
        public GuildRecruitmentOrder ReserveRecruitment(string guest, string guild, string[] selection)
        {
            string[] tags = GuildRecruitmentRules.Normalize(selection);
            if (tags == null) throw new InvalidOperationException("Выберите три разные активности.");
            Profile = store.Change(p =>
            {
                if (!string.IsNullOrEmpty(p.guildRecruitmentOrder?.requestId))
                    throw new InvalidOperationException("Предыдущее объявление ожидает подтверждения. Обновите окно.");
                if (p.gems < GuildRecruitmentRules.Price) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems -= GuildRecruitmentRules.Price;
                p.guildRecruitmentOrder = new GuildRecruitmentOrder { guestId = guest, guildId = guild, tags = tags,
                    requestId = Guid.NewGuid().ToString("N"), price = GuildRecruitmentRules.Price };
            });
            return Profile.guildRecruitmentOrder;
        }

        public void SettleRecruitment(string requestId, bool refund)
        {
            Profile = store.Change(p =>
            {
                var order = p.guildRecruitmentOrder;
                if (string.IsNullOrEmpty(requestId) || order?.requestId != requestId) return;
                if (refund) p.gems = checked(p.gems + order.price);
                p.guildRecruitmentOrder = null;
            });
        }
    }
}
