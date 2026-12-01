using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.CityEvents
{
    public sealed class CityInboxLetter
    {
        public string Key,Title,Body,Status;
        public bool CanTake,RichText;
        public int? Gold;
    }
}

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

namespace BattleArena
{
    using CityEvents;

    public sealed partial class CampaignGame
    {
        const string HireLetterPrefix="Hire-";
        bool syncingHireMail,selectedMailTab;
        float nextHireMailSync;
        string hireMailStatus;

        CityInboxLetter[] CityLetters(DateTimeOffset now)
        {
            var rows=new List<CityInboxLetter>();
            string pending=progress.Profile.pendingHireRoyaltyRequestId;
            long utc=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            if(OnlineClient.HasIdentity && progress.Profile.campaignHireMail!=null)
            foreach(var reward in progress.Profile.campaignHireMail)
            {
                if(reward==null || (reward.expiresAt<=utc && reward.requestId!=pending)) continue;
                string hero=fighters.TryGetFighter(reward.unitId,out var unit) ? unit.DisplayName : "№"+reward.unitId;
                string name=reward.renterName??"";
                bool rich=name.IndexOfAny(new[]{'<','>'})<0 && hero.IndexOfAny(new[]{'<','>'})<0;
                if(rich) { name="<color=#0fe7ff>"+name+"</color>"; hero="<color=#0fe7ff>"+hero+"</color>"; }
                bool waiting=pending==reward.requestId;
                rows.Add(new CityInboxLetter { Key=HireLetterPrefix+reward.requestId, Title="Союзник использовал наемника",
                    Body=name+" использовал вашего героя "+hero+". Вы получаете награду.",RichText=rich,Gold=reward.gold,
                    Status=waiting ? hireMailStatus : null,CanTake=string.IsNullOrEmpty(pending) || (waiting && !syncingHireMail) });
            }
            rows.AddRange(progress.Inbox(now).Select(m=>new CityInboxLetter { Key=m.id.ToString(),Title=m.title,
                Body=m.Description(progress.Profile.teamLevel),CanTake=progress.CanTakeMail(m,now) }));
            return rows.ToArray();
        }

        void TakeCityLetter(string key)
        {
            if(key.StartsWith(HireLetterPrefix,StringComparison.Ordinal))
            {
                if(!OnlineClient.HasIdentity || !progress.ReserveHireRoyalty(key.Substring(HireLetterPrefix.Length))) return;
                openedMail=key;
                hireMailStatus="Проверяем выплату…";
                nextHireMailSync=0;
                SyncHireMail();
            }
            else if(int.TryParse(key,out int id))
            {
                progress.TakeMail(id,CampaignProgress.CityEventNow);
                openedMail=null;
            }
            DrawCityMail();
        }

        async void SyncHireMail()
        {
            if(syncingHireMail || Time.unscaledTime<nextHireMailSync || !OnlineClient.HasIdentity) return;
            syncingHireMail=true;
            string pending=progress.Profile.pendingHireRoyaltyRequestId;
            nextHireMailSync=Time.unscaledTime+20f;
            try
            {
                if(!string.IsNullOrEmpty(pending))
                {
                    var receipt=await OnlineClient.ClaimCampaignMercenaryReward(pending);
                    if(!this) return;
                    if(receipt?.requestId!=pending) throw new InvalidOperationException("Не удалось сверить выплату.");
                    progress.CollectHireRoyalty(receipt);
                }
                var inbox=await OnlineClient.CampaignMercenaryRewards();
                if(!this) return;
                progress.RememberHireMail(inbox.rewards);
                hireMailStatus=null;
            }
            catch(GuildServiceFailure error) when(error.Code=="hire_mail_expired" || error.Code=="hire_mail_missing")
            {
                if(this && !string.IsNullOrEmpty(pending)) progress.DiscardUnavailableHireLetter(pending);
            }
            catch(Exception)
            {
                if(this && !string.IsNullOrEmpty(pending)) hireMailStatus="Нет подтверждения. Можно повторить.";
            }
            finally
            {
                syncingHireMail=false;
                if(this)
                {
                    if(string.IsNullOrEmpty(pending) && !string.IsNullOrEmpty(progress.Profile.pendingHireRoyaltyRequestId))
                        nextHireMailSync=0;
                    if(current==Screen.City) AddCityEventButtons();
                    if(current==Screen.CityMail)
                    {
                        var now=CampaignProgress.CityEventNow;
                        if(!selectedMailTab && CityLetters(now).Any(m=>m.Key.StartsWith(HireLetterPrefix,StringComparison.Ordinal)))
                            mailShowsEvents=false;
                        if(mailFingerprint!=InboxState(now)) DrawCityMail();
                    }
                }
            }
        }
    }
}
