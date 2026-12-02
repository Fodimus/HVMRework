using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignMercenarySelection
    {

        readonly CampaignScene core;
        internal CampaignMercenarySelection(CampaignScene core) => this.core = core;
        internal HirePage hirePage;
        internal int hireRead;
        internal CampaignMercenaryOffer[] availableAllies = Array.Empty<CampaignMercenaryOffer>();
        internal CampaignMercenaryOffer candidateAlly;
        internal string hireTag="", hireMessage="";
        internal string hireGuestId;
        internal bool waitingForHire;

        internal 
        async UniTaskVoid OpenCampaignHire()
        {
            if(core.current!=CampaignScreen.Squad || !core.CampaignFirstEpisode.episodeTeamVisible || core.CampaignFirstEpisode.episodeTutorial || core.progress.Profile.teamLevel<CampaignGuildHydra.GuildTeamLevel ||
                core.progress.Profile.CampaignMercenaryProgressComponent.ActiveCampaignHire!=null || core.progress.Profile.CampaignMercenaryProgressComponent.PendingCampaignHire!=null) return;
            int read=++hireRead;
            hireTag=hireMessage="";
            candidateAlly=null;
            if(!core.CampaignArena.OnlineClient.HasIdentity) { AskToJoinForHire(); return; }
            hirePage=HirePage.Loading;
            DrawHireMessage("Наемники вашего альянса","Загрузка…",null,null);
            try
            {
                var me=await core.CampaignArena.OnlineClient.Me();
                if(!HireRequestCurrent(read)) return;
                hireGuestId=me.id;
                if(string.IsNullOrEmpty(me.guildId)) { AskToJoinForHire(); return; }
                var camp=await core.CampaignArena.OnlineClient.CampaignMercenariesPart.CampaignMercenaryOffers(me.guildId,core.progress.Profile.teamLevel);
                if(!HireRequestCurrent(read)) return;
                availableAllies=(camp.offers ?? Array.Empty<CampaignMercenaryOffer>())
                    .Where(post=>post?.hero!=null && post.ownerId!=me.id)
                    .OrderByDescending(post=>post.available).ThenByDescending(post=>post.hero.level)
                    .ThenBy(post=>post.hero.unitId).ThenBy(post=>post.postingId).ToArray();
                DrawHireRoster();
            }
            catch(Exception ex) when(ex is HttpRequestException || ex is TaskCanceledException || ex is GuildServiceFailure ||
                ex is System.IO.InvalidDataException)
            {
                if(!HireRequestCurrent(read)) return;
                hirePage=HirePage.Unavailable;
                DrawHireMessage("Наемники вашего альянса",ex is GuildServiceFailure ? ex.Message :
                    "Не удалось загрузить наемников альянса.","Повторить",()=>OpenCampaignHire().Forget());
            }
        }

        internal bool HireRequestCurrent(int read) => core && hireRead==read && core.current==CampaignScreen.Squad && core.CampaignFirstEpisode.episodeTeamVisible;

        internal void AskToJoinForHire()
        {
            hirePage=HirePage.Join;
            DrawHireMessage("Наемники альянса","Для использования наемников вы должны состоять в альянсе.","Вступить",()=>
            {
                hirePage=HirePage.Closed;
                int mission=core.stage.Id;
                core.view.CampaignHireView.CloseCampaignHireLayers();
                core.CampaignGuildHydra.ShowGuilds();
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.Guilds,()=>
                {
                    core.guilds?.Close();
                    core.CampaignFlow.ShowCampaign();
                    core.SquadScreen.ShowSquad(mission);
                    core.CampaignFirstEpisode.episodeTeamVisible=true;
                    core.CampaignFirstEpisode.DrawEpisodeSquad();
                });
            });
        }

        internal void DrawHireMessage(string title,string body,string button,Action action) =>
            core.view.CampaignHireView.ShowHireMessage(title,body,button,action,ReturnFromCampaignHire);

        internal void DrawHireRoster()
        {
            hirePage=HirePage.Roster;
            var entries=availableAllies.Where(post=>hireTag=="" ||
                core.fighters.TryGetFighter(post.hero.unitId,out var def) && def.HasTag(hireTag)).ToArray();
            if(candidateAlly==null || !entries.Contains(candidateAlly)) candidateAlly=entries.FirstOrDefault();
            core.view.CampaignHireView.ShowCampaignHireRoster(entries,candidateAlly,hireTag,hireMessage,core.CampaignFirstEpisode.EpisodeUnit,core.CampaignHiredParty.CampaignHireReason,
                tag=>{hireTag=tag; DrawHireRoster();},post=>{candidateAlly=post; hireMessage=""; DrawHireRoster();},
                ()=>{if(candidateAlly!=null) DrawHireConfirmation();},ReturnFromCampaignHire);
        }

        internal void DrawHireConfirmation()
        {
            hirePage=HirePage.Confirmation;
            var post=candidateAlly;
            string reason=core.CampaignHiredParty.CampaignHireReason(post);
            core.view.CampaignHireView.ShowCampaignHireConfirmation(post,core.CampaignFirstEpisode.EpisodeUnit(post.hero.unitId,post.hero.level,post.hero.stars),
                core.progress.Profile.coins,core.CampaignHiredParty.CampaignHireQuote(post),reason,hireMessage,waitingForHire,()=>
                {
                    if(waitingForHire || hirePage!=HirePage.Confirmation) return;
                    string why=core.CampaignHiredParty.CampaignHireReason(post);
                    if(why!=null) { hireMessage=why; DrawHireConfirmation(); return; }
                    waitingForHire=true;
                    hireMessage="Подтверждаем наём…";
                    DrawHireConfirmation();
                    core.CampaignHiredParty.ConfirmCampaignHire(post);
                },()=>{if(!waitingForHire) {hireMessage=""; DrawHireRoster();}});
        }

        internal void CampaignHireFailure(string message)
        {
            waitingForHire=false;
            if(hirePage==HirePage.Confirmation) { hireMessage=message; DrawHireConfirmation(); }
            else if(core.current==CampaignScreen.Squad && core.CampaignFirstEpisode.episodeTeamVisible)
            {
                hirePage=HirePage.Unavailable;
                DrawHireMessage("Наемники вашего альянса",message,null,null);
            }
        }

        internal void ReturnFromCampaignHire()
        {
            hireRead++;
            hirePage=HirePage.Closed;
            candidateAlly=null;
            waitingForHire=false;
            if(core.current==CampaignScreen.Squad && core.CampaignFirstEpisode.episodeTeamVisible)
            {
                core.view.CampaignHireView.CloseCampaignHireLayers();
                core.CampaignFirstEpisode.DrawEpisodeSquad();
            }
        }

        internal bool ReturnFromHireChild()
        {
            if(core.current!=CampaignScreen.Squad || hirePage==HirePage.Closed) return false;
            if(!waitingForHire)
            {
                if(hirePage==HirePage.Confirmation) { hireMessage=""; DrawHireRoster(); }
                else ReturnFromCampaignHire();
            }
            return true;
        }
    }

    internal enum HirePage { Closed, Loading, Join, Roster, Confirmation, Unavailable }
}
