using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class GuildRecruitmentView
    {

        readonly CampaignCanvas core;
        internal GuildRecruitmentView(CampaignCanvas core) => this.core = core;
        public  Action GuildRecruitmentRequested;
        public event Action<string[]> GuildPublishRequested;
        internal         readonly List<string> selectedActivities = new List<string>();
        internal bool editAdvertisement;
        internal GuildAdvertisement advertisementDetails;
        public bool IsGuildRecruitmentOpen => core.screenType == "Guilds" && core.GuildView.guildTab == GuildTab.Recruitment;
        public void FinishGuildRecruitment() { editAdvertisement = false; selectedActivities.Clear(); }

        internal 
        static string ActivityCaption(string tag) => tag switch
        {
            "active" => "Активный", "international" => "Международный", "rating" => "Охота за рейтингом",
            "newbies" => "Рады новичкам", _ => tag
        };

        internal void AdvertisementHeader(RectTransform p,GuildInfo guild,string[] tags,float x,float y,bool editor)
        {
            core.GuildView.GuildBadge(p,guild.badgeBackground,guild.badgeEmblem,x+(editor?11:5),y+2,editor?33:28);
            core.FirstEpisodePart.EpisodeModalText(p,"AdvertisedGuild",guild.name,x+(editor?45:36),y+4,editor?90:105,24,12,
                TextAnchor.MiddleLeft).supportRichText=false;
            core.FirstEpisodePart.EpisodeModalText(p,"GuildType","Тип:",x+144,y+15,32,16,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildTypeValue",GuildEntryRules.TypeName(guild.entryType),x+178,y+15,70,16,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildCountCaption","Участников:",x+249,y+15,53,16,9,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildCount",guild.memberCount.ToString(),x+303,y+15,32,16,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            core.GameWindowsPart.WindowArt(p,"RecruitmentTags",x+(editor?343:338),y+(editor?10:5),editor?94:79,26);
            for(int i=0;i<tags.Length;i++)
                core.GameWindowsPart.WindowArt(p,"Recruitment-"+tags[i],x+(editor?353:344)+i*(editor?28:24),y+(editor?14:9),18,18);
        }

        internal void DrawRecruitmentBoard(RectTransform p,GuildRecruitmentFeed feed,bool commander,Action redraw)
        {
            var entries=feed?.entries??Array.Empty<GuildAdvertisement>();
            var list=core.UiWidgets.Scroll(p,"RecruitmentList",13,36,457,commander?229:239,entries.Length*38);
            if(entries.Length==0) core.FirstEpisodePart.EpisodeModalText(list.content,"EmptyRecruitment","Объявлений пока нет",7,40,438,30,13);
            for(int i=0;i<entries.Length;i++)
            {
                var ad=entries[i];
                float top=i*38;
                var bg=core.GameWindowsPart.WindowArt(list.content,"RecruitmentCell",0,top,446,38);
                AdvertisementHeader(list.content,ad.guild,ad.tags,0,top,false);
                core.GameWindowsPart.WindowArt(list.content,"RecruitmentInfo",421,top+10,20,20);
                core.FirstEpisodePart.EpisodeModalText(list.content,"InfoCaption"+i,"i",423,top+10,16,16,12);
                core.FirstEpisodePart.EpisodeClick(list.content,"RecruitmentInfo"+i,0,top,446,38,()=>{advertisementDetails=ad;redraw();},face:bg);
            }
            if(commander) core.GameWindowsPart.WindowButton(p,"RecruitmentCreate","Отправить","Green",186,270,110,28,()=>
            {
                selectedActivities.Clear(); editAdvertisement=true; redraw();
            });
        }

        internal void DrawAdvertisementDetails(GuildAdvertisement ad,bool canJoin,string message,bool busy,Action back)
        {
            var p=core.GameWindowsPart.OpenGameWindow("Guilds","GuildWindow",480,320,back);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading",ad.guild.name,36,2,408,27,15).supportRichText=false;
            AdvertisementHeader(p,ad.guild,ad.tags,17,41,true);
            core.FirstEpisodePart.EpisodeModalText(p,"GuildDescription",ad.guild.description,28,101,424,55,13,TextAnchor.UpperLeft).supportRichText=false;
            for(int i=0;i<ad.tags.Length;i++)
            {
                core.GameWindowsPart.WindowArt(p,"Recruitment-"+ad.tags[i],32,162+i*26,19,19);
                core.FirstEpisodePart.EpisodeModalText(p,"Activity"+i,ActivityCaption(ad.tags[i]),57,162+i*26,360,19,12,TextAnchor.MiddleLeft);
            }
            core.FirstEpisodePart.EpisodeModalText(p,"Status",message,16,244,448,22,11);
            if(canJoin) core.GameWindowsPart.WindowButton(p,"RecruitmentJoin",GuildEntryView.AdmissionLabel(ad.guild),"Green",186,270,110,28,
                ()=>core.GuildView.GuildJoinRequested?.Invoke(ad.guild.id),!busy && core.GuildEntryView.CanSeekAdmission(ad.guild));
            if(canJoin && ad.guild.applied && !busy)
                core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",14,270,90,28,()=>core.GuildView.GuildRefresh?.Invoke());
        }

        internal void DrawRecruitmentEditor(GuildInfo guild,GuildRecruitmentFeed feed,float readAt,long gems,string message,
            bool busy,Action back,Action redraw)
        {
            var p=core.GameWindowsPart.OpenGameWindow("Guilds","RecruitmentEditor",480,320,back);
            core.FirstEpisodePart.EpisodeModalText(p,"Heading","Вербовка",36,2,408,27,15);
            AdvertisementHeader(p,guild,selectedActivities.ToArray(),17,41,true);
            int left=GuildRecruitmentRules.Required-selectedActivities.Count;
            string hint=left==0?"Все активности выбраны":left==1?"Выберите 1 активность":"Выберите "+left+" активности";
            core.FirstEpisodePart.EpisodeModalText(p,"ActivityHint",hint,17,85,446,24,12);
            for(int i=0;i<GuildRecruitmentRules.Tags.Length;i++)
            {
                string tag=GuildRecruitmentRules.Tags[i];
                bool chosen=selectedActivities.Contains(tag);
                float x=20+i%4*110, y=109+i/4*29;
                var face=core.GameWindowsPart.WindowArt(p,chosen?"RecruitmentTagSelected":"RecruitmentTag",x,y,110,24);
                bool available=chosen || left>0;
                var icon=core.GameWindowsPart.WindowArt(p,"Recruitment-"+tag,x+4,y+4,16,16);
                if(!available) icon.color=new Color(.34f,.34f,.34f);
                var label=core.FirstEpisodePart.EpisodeModalText(p,"Label-"+tag,ActivityCaption(tag),x+25,y+2,81,20,10,TextAnchor.MiddleLeft);
                if(!available) label.color=new Color(.59f,.59f,.59f);
                core.FirstEpisodePart.EpisodeClick(p,"Activity-"+tag,x,y,110,24,()=>
                {
                    if(chosen) selectedActivities.Remove(tag); else selectedActivities.Add(tag);
                    redraw();
                },!busy && available,face);
            }
            var status=core.FirstEpisodePart.EpisodeModalText(p,"Status",message,17,241,446,22,11);
            var sendFace=core.GameWindowsPart.WindowArt(p,"Green",186,270,110,28);
            core.FirstEpisodePart.EpisodeModalText(p,"PublishLabel","Отправить за "+GuildRecruitmentRules.Price,187,270,92,27,11);
            core.GameWindowsPart.WindowArt(p,"RecruitmentGem",278,277,13,13);
            var send=core.FirstEpisodePart.EpisodeClick(p,"PublishRecruitment",186,270,110,28,
                ()=>GuildPublishRequested?.Invoke(selectedActivities.ToArray()),face:sendFace);
            if(!busy && !string.IsNullOrEmpty(message))
                core.GameWindowsPart.WindowButton(p,"Refresh","Обновить","Blue",14,279,85,28,()=>core.GuildView.GuildRefresh?.Invoke());
            bool hasTags=selectedActivities.Count==GuildRecruitmentRules.Required;
            async UniTask UpdateAvailability(CancellationToken cancel)
            {
                while(send && send.isActiveAndEnabled && IsGuildRecruitmentOpen && editAdvertisement)
                {
                    long remaining=feed==null?0:Math.Max(0,feed.availableAt-feed.serverTime-(long)(Time.realtimeSinceStartup-readAt));
                    send.interactable=!busy && feed!=null && hasTags && gems>=GuildRecruitmentRules.Price && remaining==0;
                    sendFace.color=send.interactable?Color.white:new Color(.55f,.55f,.55f);
                    if(string.IsNullOrEmpty(message)) status.text=remaining>0
                        ? "Следующее объявление через "+TimeSpan.FromSeconds(remaining).ToString(@"mm\:ss")
                        : gems<GuildRecruitmentRules.Price?"Недостаточно кристаллов.":"";
                    await Frames.Realtime(.5f, cancel);
                }
            }
            UpdateAvailability(cancel: core.destroyCancellationToken).Forget();
        }
    }
}
