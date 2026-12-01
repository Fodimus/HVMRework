using System;
using System.Collections;
using System.Linq;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        enum CampPage { Slots, Rules, Choose, Confirm, Alliance, Details, Recall, History }
        CampPage campPage;
        GuildMercenaryCamp camp;
        NetworkArenaHero[] campOwned=Array.Empty<NetworkArenaHero>();
        GuildMercenaryPosting campSelected;
        CampaignMercenaryOffer campInspected;
        bool campShowStats;
        string campTooltip;
        NetworkArenaHero campCandidate;
        int campSlot;
        string campOrder, campFilter="";
        float campRead;
        public Func<int,int,int,EpisodePortrait> GuildCampPortrait;
        public Func<int,string,bool> GuildCampHasTag;
        public event Action GuildCampRequested;
        public event Action<string,int,int> GuildSendMercenary;
        public event Action<string> GuildRecallMercenary;
        public bool IsCampOpen=>screenType=="Guilds" && guildTab==GuildTab.Camp;
        bool CampHasChild=>guildTab==GuildTab.Camp && campPage!=CampPage.Slots;
        long CampNow=>camp.serverTime+(long)(Time.realtimeSinceStartup-campRead);
        public void SetGuildCamp(GuildMercenaryCamp current,NetworkArenaHero[] owned)
        {
            camp=current; campOwned=owned; campRead=Time.realtimeSinceStartup;
        }
        void ResetGuildCamp(){camp=null; campOwned=Array.Empty<NetworkArenaHero>(); CloseCampChild();}
        public void CloseCampChild(){campPage=CampPage.Slots;campCandidate=null;campSelected=null;campInspected=null;campTooltip=null;campOrder=null;campFilter="";}
        bool BackCampChild()
        {
            if(!CampHasChild) return false;
            if(campPage==CampPage.Confirm) campPage=CampPage.Choose;
            else if(campPage==CampPage.Details && campTooltip!=null) campTooltip=null;
            else if(campPage==CampPage.Details) {campInspected=null;campPage=CampPage.Alliance;}
            else CloseCampChild();
            return true;
        }
        EpisodePortrait CampFace(NetworkArenaHero h)=>GuildCampPortrait(h.unitId,h.level,h.stars);
        static string Duration(long value)
        {
            var time=TimeSpan.FromSeconds(Math.Max(0,value));
            return $"{(int)time.TotalHours:00}:{time.Minutes:00}:{time.Seconds:00}";
        }
        void CampTitle(RectTransform p,string title,int w)=>EpisodeModalText(p,"Heading",title,28,1,w-56,27,15);

        void DrawGuildCamp(RectTransform p,string player,Action redraw)
        {
            if(camp==null) return;
            var mine=camp.posts.Where(post=>post.ownerId==player).ToArray();
            WindowButton(p,"MercenaryRules","Правила","Blue",25,37,80,28,()=>{campPage=CampPage.Rules;redraw();});
            WindowArt(p,"GuildRow",107,38,250,26);
            EpisodeModalText(p,"SentCount","Отправленные герои:   "+mine.Length+" / "+camp.positions,107,38,250,26,12);
            WindowButton(p,"AllMercenaries","Все наемники","Green",359,37,80,28,()=>
            {
                campPage=CampPage.Alliance;GuildCampRequested?.Invoke();
            });
            var rows=Scroll(p,"CampPositions",10,70,458,201,camp.positions*80);
            for(int i=1;i<=camp.positions;i++)
            {
                int slot=i;float y=(i-1)*80+4;
                var post=mine.FirstOrDefault(item=>item.slot==slot);
                WindowArt(rows.content,"MercenarySlot",20,y,414,74);
                if(post==null)
                {
                    WindowButton(rows.content,"SendMercenary"+slot,"Отправить","GoldButton",33,y+14,80,48,()=>
                    {campSlot=slot;campCandidate=null;campPage=CampPage.Choose;redraw();});
                    EpisodeModalText(rows.content,"SlotDescription"+slot,"Отправьте героя в лагерь альянса",127,y+13,271,48,12,TextAnchor.MiddleLeft);
                    continue;
                }
                var face=CampFace(post.hero);
                EpisodePortraitCell(rows.content,face,27,y+2,68);
                EpisodeModalText(rows.content,"SlotHero"+slot,face.Name,127,y+6,181,21,14,TextAnchor.MiddleLeft);
                var clock=EpisodeModalText(rows.content,"Duty"+slot,"",127,y+29,155,20,12,TextAnchor.MiddleLeft,EpisodeIce);
                var recallTime=EpisodeModalText(rows.content,"RecallAt"+slot,"",127,y+51,186,16,10,TextAnchor.MiddleLeft);
                var faceButton=WindowArt(rows.content,"MercenaryRecall",316,y+24,100,28);
                var caption=EpisodeModalText(rows.content,"RecallLabel"+slot,"Отозвать",316,y+24,100,27,11);
                var recall=EpisodeClick(rows.content,"RecallMercenary"+slot,316,y+24,100,28,()=>
                    {campSelected=post;campPage=CampPage.Recall;redraw();},face:faceButton);
                IEnumerator Tick()
                {
                    while(clock && clock.isActiveAndEnabled && IsCampOpen && !CampHasChild)
                    {
                        long elapsed=CampNow-post.sentAt;
                        bool expired=elapsed>=camp.servicePeriod;
                        clock.text=expired?"Время истекло!":Duration(camp.servicePeriod-elapsed);
                        recall.interactable=elapsed>=camp.recallAfter;
                        recallTime.text=recall.interactable?"":"Можно отозвать через "+Duration(camp.recallAfter-elapsed);
                        faceButton.color=recall.interactable?Color.white:new Color(.54f,.54f,.54f);
                        if(expired && caption.text!="Забрать")
                        {caption.text="Забрать";faceButton.texture=Art("Windows/MercenaryCollect");}
                        yield return new WaitForSecondsRealtime(.5f);
                    }
                }
                StartCoroutine(Tick());
            }
            if(camp.ownHistory?.Length>0) WindowButton(p,"MercenaryHistory","Отработанные часы","Blue",287,279,167,28,()=>
                {campPage=CampPage.History;redraw();});
        }

        void DrawCampChild(string player,string message,bool busy,Action back,Action redraw)
        {
            if(campPage==CampPage.Alliance){DrawAllianceCamp(message,busy,back,redraw);return;}
            if(campPage==CampPage.Details){DrawCampInspection(back,redraw);return;}
            if(campPage==CampPage.Confirm)
            {
                var candidate=campCandidate;
                Action cancel=()=>{if(!busy) back();};
                string prompt=string.IsNullOrEmpty(message)?"Отправить героя в наемники?\nГероя нельзя будет отозвать в течение 30 минут.":message;
                DrawGuildMessageBox("GuildCampSendPrompt","Внимание!",prompt,45,("CancelMercenary","Отмена",cancel),
                    ("ConfirmMercenary","ОК",()=>GuildSendMercenary?.Invoke(campOrder,campSlot,candidate.unitId)),redConfirm:false,busy:busy);
                return;
            }
            if(campPage==CampPage.Choose)
            {
                var picker=OpenGameWindow("Guilds","MercenaryPicker",413,288,back);
                CampTitle(picker,"Отправьте героев в наемники",413);
                var list=Scroll(picker,"MercenaryCandidates",6,30,400,251,((campOwned.Length+4)/5)*86);
                for(int i=0;i<campOwned.Length;i++)
                {
                    var h=campOwned[i];float x=3+(i%5)*78,y=(i/5)*86+2;
                    var face=CampFace(h);
                    var candidateImage=EpisodePortraitCell(list.content,face,x,y,68);
                    bool posted=camp.posts.Any(post=>post.ownerId==player && post.hero.unitId==h.unitId);
                    if(posted)
                    {
                        candidateImage.color=new Color(.54f,.54f,.54f);
                        EpisodeArt(list.content,"Chosen",x+40,y+40,33,25);
                    }
                    EpisodeModalText(list.content,"Name"+h.unitId,posted?"Уже отправлен":face.Name,x,y+68,72,16,10);
                    var choose=EpisodeClick(list.content,"CampHero"+h.unitId,x,y,72,84,()=>
                    {campCandidate=h;campOrder=Guid.NewGuid().ToString("N");campPage=CampPage.Confirm;redraw();},!posted && !busy);
                    if(campCandidate?.unitId==h.unitId && !posted) choose.Select();
                }
                return;
            }
            if(campPage==CampPage.History)
            {
                var history=OpenGameWindow("Guilds","GuildWindow",480,320,back);
                CampTitle(history,"Отработанные часы",480);
                var items=camp.ownHistory??Array.Empty<GuildMercenaryPosting>();
                var list=Scroll(history,"DutyHistory",15,44,450,242,items.Length*33);
                for(int i=0;i<items.Length;i++) EpisodeModalText(list.content,"Work"+i,
                    CampFace(items[i].hero).Name+"   ·   "+items[i].earnedHours+" ч",8,i*33,426,30,13,TextAnchor.MiddleLeft);
                return;
            }
            var p=OpenGameWindow("Guilds","GuildBadgeWindow",292,261,back);
            if(campPage==CampPage.Rules)
            {
                CampTitle(p,"Правила",292);
                EpisodeModalText(p,"MercenaryRulesText","Герой доступен в лагере 24 часа. Отозвать его можно через 30 минут. Союзники могут нанять его для боя в кампании. Свою долю платы за наём владелец получает по почте.",23,49,246,155,13,TextAnchor.UpperLeft);
                WindowButton(p,"CampRulesBack","Закрыть","Blue",92,220,110,28,back);return;
            }
            var hero=campSelected.hero;
            var portrait=CampFace(hero);
            CampTitle(p,portrait.Name,292);
            EpisodePortraitCell(p,portrait,111,46,68);
            EpisodeModalText(p,"MercenaryDetail","Вернуть героя из лагеря?",20,121,252,72,13).supportRichText=false;
            if(!string.IsNullOrEmpty(message)) EpisodeModalText(p,"Status",message,9,190,274,25,11);
            WindowButton(p,"ConfirmRecall",CampNow>=campSelected.sentAt+camp.servicePeriod?"Забрать":"Отозвать",
                    CampNow>=campSelected.sentAt+camp.servicePeriod?"MercenaryCollect":"MercenaryRecall",
                    92,220,110,28,()=>GuildRecallMercenary?.Invoke(campSelected.id),!busy);
        }

        CampaignMercenaryOffer[] CampEntries()=> (camp.offers??Array.Empty<CampaignMercenaryOffer>())
            .Where(offer=>camp.posts.Any(p=>p.id==offer.postingId && CampNow<p.sentAt+camp.servicePeriod) &&
                (campFilter=="" || GuildCampHasTag(offer.hero.unitId,campFilter))).ToArray();

        void DrawAllianceCamp(string message,bool busy,Action back,Action redraw)
        {
            var p=OpenGameWindow("Guilds","MercenaryAlliance",473,309,back);
            CampTitle(p,"Наемники вашего альянса",473);
            var tags=CollectionTags.Where(t=>t!="ready").ToArray();
            for(int i=0;i<tags.Length;i++)
            {
                string tag=tags[i];float x=i==0?20:70+(i-1)*33;
                WindowButton(p,"CampFilter"+i,i==0?"Все":"",tag==campFilter?"TabActive":"Tab",
                    x,30,i==0?51:34,27,()=>{campFilter=tag;redraw();},!busy);
                if(i!=0) WindowArt(p,"Tag_"+tag,x+5,32,24,24);
            }
            var entries=CampEntries();
            var list=Scroll(p,"AllCampHeroes",8,68,465,226,((entries.Length+1)/2)*62);
            if(entries.Length==0 && !busy) EpisodeModalText(list.content,"EmptyCamp","Нет наемников",7,87,430,34,14);
            for(int i=0;i<entries.Length;i++)
            {
                var offer=entries[i];float x=i%2*228,y=i/2*62;
                var face=CampFace(offer.hero);
                WindowArt(list.content,"MercenaryListCell",x+61,y,165,56);
                EpisodePortraitCell(list.content,face,x+7,y+2,52);
                EpisodeModalText(list.content,"CampName"+i,face.Name,x+67,y+2,98,16,11,TextAnchor.MiddleLeft);
                EpisodeModalText(list.content,"CampPower"+i,offer.power.ToString(),x+170,y+3,35,16,10,TextAnchor.MiddleRight);
                WindowArt(list.content,"HeroPower",x+207,y+3,16,20);
                EpisodeModalText(list.content,"OwnerLabel"+i,"Владелец:",x+67,y+22,68,14,10,TextAnchor.MiddleLeft,EpisodeIce);
                EpisodeModalText(list.content,"CampOwner"+i,offer.ownerName,x+139,y+22,84,14,10,TextAnchor.MiddleLeft).supportRichText=false;
                EpisodeModalText(list.content,"PriceLabel"+i,"Стоимость:",x+67,y+37,70,14,10,TextAnchor.MiddleLeft,EpisodeIce);
                EpisodeModalText(list.content,"CampPrice"+i,offer.price.ToString(),x+139,y+37,64,14,10,TextAnchor.MiddleLeft);
                EpisodeArt(list.content,"Coin",x+139+Math.Min(64,offer.price.ToString().Length*6),y+38,12,12);
                void Inspect(){campInspected=offer;campShowStats=false;campTooltip=null;campPage=CampPage.Details;redraw();}
                EpisodeClick(list.content,"CampDetails"+i,x,y,226,59,Inspect,!busy);
                var icon=WindowArt(list.content,"RecruitmentInfo",x+5,y,16,12);
                EpisodeClick(list.content,"CampInfo"+i,x+4,y,20,15,Inspect,!busy,icon);
            }
            if(!string.IsNullOrEmpty(message)) EpisodeModalText(p,"Status",message,12,269,445,25,11);
        }
    }
}
