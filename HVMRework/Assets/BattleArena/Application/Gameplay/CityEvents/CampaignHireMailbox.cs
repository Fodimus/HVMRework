using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public string pendingHireRoyaltyRequestId;
        public List<CampaignMercenaryReward> campaignHireMail;
    }

    public sealed partial class CampaignProgress
    {
        public void RememberHireMail(CampaignMercenaryReward[] rewards)
        {
            if(rewards==null) return;
            var available=rewards.Where(r=>r!=null && Guid.TryParse(r.requestId,out _) && r.unitId>0 && r.gold>=0 &&
                r.claimedAt==0 && Profile.collectedHireRoyalties?.Contains(r.requestId)!=true).ToList();
            var cached=Profile.campaignHireMail;
            if((cached?.Count??0)==available.Count && (cached==null || cached.Zip(available,(a,b)=>
                a!=null && a.requestId==b.requestId && a.unitId==b.unitId && a.renterName==b.renterName &&
                a.gold==b.gold && a.expiresAt==b.expiresAt).All(same=>same))) return;
            Profile=store.Change(p=>p.campaignHireMail=available);
        }

        public bool ReserveHireRoyalty(string requestId)
        {
            if(!Guid.TryParse(requestId,out _) || Profile.campaignHireMail?.Any(m=>m.requestId==requestId)!=true)
                return false;
            Profile=store.Change(p=>
            {
                if(!string.IsNullOrEmpty(p.pendingHireRoyaltyRequestId) ||
                    p.collectedHireRoyalties?.Contains(requestId)==true) return;
                if(p.campaignHireMail?.Any(m=>m.requestId==requestId)==true) p.pendingHireRoyaltyRequestId=requestId;
            });
            return Profile.pendingHireRoyaltyRequestId==requestId;
        }

        public void DiscardUnavailableHireLetter(string requestId)
        {
            Profile=store.Change(p=>
            {
                if(p.pendingHireRoyaltyRequestId==requestId) p.pendingHireRoyaltyRequestId=null;
                p.campaignHireMail?.RemoveAll(m=>m.requestId==requestId);
            });
        }
    }
}
