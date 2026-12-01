using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action GuildRecruitmentRequested;
        public event Action<string[]> GuildPublishRequested;
        readonly List<string> selectedActivities = new List<string>();
        bool editAdvertisement;
        GuildAdvertisement advertisementDetails;
        public bool IsGuildRecruitmentOpen => screenType == "Guilds" && guildTab == GuildTab.Recruitment;
        public void FinishGuildRecruitment() { editAdvertisement = false; selectedActivities.Clear(); }

        static string ActivityCaption(string tag) => tag switch
        {
            "active" => "Активный", "international" => "Международный", "rating" => "Охота за рейтингом",
            "newbies" => "Рады новичкам", _ => tag
        };

        void AdvertisementHeader(RectTransform p,GuildInfo guild,string[] tags,float x,float y,bool editor)
        {
            GuildBadge(p,guild.badgeBackground,guild.badgeEmblem,x+(editor?11:5),y+2,editor?33:28);
            EpisodeModalText(p,"AdvertisedGuild",guild.name,x+(editor?45:36),y+4,editor?90:105,24,12,
                TextAnchor.MiddleLeft).supportRichText=false;
            EpisodeModalText(p,"GuildType","Тип:",x+144,y+15,32,16,10,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"GuildTypeValue",GuildEntryRules.TypeName(guild.entryType),x+178,y+15,70,16,10,TextAnchor.MiddleLeft,EpisodeIce);
            EpisodeModalText(p,"GuildCountCaption","Участников:",x+249,y+15,53,16,9,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"GuildCount",guild.memberCount.ToString(),x+303,y+15,32,16,10,TextAnchor.MiddleLeft,EpisodeIce);
            WindowArt(p,"RecruitmentTags",x+(editor?343:338),y+(editor?10:5),editor?94:79,26);
            for(int i=0;i<tags.Length;i++)
                WindowArt(p,"Recruitment-"+tags[i],x+(editor?353:344)+i*(editor?28:24),y+(editor?14:9),18,18);
        }

        void DrawRecruitmentBoard(RectTransform p,GuildRecruitmentFeed feed,bool commander,Action redraw)
        {
            var entries=feed?.entries??Array.Empty<GuildAdvertisement>();
            var list=Scroll(p,"RecruitmentList",13,36,457,commander?229:239,entries.Length*38);
            if(entries.Length==0) EpisodeModalText(list.content,"EmptyRecruitment","Объявлений пока нет",7,40,438,30,13);
            for(int i=0;i<entries.Length;i++)
            {
                var ad=entries[i];
                float top=i*38;
                var bg=WindowArt(list.content,"RecruitmentCell",0,top,446,38);
                AdvertisementHeader(list.content,ad.guild,ad.tags,0,top,false);
                WindowArt(list.content,"RecruitmentInfo",421,top+10,20,20);
                EpisodeModalText(list.content,"InfoCaption"+i,"i",423,top+10,16,16,12);
                EpisodeClick(list.content,"RecruitmentInfo"+i,0,top,446,38,()=>{advertisementDetails=ad;redraw();},face:bg);
            }
            if(commander) WindowButton(p,"RecruitmentCreate","Отправить","Green",186,270,110,28,()=>
            {
                selectedActivities.Clear(); editAdvertisement=true; redraw();
            });
        }

        void DrawAdvertisementDetails(GuildAdvertisement ad,bool canJoin,string message,bool busy,Action back)
        {
            var p=OpenGameWindow("Guilds","GuildWindow",480,320,back);
            EpisodeModalText(p,"Heading",ad.guild.name,36,2,408,27,15).supportRichText=false;
            AdvertisementHeader(p,ad.guild,ad.tags,17,41,true);
            EpisodeModalText(p,"GuildDescription",ad.guild.description,28,101,424,55,13,TextAnchor.UpperLeft).supportRichText=false;
            for(int i=0;i<ad.tags.Length;i++)
            {
                WindowArt(p,"Recruitment-"+ad.tags[i],32,162+i*26,19,19);
                EpisodeModalText(p,"Activity"+i,ActivityCaption(ad.tags[i]),57,162+i*26,360,19,12,TextAnchor.MiddleLeft);
            }
            EpisodeModalText(p,"Status",message,16,244,448,22,11);
            if(canJoin) WindowButton(p,"RecruitmentJoin",AdmissionLabel(ad.guild),"Green",186,270,110,28,
                ()=>GuildJoinRequested?.Invoke(ad.guild.id),!busy && CanSeekAdmission(ad.guild));
            if(canJoin && ad.guild.applied && !busy)
                WindowButton(p,"Refresh","Обновить","Blue",14,270,90,28,()=>GuildRefresh?.Invoke());
        }

        void DrawRecruitmentEditor(GuildInfo guild,GuildRecruitmentFeed feed,float readAt,long gems,string message,
            bool busy,Action back,Action redraw)
        {
            var p=OpenGameWindow("Guilds","RecruitmentEditor",480,320,back);
            EpisodeModalText(p,"Heading","Вербовка",36,2,408,27,15);
            AdvertisementHeader(p,guild,selectedActivities.ToArray(),17,41,true);
            int left=GuildRecruitmentRules.Required-selectedActivities.Count;
            string hint=left==0?"Все активности выбраны":left==1?"Выберите 1 активность":"Выберите "+left+" активности";
            EpisodeModalText(p,"ActivityHint",hint,17,85,446,24,12);
            for(int i=0;i<GuildRecruitmentRules.Tags.Length;i++)
            {
                string tag=GuildRecruitmentRules.Tags[i];
                bool chosen=selectedActivities.Contains(tag);
                float x=20+i%4*110, y=109+i/4*29;
                var face=WindowArt(p,chosen?"RecruitmentTagSelected":"RecruitmentTag",x,y,110,24);
                bool available=chosen || left>0;
                var icon=WindowArt(p,"Recruitment-"+tag,x+4,y+4,16,16);
                if(!available) icon.color=new Color(.34f,.34f,.34f);
                var label=EpisodeModalText(p,"Label-"+tag,ActivityCaption(tag),x+25,y+2,81,20,10,TextAnchor.MiddleLeft);
                if(!available) label.color=new Color(.59f,.59f,.59f);
                EpisodeClick(p,"Activity-"+tag,x,y,110,24,()=>
                {
                    if(chosen) selectedActivities.Remove(tag); else selectedActivities.Add(tag);
                    redraw();
                },!busy && available,face);
            }
            var status=EpisodeModalText(p,"Status",message,17,241,446,22,11);
            var sendFace=WindowArt(p,"Green",186,270,110,28);
            EpisodeModalText(p,"PublishLabel","Отправить за "+GuildRecruitmentRules.Price,187,270,92,27,11);
            WindowArt(p,"RecruitmentGem",278,277,13,13);
            var send=EpisodeClick(p,"PublishRecruitment",186,270,110,28,
                ()=>GuildPublishRequested?.Invoke(selectedActivities.ToArray()),face:sendFace);
            if(!busy && !string.IsNullOrEmpty(message))
                WindowButton(p,"Refresh","Обновить","Blue",14,279,85,28,()=>GuildRefresh?.Invoke());
            bool hasTags=selectedActivities.Count==GuildRecruitmentRules.Required;
            IEnumerator UpdateAvailability()
            {
                while(send && send.isActiveAndEnabled && IsGuildRecruitmentOpen && editAdvertisement)
                {
                    long remaining=feed==null?0:Math.Max(0,feed.availableAt-feed.serverTime-(long)(Time.realtimeSinceStartup-readAt));
                    send.interactable=!busy && feed!=null && hasTags && gems>=GuildRecruitmentRules.Price && remaining==0;
                    sendFace.color=send.interactable?Color.white:new Color(.55f,.55f,.55f);
                    if(string.IsNullOrEmpty(message)) status.text=remaining>0
                        ? "Следующее объявление через "+TimeSpan.FromSeconds(remaining).ToString(@"mm\:ss")
                        : gems<GuildRecruitmentRules.Price?"Недостаточно кристаллов.":"";
                    yield return new WaitForSecondsRealtime(.5f);
                }
            }
            StartCoroutine(UpdateAvailability());
        }
    }
}
