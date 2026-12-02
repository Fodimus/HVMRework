using System;
using System.Linq;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        enum HirePage { Closed, Loading, Join, Roster, Confirmation, Unavailable }
        HirePage hirePage;
        int hireRead;
        CampaignMercenaryOffer[] availableAllies = Array.Empty<CampaignMercenaryOffer>();
        CampaignMercenaryOffer candidateAlly;
        string hireTag="", hireMessage="";
        string hireGuestId;
        bool waitingForHire;

        async void OpenCampaignHire()
        {
            if(current!=Screen.Squad || !episodeTeamVisible || episodeTutorial || progress.Profile.teamLevel<GuildTeamLevel ||
                progress.Profile.ActiveCampaignHire!=null || progress.Profile.PendingCampaignHire!=null) return;
            int read=++hireRead;
            hireTag=hireMessage="";
            candidateAlly=null;
            if(!OnlineClient.HasIdentity) { AskToJoinForHire(); return; }
            hirePage=HirePage.Loading;
            DrawHireMessage("Наемники вашего альянса","Загрузка…",null,null);
            try
            {
                var me=await OnlineClient.Me();
                if(!HireRequestCurrent(read)) return;
                hireGuestId=me.id;
                if(string.IsNullOrEmpty(me.guildId)) { AskToJoinForHire(); return; }
                var camp=await OnlineClient.CampaignMercenaryOffers(me.guildId,progress.Profile.teamLevel);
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
                    "Не удалось загрузить наемников альянса.","Повторить",OpenCampaignHire);
            }
        }

        bool HireRequestCurrent(int read) => this && hireRead==read && current==Screen.Squad && episodeTeamVisible;

        void AskToJoinForHire()
        {
            hirePage=HirePage.Join;
            DrawHireMessage("Наемники альянса","Для использования наемников вы должны состоять в альянсе.","Вступить",()=>
            {
                hirePage=HirePage.Closed;
                int mission=stage.Id;
                view.CampaignHireView.CloseCampaignHireLayers();
                ShowGuilds();
                RememberWindowOrigin(Screen.Guilds,()=>
                {
                    guilds?.Close();
                    ShowCampaign();
                    ShowSquad(mission);
                    episodeTeamVisible=true;
                    DrawEpisodeSquad();
                });
            });
        }

        void DrawHireMessage(string title,string body,string button,Action action) =>
            view.CampaignHireView.ShowHireMessage(title,body,button,action,ReturnFromCampaignHire);

        void DrawHireRoster()
        {
            hirePage=HirePage.Roster;
            var entries=availableAllies.Where(post=>hireTag=="" ||
                fighters.TryGetFighter(post.hero.unitId,out var def) && def.HasTag(hireTag)).ToArray();
            if(candidateAlly==null || !entries.Contains(candidateAlly)) candidateAlly=entries.FirstOrDefault();
            view.CampaignHireView.ShowCampaignHireRoster(entries,candidateAlly,hireTag,hireMessage,EpisodeUnit,CampaignHireReason,
                tag=>{hireTag=tag; DrawHireRoster();},post=>{candidateAlly=post; hireMessage=""; DrawHireRoster();},
                ()=>{if(candidateAlly!=null) DrawHireConfirmation();},ReturnFromCampaignHire);
        }

        void DrawHireConfirmation()
        {
            hirePage=HirePage.Confirmation;
            var post=candidateAlly;
            string reason=CampaignHireReason(post);
            view.CampaignHireView.ShowCampaignHireConfirmation(post,EpisodeUnit(post.hero.unitId,post.hero.level,post.hero.stars),
                progress.Profile.coins,CampaignHireQuote(post),reason,hireMessage,waitingForHire,()=>
                {
                    if(waitingForHire || hirePage!=HirePage.Confirmation) return;
                    string why=CampaignHireReason(post);
                    if(why!=null) { hireMessage=why; DrawHireConfirmation(); return; }
                    waitingForHire=true;
                    hireMessage="Подтверждаем наём…";
                    DrawHireConfirmation();
                    ConfirmCampaignHire(post);
                },()=>{if(!waitingForHire) {hireMessage=""; DrawHireRoster();}});
        }

        void CampaignHireFailure(string message)
        {
            waitingForHire=false;
            if(hirePage==HirePage.Confirmation) { hireMessage=message; DrawHireConfirmation(); }
            else if(current==Screen.Squad && episodeTeamVisible)
            {
                hirePage=HirePage.Unavailable;
                DrawHireMessage("Наемники вашего альянса",message,null,null);
            }
        }

        void ReturnFromCampaignHire()
        {
            hireRead++;
            hirePage=HirePage.Closed;
            candidateAlly=null;
            waitingForHire=false;
            if(current==Screen.Squad && episodeTeamVisible)
            {
                view.CampaignHireView.CloseCampaignHireLayers();
                DrawEpisodeSquad();
            }
        }

        bool ReturnFromHireChild()
        {
            if(current!=Screen.Squad || hirePage==HirePage.Closed) return false;
            if(!waitingForHire)
            {
                if(hirePage==HirePage.Confirmation) { hireMessage=""; DrawHireRoster(); }
                else ReturnFromCampaignHire();
            }
            return true;
        }
    }
}
