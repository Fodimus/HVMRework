using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
namespace BattleArena.Progression
{
    internal sealed class PlayerJourneyCampaignHireMailbox
    {

        readonly PlayerJourney core;
        internal PlayerJourneyCampaignHireMailbox(PlayerJourney core) => this.core = core;
    }

    internal sealed class CampaignHireMailboxComponent
    {

        readonly CampaignProgress core;
        internal CampaignHireMailboxComponent(CampaignProgress core) => this.core = core;
        public void RememberHireMail(CampaignMercenaryReward[] rewards)
        {
            if(rewards==null) return;
            var available=rewards.Where(r=>r!=null && Guid.TryParse(r.requestId,out _) && r.unitId>0 && r.gold>=0 &&
                r.claimedAt==0 && core.Profile.collectedHireRoyalties?.Contains(r.requestId)!=true).ToList();
            var cached=core.Profile.campaignHireMail;
            if((cached?.Count??0)==available.Count && (cached==null || cached.Zip(available,(a,b)=>
                a!=null && a.requestId==b.requestId && a.unitId==b.unitId && a.renterName==b.renterName &&
                a.gold==b.gold && a.expiresAt==b.expiresAt).All(same=>same))) return;
            core.Profile=core.store.Change(p=>p.campaignHireMail=available);
        }

        public bool ReserveHireRoyalty(string requestId)
        {
            if(!Guid.TryParse(requestId,out _) || core.Profile.campaignHireMail?.Any(m=>m.requestId==requestId)!=true)
                return false;
            core.Profile=core.store.Change(p=>
            {
                if(!string.IsNullOrEmpty(p.pendingHireRoyaltyRequestId) ||
                    p.collectedHireRoyalties?.Contains(requestId)==true) return;
                if(p.campaignHireMail?.Any(m=>m.requestId==requestId)==true) p.pendingHireRoyaltyRequestId=requestId;
            });
            return core.Profile.pendingHireRoyaltyRequestId==requestId;
        }

        public void DiscardUnavailableHireLetter(string requestId)
        {
            core.Profile=core.store.Change(p=>
            {
                if(p.pendingHireRoyaltyRequestId==requestId) p.pendingHireRoyaltyRequestId=null;
                p.campaignHireMail?.RemoveAll(m=>m.requestId==requestId);
            });
        }
    }
}
