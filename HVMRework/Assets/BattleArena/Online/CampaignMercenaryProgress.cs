using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;

namespace BattleArena.Progression
{
    [Serializable] public sealed class CampaignHireOrder
    {
        public string requestId, guildId, renterId, postingId, ownerId;
        public int unitId, price, teamLevel;
    }

    [Serializable] public sealed class CampaignHiredHero
    {
        public string requestId, ownerName;
        public NetworkArenaHero hero;
        public int power;
        public bool included;
    }

    public sealed partial class PlayerJourney
    {
        public CampaignHireOrder campaignHireOrder;
        public CampaignHiredHero campaignMercenary;
        public List<string> collectedHireRoyalties;

        public CampaignHireOrder PendingCampaignHire => string.IsNullOrEmpty(campaignHireOrder?.requestId) ? null : campaignHireOrder;
        public CampaignHiredHero ActiveCampaignHire => string.IsNullOrEmpty(campaignMercenary?.requestId) || (campaignMercenary.hero?.unitId??0)<=0 ? null : campaignMercenary;

        public bool CanFieldMercenary(int unitId) => team.Length < 5 && !team.Contains(unitId);
        public bool FieldsMercenary => ActiveCampaignHire?.hero!=null && campaignMercenary.included &&
            CanFieldMercenary(campaignMercenary.hero.unitId);
    }

    public sealed partial class CampaignProgress
    {
        public const int GuildTeamLevel=10;

        public CampaignHireOrder ReserveCampaignHire(string renter, CampaignMercenaryOffer offer)
        {
            if (string.IsNullOrEmpty(renter) || offer?.hero==null || offer.hero.unitId<=0 || offer.price<0 ||
                string.IsNullOrEmpty(offer.ownerId) || string.IsNullOrEmpty(offer.postingId) ||
                string.IsNullOrEmpty(offer.guildId) || !offer.available || renter==offer.ownerId)
                throw new InvalidOperationException("Этот наёмник недоступен.");
            Profile=store.Change(p=>
            {
                if (p.teamLevel<GuildTeamLevel || Pending(p) || p.PendingCampaignHire!=null ||
                    p.ActiveCampaignHire!=null || !p.CanFieldMercenary(offer.hero.unitId))
                    throw new InvalidOperationException("Проверьте свободное место и состав отряда.");
                if(p.coins<offer.price) throw new InvalidOperationException("Недостаточно золота.");
                p.coins-=offer.price;
                p.campaignHireOrder=new CampaignHireOrder { requestId=Guid.NewGuid().ToString("N"),guildId=offer.guildId,
                    renterId=renter,postingId=offer.postingId,ownerId=offer.ownerId,unitId=offer.hero.unitId,
                    price=offer.price,teamLevel=p.teamLevel };
            });
            return Profile.campaignHireOrder;
        }

        public void SettleCampaignHire(CampaignMercenaryHire receipt)
        {
            Profile=store.Change(p=>
            {
                var order=p.PendingCampaignHire;
                if(order==null) return;
                if(receipt==null || receipt.requestId!=order.requestId || receipt.guildId!=order.guildId ||
                    receipt.renterId!=order.renterId || receipt.ownerId!=order.ownerId ||
                    receipt.postingId!=order.postingId || receipt.price!=order.price || receipt.hero?.unitId!=order.unitId)
                    throw new InvalidOperationException("Подтверждение найма не совпадает с заказом.");
                p.campaignMercenary=new CampaignHiredHero { requestId=order.requestId,hero=receipt.hero,
                    power=receipt.power,ownerName=receipt.ownerName,included=p.CanFieldMercenary(order.unitId) };
                p.campaignHireOrder=null;
            });
        }

        public void RefundCampaignHire(string requestId)
        {
            Profile=store.Change(p=>
            {
                var order=p.PendingCampaignHire;
                if(order==null || order.requestId!=requestId) return;
                p.coins=checked(p.coins+order.price);
                p.campaignHireOrder=null;
            });
        }

        public void SelectHiredHero(bool include)
        {
            Profile=store.Change(p=>
            {
                var hire=p.ActiveCampaignHire;
                if(hire?.hero==null || Pending(p) || (include && !p.CanFieldMercenary(hire.hero.unitId)))
                    throw new InvalidOperationException("Наёмника нельзя добавить в этот состав.");
                hire.included=include;
            });
        }

        public void CollectHireRoyalty(CampaignMercenaryReward reward)
        {
            if(reward==null || !Guid.TryParse(reward.requestId,out _) || reward.claimedAt<=0 || reward.gold<0)
                throw new InvalidOperationException("Служба не подтвердила получение награды.");
            Profile=store.Change(p=>
            {
                p.collectedHireRoyalties ??= new List<string>();
                if(p.pendingHireRoyaltyRequestId==reward.requestId) p.pendingHireRoyaltyRequestId=null;
                p.campaignHireMail?.RemoveAll(m=>m.requestId==reward.requestId);
                if(p.collectedHireRoyalties.Contains(reward.requestId)) return;
                p.coins=checked(p.coins+reward.gold);
                p.collectedHireRoyalties.Add(reward.requestId);
            });
        }
    }
}
