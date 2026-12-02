using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using Cysharp.Threading.Tasks;
namespace BattleArena
{
    using CityEvents;

    internal sealed class CampaignHireMailbox
    {

        readonly CampaignGame core;
        internal CampaignHireMailbox(CampaignGame core) => this.core = core;
        internal         const string HireLetterPrefix="Hire-";
        internal bool syncingHireMail,selectedMailTab;
        internal float nextHireMailSync;
        internal string hireMailStatus;

        internal CityInboxLetter[] CityLetters(DateTimeOffset now)
        {
            var rows=new List<CityInboxLetter>();
            string pending=core.progress.Profile.pendingHireRoyaltyRequestId;
            long utc=core.progress.UnixNow;
            if(core.CampaignArena.OnlineClient.HasIdentity && core.progress.Profile.campaignHireMail!=null)
            foreach(var reward in core.progress.Profile.campaignHireMail)
            {
                if(reward==null || (reward.expiresAt<=utc && reward.requestId!=pending)) continue;
                string hero=core.fighters.TryGetFighter(reward.unitId,out var unit) ? unit.DisplayName : "№"+reward.unitId;
                string name=reward.renterName??"";
                bool rich=name.IndexOfAny(new[]{'<','>'})<0 && hero.IndexOfAny(new[]{'<','>'})<0;
                if(rich) { name="<color=#0fe7ff>"+name+"</color>"; hero="<color=#0fe7ff>"+hero+"</color>"; }
                bool waiting=pending==reward.requestId;
                rows.Add(new CityInboxLetter { Key=HireLetterPrefix+reward.requestId, Title="Союзник использовал наемника",
                    Body=name+" использовал вашего героя "+hero+". Вы получаете награду.",RichText=rich,Gold=reward.gold,
                    Status=waiting ? hireMailStatus : null,CanTake=string.IsNullOrEmpty(pending) || (waiting && !syncingHireMail) });
            }
            rows.AddRange(core.progress.CityEventProgress.Inbox(now).Select(m=>new CityInboxLetter { Key=m.id.ToString(),Title=m.title,
                Body=m.Description(core.progress.Profile.teamLevel),CanTake=core.progress.CityEventProgress.CanTakeMail(m,now) }));
            return rows.ToArray();
        }

        internal void TakeCityLetter(string key)
        {
            if(key.StartsWith(HireLetterPrefix,StringComparison.Ordinal))
            {
                if(!core.CampaignArena.OnlineClient.HasIdentity || !core.progress.CampaignHireMailboxComponent.ReserveHireRoyalty(key.Substring(HireLetterPrefix.Length))) return;
                core.CampaignEventNavigation.openedMail=key;
                hireMailStatus="Проверяем выплату…";
                nextHireMailSync=0;
                SyncHireMail().Forget();
            }
            else if(int.TryParse(key,out int id))
            {
                core.progress.CityEventProgress.TakeMail(id,core.progress.CityEventProgress.CityEventNow);
                core.CampaignEventNavigation.openedMail=null;
            }
            core.CampaignEventNavigation.DrawCityMail();
        }

        internal 
        async UniTaskVoid SyncHireMail()
        {
            if(syncingHireMail || Time.unscaledTime<nextHireMailSync || !core.CampaignArena.OnlineClient.HasIdentity) return;
            syncingHireMail=true;
            string pending=core.progress.Profile.pendingHireRoyaltyRequestId;
            nextHireMailSync=Time.unscaledTime+20f;
            try
            {
                if(!string.IsNullOrEmpty(pending))
                {
                    var receipt=await core.CampaignArena.OnlineClient.CampaignMercenariesPart.ClaimCampaignMercenaryReward(pending);
                    if(!core) return;
                    if(receipt?.requestId!=pending) throw new InvalidOperationException("Не удалось сверить выплату.");
                    core.progress.CampaignMercenaryProgress.CollectHireRoyalty(receipt);
                }
                var inbox=await core.CampaignArena.OnlineClient.CampaignMercenariesPart.CampaignMercenaryRewards();
                if(!core) return;
                core.progress.CampaignHireMailboxComponent.RememberHireMail(inbox.rewards);
                hireMailStatus=null;
            }
            catch(GuildServiceFailure error) when(error.Code=="hire_mail_expired" || error.Code=="hire_mail_missing")
            {
                if(core && !string.IsNullOrEmpty(pending)) core.progress.CampaignHireMailboxComponent.DiscardUnavailableHireLetter(pending);
            }
            catch(Exception)
            {
                if(core && !string.IsNullOrEmpty(pending)) hireMailStatus="Нет подтверждения. Можно повторить.";
            }
            finally
            {
                syncingHireMail=false;
                if(core)
                {
                    if(string.IsNullOrEmpty(pending) && !string.IsNullOrEmpty(core.progress.Profile.pendingHireRoyaltyRequestId))
                        nextHireMailSync=0;
                    if(core.current==CampaignGameScreen.City) core.CampaignEventNavigation.AddCityEventButtons();
                    if(core.current==CampaignGameScreen.CityMail)
                    {
                        var now=core.progress.CityEventProgress.CityEventNow;
                        if(!selectedMailTab && CityLetters(now).Any(m=>m.Key.StartsWith(HireLetterPrefix,StringComparison.Ordinal)))
                            core.CampaignEventNavigation.mailShowsEvents=false;
                        if(core.CampaignEventNavigation.mailFingerprint!=core.CampaignEventNavigation.InboxState(now)) core.CampaignEventNavigation.DrawCityMail();
                    }
                }
            }
        }
    }
}
