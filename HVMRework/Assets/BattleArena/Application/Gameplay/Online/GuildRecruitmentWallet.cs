using System;
using BattleArena.Online;
namespace BattleArena.Progression
{

    internal sealed class GuildRecruitmentWalletComponent
    {

        readonly PlayerJourney core;
        internal GuildRecruitmentWalletComponent(PlayerJourney core) => this.core = core;
    }

    internal sealed class GuildRecruitmentWallet
    {

        readonly CampaignProgress core;
        internal GuildRecruitmentWallet(CampaignProgress core) => this.core = core;
        public GuildRecruitmentOrder ReserveRecruitment(string guest, string guild, string[] selection)
        {
            string[] tags = GuildRecruitmentRules.Normalize(selection);
            if (tags == null) throw new InvalidOperationException("Выберите три разные активности.");
            core.Profile = core.store.Change(p =>
            {
                if (!string.IsNullOrEmpty(p.guildRecruitmentOrder?.requestId))
                    throw new InvalidOperationException("Предыдущее объявление ожидает подтверждения. Обновите окно.");
                if (p.gems < GuildRecruitmentRules.Price) throw new InvalidOperationException("Недостаточно кристаллов.");
                p.gems -= GuildRecruitmentRules.Price;
                p.guildRecruitmentOrder = new GuildRecruitmentOrder { guestId = guest, guildId = guild, tags = tags,
                    requestId = Guid.NewGuid().ToString("N"), price = GuildRecruitmentRules.Price };
            });
            return core.Profile.guildRecruitmentOrder;
        }

        public void SettleRecruitment(string requestId, bool refund)
        {
            core.Profile = core.store.Change(p =>
            {
                var order = p.guildRecruitmentOrder;
                if (string.IsNullOrEmpty(requestId) || order?.requestId != requestId) return;
                if (refund) p.gems = checked(p.gems + order.price);
                p.guildRecruitmentOrder = null;
            });
        }
    }
}
