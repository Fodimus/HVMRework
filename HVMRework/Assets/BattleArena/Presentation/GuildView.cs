using System;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class GuildView
    {

        readonly CampaignCanvas core;
        internal GuildView(CampaignCanvas core) => this.core = core;
        public  Action GuildsRequested, GuildRefresh, GuildLeave;
        public  Action<string> GuestRequested, GuildSearchRequested, GuildJoinRequested;
        public  Action<string,string,int,int,string,int,int> GuildCreateRequested;
        public  Action<string,string> GuildSendRequested;
        public event Action GuildChatRequested;

        public void ShowGuildGate(int level)
        {
            void Close()=>core.BackRequested?.Invoke();
            var p=core.GameWindowsPart.OpenGameWindow("GuildGate","GuildGate",360,282,Close);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Альянс",18,1,324,27,15);
            core.FirstEpisodePart.EpisodeModalText(p,"RequiredGuildLevel",$"Доступно на {level} уровне.",12,32,336,15,12,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(p,"GateHeader","Участвуйте в событиях альянса и получайте награды.",12,50,336,15,11);
            core.GameWindowsPart.WindowArt(p,"GuildGateBanner",12,68,336,146);
            core.FirstEpisodePart.EpisodeModalText(p,"GateHint","Проходите Кампанию и выполняйте Ежедневные задания, чтобы повысить уровень команды.",
                26,214,307,27,10);
            core.GameWindowsPart.WindowButton(p,"GuildGateOK","ОК","Green",135,248,89,28,Close);
        }

        internal InputField TextInput(RectTransform parent, string name, float x, float y, float w, string hint)
        {
            var rect=UiWidgets.Box(parent,name,x,y,w,51,CampaignCanvas.PanelLight);
            rect.raycastTarget=true;
            var field=rect.gameObject.AddComponent<InputField>();
            field.textComponent=core.UiWidgets.Label(rect.rectTransform,"Value","",12,0,w-24,51,22,CampaignCanvas.Paper);
            field.placeholder=core.UiWidgets.Label(rect.rectTransform,"Placeholder",hint,12,0,w-24,51,20,CampaignCanvas.Muted);
            field.characterLimit=50;
            field.targetGraphic=rect;
            return field;
        }
        internal GuildTab guildTab=GuildTab.Join;
        internal string selectedGuild,guestName="",guildQuery="",guildNameDraft="",guildDescription="",chatDraft="",chatRequest;
        internal int guildBackground=17,guildEmblem=1;
        internal int previewBackground,previewEmblem;
        internal Action guildChildBack;
        internal ScrollRect guildChatList;
        internal Text guildChatStatus;
        public bool IsGuildChatOpen => core.screenType=="Guilds" && guildTab==GuildTab.Chat;
        public void ClearGuildChatDraft(string sentId)
        {
            if(sentId==chatRequest) {chatDraft="";chatRequest=null;core.GuildChatView.composingGuildChat=false;}
        }
        public bool BackFromGuildChild()
        {
            if((core.screenType!="Guilds" && core.screenType!="GuildLeavePrompt" && core.screenType!="GuildMemberDetails" && core.screenType!="GuildCampSendPrompt" && core.screenType!="GuildExpeditionShop" && core.screenType!="GuildExpeditionPurchase") || guildChildBack==null) return false;
            guildChildBack();
            return true;
        }

        internal InputField GuildInput(RectTransform p,string id,float x,float y,float w,string value,string hint,int limit,Action<string> edit,float height=27)
        {
            var strip=core.GameWindowsPart.WindowArt(p,"GuildEntryLine",x,y,w,height);
            strip.raycastTarget=true;
            var field=strip.gameObject.AddComponent<InputField>();
            field.textComponent=core.FirstEpisodePart.EpisodeModalText(strip.rectTransform,"Value","",5,1,w-10,height-2,12,height>32?TextAnchor.UpperLeft:TextAnchor.MiddleLeft);
            field.textComponent.supportRichText=false;
            field.placeholder=core.FirstEpisodePart.EpisodeModalText(strip.rectTransform,"Placeholder",hint,5,1,w-10,25,11,TextAnchor.MiddleLeft,
                new Color(.68f,.82f,.89f));
            strip.name=id;
            field.targetGraphic=strip;
            field.characterLimit=limit;
            field.SetTextWithoutNotify(value);
            field.onValueChanged.AddListener(s=>edit(s));
            return field;
        }

        internal void GuildBadge(RectTransform p,int bg,int fg,float x,float y,float w)
        {
            core.GuildEntryView.DrawGuildBadgeLayers(p,bg,fg,x,y,w);
        }

        public void ShowGuilds(GuestIdentity player,GuildInfo guild,GuildInfo[] results,GuildChatEntry[] chat,
            GuildRecruitmentFeed feed,float feedReadAt,long gems,string message,bool busy)
        {
            if (guild?.id!=selectedGuild)
            {
                selectedGuild=guild?.id;
                guildTab=guild!=null ? GuildTab.Members : GuildTab.Join;
                chatDraft=""; chatRequest=null; core.GuildEntryView.ResetGuildEntry();
                core.GuildMemberView.guildLeavePrompt=core.GuildMemberView.guildActivity=core.GuildChatView.composingGuildChat=core.GuildChatView.guildRequestsOnly=false;
                core.GuildMemberView.inspectedGuildMember=null;
                core.GuildRecruitmentView.FinishGuildRecruitment();
                core.GuildRecruitmentView.advertisementDetails=null;
                core.GuildMercenaryView.ResetGuildCamp();
                core.GuildExpeditionShopView.ResetGuildShop();
            }
            void Redraw() => ShowGuilds(player,guild,results,chat,feed,feedReadAt,gems,message,busy);
            void Back()
            {
                if(core.GuildExpeditionShopView.BackGuildShop()){Redraw();}
                else if(core.GuildMemberView.guildLeavePrompt){core.GuildMemberView.guildLeavePrompt=false; Redraw();}
                else if(core.GuildMemberView.inspectedGuildMember!=null){core.GuildMemberView.inspectedGuildMember=null; Redraw();}
                else if(core.GuildMercenaryView.BackCampChild()){Redraw();}
                else if((guild==null || core.GuildEntryView.editingGuildSettings) && core.GuildEntryView.BackGuildEntry()){Redraw();}
                else if(core.GuildEntryView.editingGuildSettings){core.GuildEntryView.EndGuildEditor();Redraw();}
                else if(core.GuildRecruitmentView.editAdvertisement){core.GuildRecruitmentView.FinishGuildRecruitment(); Redraw();}
                else if(core.GuildRecruitmentView.advertisementDetails!=null){core.GuildRecruitmentView.advertisementDetails=null; Redraw();}
                else if(guildTab==GuildTab.Recruitment && guild!=null){guildTab=GuildTab.Events; Redraw();}
                else core.BackRequested?.Invoke();
            }
            bool child=core.GuildExpeditionShopView.guildShopOpen || core.GuildExpeditionShopView.guildShopHint || core.GuildMemberView.guildLeavePrompt || core.GuildMemberView.inspectedGuildMember!=null || core.GuildMercenaryView.CampHasChild || core.GuildRecruitmentView.editAdvertisement || core.GuildRecruitmentView.advertisementDetails!=null || (guildTab==GuildTab.Recruitment && guild!=null);
            guildChildBack=child ? Back : null;
            if(core.GuildExpeditionShopView.guildShopOpen && guild!=null) { core.GuildExpeditionShopView.DrawGuildShop(Back,Redraw); return; }
            if(core.GuildMemberView.guildLeavePrompt && guild!=null){core.GuildMemberView.DrawGuildLeavePrompt(Back); return;}
            if(core.GuildMemberView.inspectedGuildMember!=null && guild!=null){core.GuildMemberView.DrawGuildMemberDetails(core.GuildMemberView.inspectedGuildMember,Back); return;}
            if(core.GuildMercenaryView.CampHasChild && guild!=null)
            {
                core.GuildMercenaryView.DrawCampChild(player.id,message,busy,Back,Redraw);
                return;
            }
            if(core.GuildRecruitmentView.editAdvertisement && guild!=null && guild.leaderId==player?.id)
            {
                core.GuildRecruitmentView.DrawRecruitmentEditor(guild,feed,feedReadAt,gems,message,busy,Back,Redraw);
                return;
            }
            if(core.GuildRecruitmentView.advertisementDetails!=null)
            {
                core.GuildRecruitmentView.DrawAdvertisementDetails(core.GuildRecruitmentView.advertisementDetails,guild==null,message,busy,Back);
                return;
            }
            if(player!=null && (guild==null || (core.GuildEntryView.editingGuildSettings && guild.leaderId==player.id)))
            {
                guildChildBack=!core.GuildEntryView.editingGuildSettings && core.GuildEntryView.entryPage==GuildEntryPage.Main ? null : Back;
                core.GuildEntryView.DrawGuildEntry(player,results,feed,message,busy,Back,Redraw);
                return;
            }
            string frame=guild==null?"GuildWindow":guildTab switch { GuildTab.Members=>"GuildMemberWindow", GuildTab.Chat or GuildTab.Events=>"GuildChatWindow", _=>"GuildWindow" };
            var p=core.GameWindowsPart.OpenGameWindow("Guilds",frame,480,320,Back);
            void Tab(string id,string label,GuildTab tab,float x,float w)
            {
                core.GameWindowsPart.WindowButton(p,id,label,guildTab==tab?"TabActive":"Tab",x,5,w,27,()=>
                {
                    guildTab=tab;
                    core.GuildExpeditionShopView.guildShopHint=false;
                    Redraw();
                    if(tab==GuildTab.Chat) GuildChatRequested?.Invoke();
                    else if(tab==GuildTab.Join) GuildSearchRequested?.Invoke("");
                    else if(tab==GuildTab.Recruitment) core.GuildRecruitmentView.GuildRecruitmentRequested?.Invoke();
                    else if(tab==GuildTab.Camp) core.GuildMercenaryView.GuildCampRequested?.Invoke();
                },!busy);
            }
            if(player==null)
            {
                core.FirstEpisodePart.EpisodeModalText(p,"Heading","Альянс",36,2,408,27,15);
                var name=GuildInput(p,"GuestName",91,128,292,guestName,"Имя игрока",32,v=>guestName=v);
                core.GameWindowsPart.WindowButton(p,"GuestLogin","Войти","Green",166,169,148,28,()=>GuestRequested?.Invoke(name.text),!busy);
            }
            else if(guildTab==GuildTab.Recruitment)
            {
                core.FirstEpisodePart.EpisodeModalText(p,"Heading","Вербовка",36,2,408,27,15);
                if(!busy) core.GuildRecruitmentView.DrawRecruitmentBoard(p,feed,guild.leaderId==player.id,Redraw);
            }
            else
            {
                Tab("GuildChatTab","Чат",GuildTab.Chat,13,90);
                Tab("GuildMemberTab","Альянс",GuildTab.Members,103,90);
                Tab("GuildCampTab","Наемники",GuildTab.Camp,193,90);
                Tab("GuildEventsTab","События",GuildTab.Events,283,90);
                if(!busy && guildTab==GuildTab.Members)
                {
                    core.GuildMemberView.DrawGuildMembers(p,guild,player.id,Redraw);
                    if(guild.leaderId==player.id)
                        core.GameWindowsPart.WindowButton(p,"GuildEdit","Изменить","Green",254,76,75,26,()=>core.GuildEntryView.BeginGuildEditor(guild,Redraw));
                    if(core.GuildExpeditionShopView.guildShopHint) core.GuildExpeditionShopView.DrawGuildShopHint(p,Redraw);
                }
                if(!busy && guildTab==GuildTab.Events)
                    core.GuildEventsView.DrawGuildEvents(p,guild.id,()=>{guildTab=GuildTab.Recruitment; core.GuildRecruitmentView.GuildRecruitmentRequested?.Invoke();});
                if(!busy && guildTab==GuildTab.Chat) core.GuildChatView.DrawGuildChat(p,chat,guild,player.id);
                if(!busy && guildTab==GuildTab.Camp) core.GuildMercenaryView.DrawGuildCamp(p,player.id,Redraw);
            }
            if(!string.IsNullOrEmpty(message))
            {
                var info=core.GameWindowsPart.WindowArt(p,"Price",14,248,452,25);
                core.FirstEpisodePart.EpisodeModalText(info.rectTransform,"Status",message,5,0,442,25,10);
            }
            if(!busy && (player==null || !string.IsNullOrEmpty(message)))
                core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",14,279,85,28,()=>GuildRefresh?.Invoke());
        }
    }

    internal enum GuildTab { Join, Create, Search, Recruitment, Members, Chat, Camp, Events }
}
