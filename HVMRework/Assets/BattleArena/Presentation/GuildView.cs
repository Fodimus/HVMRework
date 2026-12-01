using System;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action GuildsRequested, GuildRefresh, GuildLeave;
        public event Action<string> GuestRequested, GuildSearchRequested, GuildJoinRequested;
        public event Action<string,string,int,int,string,int,int> GuildCreateRequested;
        public event Action<string,string> GuildSendRequested;
        public event Action GuildChatRequested;

        public void ShowGuildGate(int level)
        {
            void Close()=>BackRequested?.Invoke();
            var p=OpenGameWindow("GuildGate","GuildGate",360,282,Close);
            EpisodeModalText(p,"Heading","Альянс",18,1,324,27,15);
            EpisodeModalText(p,"RequiredGuildLevel",$"Доступно на {level} уровне.",12,32,336,15,12,TextAnchor.MiddleCenter,EpisodeIce);
            EpisodeModalText(p,"GateHeader","Участвуйте в событиях альянса и получайте награды.",12,50,336,15,11);
            WindowArt(p,"GuildGateBanner",12,68,336,146);
            EpisodeModalText(p,"GateHint","Проходите Кампанию и выполняйте Ежедневные задания, чтобы повысить уровень команды.",
                26,214,307,27,10);
            WindowButton(p,"GuildGateOK","ОК","Green",135,248,89,28,Close);
        }

        InputField TextInput(RectTransform parent, string name, float x, float y, float w, string hint)
        {
            var rect=Box(parent,name,x,y,w,51,PanelLight);
            rect.raycastTarget=true;
            var field=rect.gameObject.AddComponent<InputField>();
            field.textComponent=Label(rect.rectTransform,"Value","",12,0,w-24,51,22,Paper);
            field.placeholder=Label(rect.rectTransform,"Placeholder",hint,12,0,w-24,51,20,Muted);
            field.characterLimit=50;
            field.targetGraphic=rect;
            return field;
        }

        enum GuildTab { Join, Create, Search, Recruitment, Members, Chat, Camp, Events }
        GuildTab guildTab=GuildTab.Join;
        string selectedGuild,guestName="",guildQuery="",guildNameDraft="",guildDescription="",chatDraft="",chatRequest;
        int guildBackground=17,guildEmblem=1;
        int previewBackground,previewEmblem;
        Action guildChildBack;
        ScrollRect guildChatList;
        Text guildChatStatus;
        public bool IsGuildChatOpen => screenType=="Guilds" && guildTab==GuildTab.Chat;
        public void ClearGuildChatDraft(string sentId)
        {
            if(sentId==chatRequest) {chatDraft="";chatRequest=null;composingGuildChat=false;}
        }
        public bool BackFromGuildChild()
        {
            if((screenType!="Guilds" && screenType!="GuildLeavePrompt" && screenType!="GuildMemberDetails" && screenType!="GuildCampSendPrompt" && screenType!="GuildExpeditionShop" && screenType!="GuildExpeditionPurchase") || guildChildBack==null) return false;
            guildChildBack();
            return true;
        }

        InputField GuildInput(RectTransform p,string id,float x,float y,float w,string value,string hint,int limit,Action<string> edit,float height=27)
        {
            var strip=WindowArt(p,"GuildEntryLine",x,y,w,height);
            strip.raycastTarget=true;
            var field=strip.gameObject.AddComponent<InputField>();
            field.textComponent=EpisodeModalText(strip.rectTransform,"Value","",5,1,w-10,height-2,12,height>32?TextAnchor.UpperLeft:TextAnchor.MiddleLeft);
            field.textComponent.supportRichText=false;
            field.placeholder=EpisodeModalText(strip.rectTransform,"Placeholder",hint,5,1,w-10,25,11,TextAnchor.MiddleLeft,
                new Color(.68f,.82f,.89f));
            strip.name=id;
            field.targetGraphic=strip;
            field.characterLimit=limit;
            field.SetTextWithoutNotify(value);
            field.onValueChanged.AddListener(s=>edit(s));
            return field;
        }

        void GuildBadge(RectTransform p,int bg,int fg,float x,float y,float w)
        {
            DrawGuildBadgeLayers(p,bg,fg,x,y,w);
        }

        public void ShowGuilds(GuestIdentity player,GuildInfo guild,GuildInfo[] results,GuildChatEntry[] chat,
            GuildRecruitmentFeed feed,float feedReadAt,long gems,string message,bool busy)
        {
            if (guild?.id!=selectedGuild)
            {
                selectedGuild=guild?.id;
                guildTab=guild!=null ? GuildTab.Members : GuildTab.Join;
                chatDraft=""; chatRequest=null; ResetGuildEntry();
                guildLeavePrompt=guildActivity=composingGuildChat=guildRequestsOnly=false;
                inspectedGuildMember=null;
                FinishGuildRecruitment();
                advertisementDetails=null;
                ResetGuildCamp();
                ResetGuildShop();
            }
            void Redraw() => ShowGuilds(player,guild,results,chat,feed,feedReadAt,gems,message,busy);
            void Back()
            {
                if(BackGuildShop()){Redraw();}
                else if(guildLeavePrompt){guildLeavePrompt=false; Redraw();}
                else if(inspectedGuildMember!=null){inspectedGuildMember=null; Redraw();}
                else if(BackCampChild()){Redraw();}
                else if((guild==null || editingGuildSettings) && BackGuildEntry()){Redraw();}
                else if(editingGuildSettings){EndGuildEditor();Redraw();}
                else if(editAdvertisement){FinishGuildRecruitment(); Redraw();}
                else if(advertisementDetails!=null){advertisementDetails=null; Redraw();}
                else if(guildTab==GuildTab.Recruitment && guild!=null){guildTab=GuildTab.Events; Redraw();}
                else BackRequested?.Invoke();
            }
            bool child=guildShopOpen || guildShopHint || guildLeavePrompt || inspectedGuildMember!=null || CampHasChild || editAdvertisement || advertisementDetails!=null || (guildTab==GuildTab.Recruitment && guild!=null);
            guildChildBack=child ? Back : null;
            if(guildShopOpen && guild!=null) { DrawGuildShop(Back,Redraw); return; }
            if(guildLeavePrompt && guild!=null){DrawGuildLeavePrompt(Back); return;}
            if(inspectedGuildMember!=null && guild!=null){DrawGuildMemberDetails(inspectedGuildMember,Back); return;}
            if(CampHasChild && guild!=null)
            {
                DrawCampChild(player.id,message,busy,Back,Redraw);
                return;
            }
            if(editAdvertisement && guild!=null && guild.leaderId==player?.id)
            {
                DrawRecruitmentEditor(guild,feed,feedReadAt,gems,message,busy,Back,Redraw);
                return;
            }
            if(advertisementDetails!=null)
            {
                DrawAdvertisementDetails(advertisementDetails,guild==null,message,busy,Back);
                return;
            }
            if(player!=null && (guild==null || (editingGuildSettings && guild.leaderId==player.id)))
            {
                guildChildBack=!editingGuildSettings && entryPage==GuildEntryPage.Main ? null : Back;
                DrawGuildEntry(player,results,feed,message,busy,Back,Redraw);
                return;
            }
            string frame=guild==null?"GuildWindow":guildTab switch { GuildTab.Members=>"GuildMemberWindow", GuildTab.Chat or GuildTab.Events=>"GuildChatWindow", _=>"GuildWindow" };
            var p=OpenGameWindow("Guilds",frame,480,320,Back);
            void Tab(string id,string label,GuildTab tab,float x,float w)
            {
                WindowButton(p,id,label,guildTab==tab?"TabActive":"Tab",x,5,w,27,()=>
                {
                    guildTab=tab;
                    guildShopHint=false;
                    Redraw();
                    if(tab==GuildTab.Chat) GuildChatRequested?.Invoke();
                    else if(tab==GuildTab.Join) GuildSearchRequested?.Invoke("");
                    else if(tab==GuildTab.Recruitment) GuildRecruitmentRequested?.Invoke();
                    else if(tab==GuildTab.Camp) GuildCampRequested?.Invoke();
                },!busy);
            }
            if(player==null)
            {
                EpisodeModalText(p,"Heading","Альянс",36,2,408,27,15);
                var name=GuildInput(p,"GuestName",91,128,292,guestName,"Имя игрока",32,v=>guestName=v);
                WindowButton(p,"GuestLogin","Войти","Green",166,169,148,28,()=>GuestRequested?.Invoke(name.text),!busy);
            }
            else if(guildTab==GuildTab.Recruitment)
            {
                EpisodeModalText(p,"Heading","Вербовка",36,2,408,27,15);
                if(!busy) DrawRecruitmentBoard(p,feed,guild.leaderId==player.id,Redraw);
            }
            else
            {
                Tab("GuildChatTab","Чат",GuildTab.Chat,13,90);
                Tab("GuildMemberTab","Альянс",GuildTab.Members,103,90);
                Tab("GuildCampTab","Наемники",GuildTab.Camp,193,90);
                Tab("GuildEventsTab","События",GuildTab.Events,283,90);
                if(!busy && guildTab==GuildTab.Members)
                {
                    DrawGuildMembers(p,guild,player.id,Redraw);
                    if(guild.leaderId==player.id)
                        WindowButton(p,"GuildEdit","Изменить","Green",254,76,75,26,()=>BeginGuildEditor(guild,Redraw));
                    if(guildShopHint) DrawGuildShopHint(p,Redraw);
                }
                if(!busy && guildTab==GuildTab.Events)
                    DrawGuildEvents(p,guild.id,()=>{guildTab=GuildTab.Recruitment; GuildRecruitmentRequested?.Invoke();});
                if(!busy && guildTab==GuildTab.Chat) DrawGuildChat(p,chat,guild,player.id);
                if(!busy && guildTab==GuildTab.Camp) DrawGuildCamp(p,player.id,Redraw);
            }
            if(!string.IsNullOrEmpty(message))
            {
                var info=WindowArt(p,"Price",14,248,452,25);
                EpisodeModalText(info.rectTransform,"Status",message,5,0,442,25,10);
            }
            if(!busy && (player==null || !string.IsNullOrEmpty(message)))
                WindowButton(p,"Refresh","Обновить","Blue",14,279,85,28,()=>GuildRefresh?.Invoke());
        }
    }
}
