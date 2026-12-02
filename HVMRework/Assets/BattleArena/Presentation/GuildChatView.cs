using System;
using System.Collections;
using System.Collections.Generic;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class GuildChatView
    {

        readonly CampaignCanvas core;
        internal GuildChatView(CampaignCanvas core) => this.core = core;
        internal bool composingGuildChat, guildRequestsOnly;
        internal GuildInfo chatGuild;
        internal string guildChatReader;
        internal GuildChatEntry[] guildHistory=Array.Empty<GuildChatEntry>();
        internal         readonly List<(Text label,long sent)> chatTimes=new();

        internal void DrawGuildChat(RectTransform p, GuildChatEntry[] history, GuildInfo guild, string reader)
        {
            chatGuild=guild;
            guildChatReader=reader;
            core.GuildView.guildChatList=core.UiWidgets.Scroll(p, "Messages", 13, 36, 455, 240, 240);
            core.GuildView.guildChatStatus=core.FirstEpisodePart.EpisodeModalText(p, "ChatStatus", "", 13, 250, 452, 23, 10);
            UpdateGuildChat(history);
            UpdateChatTimes(core.GuildView.guildChatList, cancel: core.destroyCancellationToken).Forget();
            var footer=UiWidgets.Area(p,"ChatActions",13,279,454,28);
            void Footer()
            {
                foreach(RectTransform child in footer) CampaignBattleView.Drop(child);
                if (!composingGuildChat)
                {
                    core.GameWindowsPart.WindowArt(footer,"GuildFilterBox",134,4,17,17);
                    if(guildRequestsOnly) core.GameWindowsPart.WindowArt(footer,"GuildFilterTick",134,4,21,17);
                    core.FirstEpisodePart.EpisodeModalText(footer,"FilterCaption","Только запросы",155,1,120,24,11,TextAnchor.MiddleLeft);
                    core.FirstEpisodePart.EpisodeClick(footer,"GuildChatFilter",134,0,142,28,() => {
                        guildRequestsOnly=!guildRequestsOnly;
                        UpdateGuildChat(guildHistory);
                        core.GuildView.guildChatList.verticalNormalizedPosition=0;
                        Footer();
                    });
                    core.GameWindowsPart.WindowButton(footer,"GuildChatPost","Написать","GuildPostFace",292,0,80,28,()=> {composingGuildChat=true; Footer();});
                    return;
                }
                void Send()
                {
                    if(!string.IsNullOrWhiteSpace(core.GuildView.chatDraft))
                        core.GuildView.GuildSendRequested?.Invoke(core.GuildView.chatRequest??=Guid.NewGuid().ToString("N"),core.GuildView.chatDraft);
                }
                var field=core.GuildView.GuildInput(footer,"GuildChatInput",0,0,288,core.GuildView.chatDraft,"Сообщение",240,s=>{core.GuildView.chatDraft=s;core.GuildView.chatRequest=null;});
                field.onSubmit.AddListener(_=>Send());
                core.GameWindowsPart.WindowButton(footer,"GuildSend","Отправить","GuildPostFace",292,0,80,28,Send);
                core.GameWindowsPart.WindowButton(footer,"CloseComposer","Закрыть","Blue",373,0,80,28,()=>{composingGuildChat=false; Footer();});
                field.ActivateInputField();
            }
            Footer();
        }

        internal async UniTask UpdateChatTimes(ScrollRect owner, CancellationToken cancel)
        {
            while(owner && owner==core.GuildView.guildChatList && owner.isActiveAndEnabled && core.GuildView.IsGuildChatOpen)
            {
                long now=core.clock.UnixSeconds();
                foreach(var time in chatTimes)
                    if(time.label) time.label.text=ChatAge(now-time.sent);
                await Frames.Realtime(5, cancel);
            }
        }

        internal 
        static string ChatAge(long seconds)
        {
            if(seconds<60) return "";
            if(seconds<3600) return seconds/60+" мин. назад";
            if(seconds<86400) return seconds/3600+" ч. назад";
            return seconds/86400+" дн. назад";
        }

        public void GuildChatStatus(string value)
        {
            if(core.GuildView.IsGuildChatOpen && core.GuildView.guildChatStatus) core.GuildView.guildChatStatus.text=value;
        }

        public void UpdateGuildChat(GuildChatEntry[] history)
        {
            if(!core.GuildView.IsGuildChatOpen || !core.GuildView.guildChatList || !core.GuildView.guildChatList.isActiveAndEnabled) return;
            guildHistory=history??Array.Empty<GuildChatEntry>();
            var list=core.GuildView.guildChatList;
            bool atEnd=list.content.childCount==0 || list.verticalNormalizedPosition<=.015f;
            float offset=list.content.anchoredPosition.y;
            foreach(RectTransform old in list.content) CampaignBattleView.Drop(old);
            chatTimes.Clear();
            float y=0;
            long now=core.clock.UnixSeconds();
            for(int i=0;i<guildHistory.Length;i++)
            {
                var entry=guildHistory[i];
                if(!string.IsNullOrEmpty(entry.applicantId))
                {
                    core.GuildEntryView.DrawGuildAdmissionMessage(list.content,entry,y,chatGuild.leaderId==guildChatReader);
                    y+=44;
                    continue;
                }
                if(guildRequestsOnly) continue;
                bool own=entry.senderId==guildChatReader;
                float width=own?442:435;
                var member=Array.Find(chatGuild.members??Array.Empty<GuildMember>(), m=>m.id==entry.senderId);
                var row=UiWidgets.Area(list.content,"ChatRow"+i,own?13:0,y,width,44);
                var bg=core.GameWindowsPart.WindowArt(row,"GuildChatRow",0,1,width,42);
                bg.color=own ? new Color32(0x46,0x7c,0x97,255) : new Color32(0x14,0x3d,0x5d,255);
                core.GuildMemberView.GuildPublicAvatar(row,4,5,member?.teamLevel??0);
                var name=core.FirstEpisodePart.EpisodeModalText(row,"Sender"+i,own?"Вы":entry.displayName,45,4,176,13,9,TextAnchor.MiddleLeft);
                name.supportRichText=false;
                float nameWidth=Mathf.Min(176,name.preferredWidth*name.rectTransform.localScale.x);
                if(member!=null)
                    core.FirstEpisodePart.EpisodeModalText(row,"ChatRole",member.isLeader?"Глава альянса":"Участник",47+nameWidth,5,122,12,8,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                var body=core.FirstEpisodePart.EpisodeModalText(row,"Message"+i,entry.text,45,17,width-70,15,10,TextAnchor.UpperLeft);
                body.supportRichText=false;
                body.resizeTextForBestFit=false;
                body.horizontalOverflow=HorizontalWrapMode.Wrap;
                float height=Mathf.Max(12,Mathf.Ceil(body.preferredHeight*body.rectTransform.localScale.y));
                body.rectTransform.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,height/body.rectTransform.localScale.y);
                float rowHeight=44+Mathf.Max(0,height-12);
                row.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,rowHeight);
                bg.rectTransform.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,rowHeight-2);
                var age=core.FirstEpisodePart.EpisodeModalText(row,"SentAt"+i,ChatAge(now-entry.sentAt),45,rowHeight-15,155,12,8,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                chatTimes.Add((age,entry.sentAt));
                y+=rowHeight;
            }
            if(y==0) core.FirstEpisodePart.EpisodeModalText(list.content,"EmptyChat",guildRequestsOnly?"Нет запросов":"Нет сообщений",0,90,455,50,13);
            list.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,Mathf.Max(240,y));
            Canvas.ForceUpdateCanvases();
            if(atEnd) list.verticalNormalizedPosition=0;
            else list.content.anchoredPosition=new Vector2(0,Mathf.Clamp(offset,0,Mathf.Max(0,y-240)));
        }
    }
}
