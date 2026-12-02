using System;
using System.Collections;
using System.Linq;
using BattleArena.Online;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class GuildMercenaryView
    {

        readonly CampaignCanvas core;
        internal GuildMercenaryView(CampaignCanvas core) => this.core = core;
        internal CampPage campPage;
        internal GuildMercenaryCamp camp;
        internal NetworkArenaHero[] campOwned=Array.Empty<NetworkArenaHero>();
        internal GuildMercenaryPosting campSelected;
        internal CampaignMercenaryOffer campInspected;
        internal bool campShowStats;
        internal string campTooltip;
        internal NetworkArenaHero campCandidate;
        internal int campSlot;
        internal string campOrder, campFilter="";
        internal float campRead;
        public Func<int,int,int,EpisodePortrait> GuildCampPortrait;
        public Func<int,string,bool> GuildCampHasTag;
        public  Action GuildCampRequested;
        public event Action<string,int,int> GuildSendMercenary;
        public event Action<string> GuildRecallMercenary;
        public bool IsCampOpen=>core.screenType=="Guilds" && core.GuildView.guildTab==GuildTab.Camp;
        internal bool CampHasChild=>core.GuildView.guildTab==GuildTab.Camp && campPage!=CampPage.Slots;
        internal long CampNow=>camp.serverTime+(long)(Time.realtimeSinceStartup-campRead);
        public void SetGuildCamp(GuildMercenaryCamp current,NetworkArenaHero[] owned)
        {
            camp=current; campOwned=owned; campRead=Time.realtimeSinceStartup;
        }
        internal void ResetGuildCamp(){camp=null; campOwned=Array.Empty<NetworkArenaHero>(); CloseCampChild();}
        public void CloseCampChild(){campPage=CampPage.Slots;campCandidate=null;campSelected=null;campInspected=null;campTooltip=null;campOrder=null;campFilter="";}
        internal bool BackCampChild()
        {
            if(!CampHasChild) return false;
            if(campPage==CampPage.Confirm) campPage=CampPage.Choose;
            else if(campPage==CampPage.Details && campTooltip!=null) campTooltip=null;
            else if(campPage==CampPage.Details) {campInspected=null;campPage=CampPage.Alliance;}
            else CloseCampChild();
            return true;
        }
        internal EpisodePortrait CampFace(NetworkArenaHero h)=>GuildCampPortrait(h.unitId,h.level,h.stars);
        internal         static string Duration(long value)
        {
            var time=TimeSpan.FromSeconds(Math.Max(0,value));
            return $"{(int)time.TotalHours:00}:{time.Minutes:00}:{time.Seconds:00}";
        }
        internal void CampTitle(RectTransform p,string title,int w)=>core.FirstEpisodePart.EpisodeModalText(p,"Heading",title,28,1,w-56,27,15);

        internal void DrawGuildCamp(RectTransform p,string player,Action redraw)
        {
            if(camp==null) return;
            var mine=camp.posts.Where(post=>post.ownerId==player).ToArray();
            core.GameWindowsPart.WindowButton(p,"MercenaryRules","Правила","Blue",25,37,80,28,()=>{campPage=CampPage.Rules;redraw();});
            core.GameWindowsPart.WindowArt(p,"GuildRow",107,38,250,26);
            core.FirstEpisodePart.EpisodeModalText(p,"SentCount","Отправленные герои:   "+mine.Length+" / "+camp.positions,107,38,250,26,12);
            core.GameWindowsPart.WindowButton(p,"AllMercenaries","Все наемники","Green",359,37,80,28,()=>
            {
                campPage=CampPage.Alliance;GuildCampRequested?.Invoke();
            });
            var rows=core.UiWidgets.Scroll(p,"CampPositions",10,70,458,201,camp.positions*80);
            for(int i=1;i<=camp.positions;i++)
            {
                int slot=i;float y=(i-1)*80+4;
                var post=mine.FirstOrDefault(item=>item.slot==slot);
                core.GameWindowsPart.WindowArt(rows.content,"MercenarySlot",20,y,414,74);
                if(post==null)
                {
                    core.GameWindowsPart.WindowButton(rows.content,"SendMercenary"+slot,"Отправить","GoldButton",33,y+14,80,48,()=>
                    {campSlot=slot;campCandidate=null;campPage=CampPage.Choose;redraw();});
                    core.FirstEpisodePart.EpisodeModalText(rows.content,"SlotDescription"+slot,"Отправьте героя в лагерь альянса",127,y+13,271,48,12,TextAnchor.MiddleLeft);
                    continue;
                }
                var face=CampFace(post.hero);
                core.FirstEpisodePart.EpisodePortraitCell(rows.content,face,27,y+2,68);
                core.FirstEpisodePart.EpisodeModalText(rows.content,"SlotHero"+slot,face.Name,127,y+6,181,21,14,TextAnchor.MiddleLeft);
                var clock=core.FirstEpisodePart.EpisodeModalText(rows.content,"Duty"+slot,"",127,y+29,155,20,12,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                var recallTime=core.FirstEpisodePart.EpisodeModalText(rows.content,"RecallAt"+slot,"",127,y+51,186,16,10,TextAnchor.MiddleLeft);
                var faceButton=core.GameWindowsPart.WindowArt(rows.content,"MercenaryRecall",316,y+24,100,28);
                var caption=core.FirstEpisodePart.EpisodeModalText(rows.content,"RecallLabel"+slot,"Отозвать",316,y+24,100,27,11);
                var recall=core.FirstEpisodePart.EpisodeClick(rows.content,"RecallMercenary"+slot,316,y+24,100,28,()=>
                    {campSelected=post;campPage=CampPage.Recall;redraw();},face:faceButton);
                async UniTask Tick(CancellationToken cancel)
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
                        {caption.text="Забрать";faceButton.texture=core.Art("Windows/MercenaryCollect");}
                        await Frames.Realtime(.5f, cancel);
                    }
                }
                Tick(cancel: core.destroyCancellationToken).Forget();
            }
            if(camp.ownHistory?.Length>0) core.GameWindowsPart.WindowButton(p,"MercenaryHistory","Отработанные часы","Blue",287,279,167,28,()=>
                {campPage=CampPage.History;redraw();});
        }

        internal void DrawCampChild(string player,string message,bool busy,Action back,Action redraw)
        {
            if(campPage==CampPage.Alliance){DrawAllianceCamp(message,busy,back,redraw);return;}
            if(campPage==CampPage.Details){core.GuildMercenaryInspection.DrawCampInspection(back,redraw);return;}
            if(campPage==CampPage.Confirm)
            {
                var candidate=campCandidate;
                Action cancel=()=>{if(!busy) back();};
                string prompt=string.IsNullOrEmpty(message)?"Отправить героя в наемники?\nГероя нельзя будет отозвать в течение 30 минут.":message;
                core.GuildMemberView.DrawGuildMessageBox("GuildCampSendPrompt","Внимание!",prompt,45,("CancelMercenary","Отмена",cancel),
                    ("ConfirmMercenary","ОК",()=>GuildSendMercenary?.Invoke(campOrder,campSlot,candidate.unitId)),redConfirm:false,busy:busy);
                return;
            }
            if(campPage==CampPage.Choose)
            {
                var picker=core.GameWindowsPart.OpenGameWindow("Guilds","MercenaryPicker",413,288,back);
                CampTitle(picker,"Отправьте героев в наемники",413);
                var list=core.UiWidgets.Scroll(picker,"MercenaryCandidates",6,30,400,251,((campOwned.Length+4)/5)*86);
                for(int i=0;i<campOwned.Length;i++)
                {
                    var h=campOwned[i];float x=3+(i%5)*78,y=(i/5)*86+2;
                    var face=CampFace(h);
                    var candidateImage=core.FirstEpisodePart.EpisodePortraitCell(list.content,face,x,y,68);
                    bool posted=camp.posts.Any(post=>post.ownerId==player && post.hero.unitId==h.unitId);
                    if(posted)
                    {
                        candidateImage.color=new Color(.54f,.54f,.54f);
                        core.FirstEpisodePart.EpisodeArt(list.content,"Chosen",x+40,y+40,33,25);
                    }
                    core.FirstEpisodePart.EpisodeModalText(list.content,"Name"+h.unitId,posted?"Уже отправлен":face.Name,x,y+68,72,16,10);
                    var choose=core.FirstEpisodePart.EpisodeClick(list.content,"CampHero"+h.unitId,x,y,72,84,()=>
                    {campCandidate=h;campOrder=Guid.NewGuid().ToString("N");campPage=CampPage.Confirm;redraw();},!posted && !busy);
                    if(campCandidate?.unitId==h.unitId && !posted) choose.Select();
                }
                return;
            }
            if(campPage==CampPage.History)
            {
                var history=core.GameWindowsPart.OpenGameWindow("Guilds","GuildWindow",480,320,back);
                CampTitle(history,"Отработанные часы",480);
                var items=camp.ownHistory??Array.Empty<GuildMercenaryPosting>();
                var list=core.UiWidgets.Scroll(history,"DutyHistory",15,44,450,242,items.Length*33);
                for(int i=0;i<items.Length;i++) core.FirstEpisodePart.EpisodeModalText(list.content,"Work"+i,
                    CampFace(items[i].hero).Name+"   ·   "+items[i].earnedHours+" ч",8,i*33,426,30,13,TextAnchor.MiddleLeft);
                return;
            }
            var p=core.GameWindowsPart.OpenGameWindow("Guilds","GuildBadgeWindow",292,261,back);
            if(campPage==CampPage.Rules)
            {
                CampTitle(p,"Правила",292);
                core.FirstEpisodePart.EpisodeModalText(p,"MercenaryRulesText","Герой доступен в лагере 24 часа. Отозвать его можно через 30 минут. Союзники могут нанять его для боя в кампании. Свою долю платы за наём владелец получает по почте.",23,49,246,155,13,TextAnchor.UpperLeft);
                core.GameWindowsPart.WindowButton(p,"CampRulesBack","Закрыть","Blue",92,220,110,28,back);return;
            }
            var hero=campSelected.hero;
            var portrait=CampFace(hero);
            CampTitle(p,portrait.Name,292);
            core.FirstEpisodePart.EpisodePortraitCell(p,portrait,111,46,68);
            core.FirstEpisodePart.EpisodeModalText(p,"MercenaryDetail","Вернуть героя из лагеря?",20,121,252,72,13).supportRichText=false;
            if(!string.IsNullOrEmpty(message)) core.FirstEpisodePart.EpisodeModalText(p,"Status",message,9,190,274,25,11);
            core.GameWindowsPart.WindowButton(p,"ConfirmRecall",CampNow>=campSelected.sentAt+camp.servicePeriod?"Забрать":"Отозвать",
                    CampNow>=campSelected.sentAt+camp.servicePeriod?"MercenaryCollect":"MercenaryRecall",
                    92,220,110,28,()=>GuildRecallMercenary?.Invoke(campSelected.id),!busy);
        }

        internal CampaignMercenaryOffer[] CampEntries()=> (camp.offers??Array.Empty<CampaignMercenaryOffer>())
            .Where(offer=>camp.posts.Any(p=>p.id==offer.postingId && CampNow<p.sentAt+camp.servicePeriod) &&
                (campFilter=="" || GuildCampHasTag(offer.hero.unitId,campFilter))).ToArray();

        internal void DrawAllianceCamp(string message,bool busy,Action back,Action redraw)
        {
            var p=core.GameWindowsPart.OpenGameWindow("Guilds","MercenaryAlliance",473,309,back);
            CampTitle(p,"Наемники вашего альянса",473);
            var tags=CollectionView.CollectionTags.Where(t=>t!="ready").ToArray();
            for(int i=0;i<tags.Length;i++)
            {
                string tag=tags[i];float x=i==0?20:70+(i-1)*33;
                core.GameWindowsPart.WindowButton(p,"CampFilter"+i,i==0?"Все":"",tag==campFilter?"TabActive":"Tab",
                    x,30,i==0?51:34,27,()=>{campFilter=tag;redraw();},!busy);
                if(i!=0) core.GameWindowsPart.WindowArt(p,"Tag_"+tag,x+5,32,24,24);
            }
            var entries=CampEntries();
            var list=core.UiWidgets.Scroll(p,"AllCampHeroes",8,68,465,226,((entries.Length+1)/2)*62);
            if(entries.Length==0 && !busy) core.FirstEpisodePart.EpisodeModalText(list.content,"EmptyCamp","Нет наемников",7,87,430,34,14);
            for(int i=0;i<entries.Length;i++)
            {
                var offer=entries[i];float x=i%2*228,y=i/2*62;
                var face=CampFace(offer.hero);
                core.GameWindowsPart.WindowArt(list.content,"MercenaryListCell",x+61,y,165,56);
                core.FirstEpisodePart.EpisodePortraitCell(list.content,face,x+7,y+2,52);
                core.FirstEpisodePart.EpisodeModalText(list.content,"CampName"+i,face.Name,x+67,y+2,98,16,11,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(list.content,"CampPower"+i,offer.power.ToString(),x+170,y+3,35,16,10,TextAnchor.MiddleRight);
                core.GameWindowsPart.WindowArt(list.content,"HeroPower",x+207,y+3,16,20);
                core.FirstEpisodePart.EpisodeModalText(list.content,"OwnerLabel"+i,"Владелец:",x+67,y+22,68,14,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                core.FirstEpisodePart.EpisodeModalText(list.content,"CampOwner"+i,offer.ownerName,x+139,y+22,84,14,10,TextAnchor.MiddleLeft).supportRichText=false;
                core.FirstEpisodePart.EpisodeModalText(list.content,"PriceLabel"+i,"Стоимость:",x+67,y+37,70,14,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
                core.FirstEpisodePart.EpisodeModalText(list.content,"CampPrice"+i,offer.price.ToString(),x+139,y+37,64,14,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeArt(list.content,"Coin",x+139+Math.Min(64,offer.price.ToString().Length*6),y+38,12,12);
                void Inspect(){campInspected=offer;campShowStats=false;campTooltip=null;campPage=CampPage.Details;redraw();}
                core.FirstEpisodePart.EpisodeClick(list.content,"CampDetails"+i,x,y,226,59,Inspect,!busy);
                var icon=core.GameWindowsPart.WindowArt(list.content,"RecruitmentInfo",x+5,y,16,12);
                core.FirstEpisodePart.EpisodeClick(list.content,"CampInfo"+i,x+4,y,20,15,Inspect,!busy,icon);
            }
            if(!string.IsNullOrEmpty(message)) core.FirstEpisodePart.EpisodeModalText(p,"Status",message,12,269,445,25,11);
        }
    }

    internal enum CampPage { Slots, Rules, Choose, Confirm, Alliance, Details, Recall, History }
}
