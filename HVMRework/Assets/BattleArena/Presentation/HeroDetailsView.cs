using System;
using System.Collections;
using BattleArena.Collection;
using UnityEngine.UI;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    public sealed class HeroStatRow
    {
        public readonly string Name,Before,After;
        public HeroStatRow(string name,string before,string after) { Name=name; Before=before; After=after; }
    }
    public sealed class HeroSheetPage
    {
        public string Title,HeroName,Profile,Payment,PetBond;
        public int UnitId,Power,HeaderHealth,Level,Rank,FromStars,ToStars;
        public HeroParameterValue[] Primary;
        public bool Preview,NewHero,Evolved,Premium;
        public HeroSkillLink[] RevealSkills;
        public Texture2D Portrait;
        public HeroStatRow[] Stats,RecoveryStats,Growth;
    }
    public sealed class StoneSourceRow
    {
        public int QuestId,StageId,Count;
        public string Title,Detail;
        public bool Claimable,Claimed,Current;
    }

    internal sealed class HeroDetailsView
    {

        readonly CampaignCanvas core;
        internal HeroDetailsView(CampaignCanvas core) => this.core = core;
        public  Action HeroSheetRequested,HeroSheetClosed,StoneSourcesRequested;
        public event Action<int> StoneQuestClaim,StoneStageRequested;

        internal void HeroBackdrop(string screenName,string title,string profile,string background="Interface/SquadHall")
        {
            if (core.GameWindowsPart.HasWindow("CollectionHero")) core.GameWindowsPart.OpenOverScreen(screenName);
            else core.Open(screenName);
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art(background),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(10,18,27,175));
            core.UiWidgets.TopBar(title,profile,true);
        }

        public void ShowHeroSheet(HeroSheetPage page)
        {
            if (page.NewHero) ShowSummonCelebration(page);
            else ShowHeroParameters(page,false);
        }

        internal void HeroParameterLine(RectTransform parent,string name,HeroParameterValue value,float x,float y,float w,float h,int size=10)
        {
            string text=value.Label+":  <color=#0fe7ff>"+value.Base+"</color>";
            if(value.Bonus!=0) text+=" <color=#29ff4d>"+value.Bonus.ToString("+0;-0")+"</color>";
            core.FirstEpisodePart.EpisodeModalText(parent,name,text,x,y,w,h,size,TextAnchor.MiddleLeft).supportRichText=true;
        }

        internal void ShowHeroParameters(HeroSheetPage page,bool recovery)
        {
            var panel=core.GameWindowsPart.OpenGameWindow("HeroSheet",page.Evolved ? "HeroEvolutionResult" : "HeroParameters",326,244,
                ()=>HeroSheetClosed?.Invoke());
            if (page.Evolved)
            {
                core.FirstEpisodePart.EpisodeModalText(panel,"Title",page.Title,44,7,104,27,16,TextAnchor.MiddleRight);
                DrawRevealStars(panel,page.ToStars,149,13,18,20);
            }
            else core.FirstEpisodePart.EpisodeModalText(panel,"Title",page.Title,31,1,264,28,16);
            float offset=page.Evolved ? 10 : 0;
            var identity=UiWidgets.Area(panel,"Identity",6,34+offset,314,60);
            core.FirstEpisodePart.EpisodePortraitCell(identity,new EpisodePortrait {Id=page.UnitId,Level=page.Level,
                Stars=page.Evolved ? page.ToStars : page.FromStars,Image=page.Portrait},7,6,46);
            core.FirstEpisodePart.EpisodeModalText(identity,"HeroName",page.HeroName,60,3,244,20,16,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(identity,"Power","Мощь: <color=#00d7fa>"+page.Power+"</color>",65,28,77,24,11,TextAnchor.MiddleRight).supportRichText=true;
            core.GameWindowsPart.WindowArt(identity,"HeroPower",144,33,11,13);
            core.FirstEpisodePart.EpisodeModalText(identity,"Health","Здоровье: <color=#00d7fa>"+page.HeaderHealth+"</color>",170,28,110,24,11).supportRichText=true;
            var scroll=core.UiWidgets.Scroll(panel,"AttributeList",8,104+offset,301,90-offset,110);
            scroll.content.name="Attributes";
            float y=0;
            if(!recovery && !page.Evolved)
            {
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"SummaryHeading","Основные параметры",0,y,300,20,11);
                y+=20;
                for(int i=0;i<page.Primary.Length;i++)
                    HeroParameterLine(scroll.content,"Current"+i,page.Primary[i],6+151*(i%2),y+14*(i/2),144,14);
                y+=76;
            }
            var stats=recovery ? page.RecoveryStats : page.Stats;
            bool compare=page.FromStars!=page.ToStars;
            core.FirstEpisodePart.EpisodeModalText(scroll.content,"Comparison",recovery ? "Восстановление" : page.Preview ? "Следующая эволюция" : "Характеристики",
                5,y,177,19,11,TextAnchor.MiddleLeft);
            if(compare) core.FirstEpisodePart.EpisodeModalText(scroll.content,"OldStars",page.FromStars+" ★",180,y,53,19,11,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeModalText(scroll.content,"NewStars",page.ToStars+" ★",237,y,59,19,11,TextAnchor.MiddleRight,CampaignCanvas.Gold);
            y+=20;
            for(int i=0;i<stats.Length;i++)
            {
                var data=stats[i];
                var row=UiWidgets.Area(scroll.content,(recovery?"ResourceStat":"Stat")+i,5,y,290,16);
                core.FirstEpisodePart.EpisodeModalText(row,"Name",data.Name,0,0,173,16,10,TextAnchor.MiddleLeft);
                if(compare) core.FirstEpisodePart.EpisodeModalText(row,"Before",data.Before,176,0,52,16,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
                core.FirstEpisodePart.EpisodeModalText(row,"After",data.After,229,0,62,16,11,TextAnchor.MiddleRight,
                    compare && data.Before!=data.After ? Color.green : FirstEpisodePart.EpisodeIce);
                y+=16;
            }
            core.FirstEpisodePart.EpisodeModalText(scroll.content,"GrowthTitle","Прирост за уровень героя",4,y,290,19,11,TextAnchor.MiddleLeft);
            y+=19;
            foreach(var data in page.Growth)
            {
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"Growth"+data.Name,data.Name+"    "+(compare ? data.Before+"  →  " : "")+data.After,
                    5,y,290,15,10,TextAnchor.MiddleLeft);
                y+=15;
            }
            if(!string.IsNullOrEmpty(page.PetBond))
            {
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"PetBond",page.PetBond,5,y,290,20,10,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
                y+=20;
            }
            if(!string.IsNullOrEmpty(page.Payment))
            {
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"Payment",page.Payment,5,y,290,20,10,TextAnchor.MiddleLeft);
                y+=20;
            }
            scroll.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,y+3);
            var thumb=core.GameWindowsPart.WindowArt(panel,"HeroListThumb",312,105+offset,6,32);
            scroll.onValueChanged.AddListener(value=>
                thumb.rectTransform.anchoredPosition=new Vector2(312,-(105+offset+(56-offset)*(1-value.y))));
            scroll.verticalNormalizedPosition=1;
            core.GameWindowsPart.WindowButton(panel,"HeroSheetClose","OK","Green",103,208,120,28,()=>HeroSheetClosed?.Invoke());
            // Supplemental pages keep the complete combat breakdown available from the same dialog.
            core.GameWindowsPart.WindowButton(panel,recovery?"StatsGeneral":"StatsRecovery",recovery?"Основные":"Восстановление","Blue",
                232,213,82,18,()=>ShowHeroParameters(page,!recovery));
        }

        internal void DrawRevealStars(RectTransform parent,int total,float x,float y,float size,float step)
        {
            int visible=FirstEpisodePart.VisibleEpisodeStars(total);
            for(int i=0;i<5;i++)
            {
                float starW=size*16/22f,starH=size*15/22f;
                float left=x+i*step+(size-starW)/2,top=y+(size-starH)/2;
                if(i<visible && total>5) core.FirstEpisodePart.EpisodeArt(parent,FirstEpisodePart.EpisodeStarArt(total,"SmallStar"),left,top,starW,starH);
                else core.GameWindowsPart.WindowArt(parent,i<visible?"HeroStarFilled":"HeroStarOutline",left,top,starW,starH);
            }
        }

        internal void ShowSummonCelebration(HeroSheetPage page)
        {
            core.GameWindowsPart.OpenOverScreen("SummonedHero");
            float width=core.FirstEpisodePart.EpisodeViewportWidth;
            string theme=HeroEquipmentPart.HeroStageTheme(page.UnitId);
            var back=UiWidgets.Picture(core.screen,"SummonBackdrop",(CampaignCanvas.Width-width)/2,0,width,CampaignCanvas.Height,core.Art("Windows/hero_bg_"+theme),true);
            back.raycastTarget=true;
            var scene=UiWidgets.Area(core.screen,"Reveal",(CampaignCanvas.Width-480*FirstEpisodePart.EpisodeScale)/2,0,480,320);
            scene.localScale=new Vector3(FirstEpisodePart.EpisodeScale,FirstEpisodePart.EpisodeScale,1);
            core.GameWindowsPart.WindowArt(scene,"HeroStand_"+(page.Premium?"leg":theme),189,184,101,48);
            var effects=core.GameWindowsPart.WindowArt(scene,"HeroRevealStart",48,-13,384,256);
            var figure=core.BattleFigureAnimation.Figure(scene,page.UnitId,0,false,240,204,100,0);
            if(figure!=null) core.BattleFigureAnimation.windowFigures.Add(figure);
            else UiWidgets.Picture(scene,"HeroPortrait",189,98,102,103,page.Portrait,true);
            core.FirstEpisodePart.EpisodeModalText(scene,"Title","Новый герой:",120,5,240,20,16);
            core.FirstEpisodePart.EpisodeModalText(scene,"HeroName",page.HeroName,120,30,240,15,12);
            DrawRevealStars(scene,page.ToStars,179,50,22,25);
            core.GameWindowsPart.WindowArt(scene,"Price",124,237,232,27);
            var skills=page.RevealSkills??Array.Empty<HeroSkillLink>();
            float first=240-(skills.Length*30-5)/2f;
            for(int i=0;i<skills.Length;i++)
            {
                float x=first+30*i;
                var mask=core.FirstEpisodePart.EpisodeArt(scene,"ItemMask",x,239,25,22);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                UiWidgets.Picture(mask.rectTransform,"SkillIcon"+skills[i].SkillId,0,0,25,22,skills[i].Icon,true);
                core.FirstEpisodePart.EpisodeArt(scene,"ItemFrame",x,239,25,22);
            }
            core.GameWindowsPart.WindowButton(scene,"HeroSheetClose","OK","Green",198,272,90,28,()=>HeroSheetClosed?.Invoke());
            float right=240+width/(2*FirstEpisodePart.EpisodeScale);
            var close=core.FirstEpisodePart.EpisodeArt(scene,"CloseButton",right-30,5,25,26);
            core.FirstEpisodePart.EpisodeArt(scene,"Cross",right-25,9,15,16);
            core.FirstEpisodePart.EpisodeClick(scene,"Back",right-30,5,25,26,()=>HeroSheetClosed?.Invoke(),face:close);
            PlaySummonRings(effects, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask PlaySummonRings(RawImage effect, CancellationToken cancel)
        {
            const float startDuration=1.1667f,loopDuration=3.3333f;
            float start=Time.unscaledTime;
            Texture2D loop=null;
            while(effect && effect.isActiveAndEnabled)
            {
                float age=Time.unscaledTime-start;
                float phase;
                if(age<startDuration) phase=age/startDuration;
                else
                {
                    if(!loop) { loop=core.Art("Windows/HeroRevealLoop"); effect.texture=loop; }
                    phase=Mathf.Repeat((age-startDuration)/loopDuration,1);
                }
                int frame=Mathf.Clamp((int)(16*phase),0,15);
                effect.uvRect=new Rect(frame%4*.25f,(3-frame/4)*.25f,.25f,.25f);
                await Frames.Next(cancel);
            }
        }

        public void DismissSummonCelebration()
        {
            if(!core.screen || core.screen.name!="SummonedHero") return;
            // A ready hero can be recruited directly in the roster. Remove the
            // full-screen reveal before opening their first detail window over it.
            var previous=GameWindowsPart.OriginOf(core.screen);
            if(!previous) return;
            previous.SetParent(core.canvasRect,false);
            core.screen.gameObject.SetActive(false);
            global::UnityEngine.Object.Destroy(core.screen.gameObject);
            core.screen=previous;
            core.screenType=previous.name;
            core.FitScreen();
        }

        public void ShowStoneSources(string hero,Texture2D portrait,int classType,long count,int required,string origin,StoneSourceRow[] rows)
        {
            bool compact=classType>=2 && rows.Length==0;
            float h=compact?129:234;
            var panel=core.GameWindowsPart.OpenGameWindow("StoneSources",compact?"HeroStoneSourcesShort":"HeroStoneSources",370,h,
                ()=>core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel,"Heading","Где взять кванты героя",32,2,306,25,15);
            var title=UiWidgets.Area(panel,"StoneHero",15,35,340,43);
            UiWidgets.Picture(title,"Portrait",3,3,36,36,portrait,true);
            core.FirstEpisodePart.EpisodeArt(title,"HeroFrame",2,2,39,39);
            core.GameWindowsPart.WindowArt(title,"Price",61,13,116,16);
            if(required>0)
                UiWidgets.Box(title,"Filled",63,16,Mathf.Clamp01((float)count/required)*112,10,new Color32(247,112,0,255));
            core.GameWindowsPart.WindowArt(title,classType==3?"HeroSourceUnique":classType==2?"HeroSourceLegend":"HeroSourceNormal",49,10,21,21);
            core.FirstEpisodePart.EpisodeModalText(title,"Quantity",required>0 ? count+" / "+required : count.ToString(),68,13,110,16,10);
            core.FirstEpisodePart.EpisodeModalText(title,"Name",hero,184,2,154,19,12,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(title,"Balance","В рюкзаке: "+count,184,21,154,18,10,TextAnchor.MiddleLeft);
            float top=string.IsNullOrEmpty(origin)?0:29;
            var list=core.UiWidgets.Scroll(panel,"QuestSources",20,87,330,h-104,top+rows.Length*33);
            if(top>0) core.FirstEpisodePart.EpisodeModalText(list.content,"Origin",origin,1,0,327,27,11,TextAnchor.MiddleLeft);
            if(top==0 && rows.Length==0)
                core.FirstEpisodePart.EpisodeModalText(list.content,"NoSource","Источник квантов этого героя пока не установлен.",2,0,325,23,11,TextAnchor.MiddleLeft);
            for(int i=0;i<rows.Length;i++)
            {
                var entry=rows[i];
                var row=UiWidgets.Area(list.content,"Source"+entry.QuestId,1,top+33*i,328,32);
                float x=entry.Claimable||entry.StageId!=0 ? 31 : 3;
                if(entry.Claimable)
                    core.GameWindowsPart.WindowButton(row,"StoneClaim"+entry.QuestId,"+","Green",0,1,26,26,()=>StoneQuestClaim?.Invoke(entry.QuestId));
                else if(entry.StageId!=0)
                {
                    var face=core.GameWindowsPart.WindowArt(row,"HeroSourceForward",0,1,25,26);
                    core.FirstEpisodePart.EpisodeClick(row,"StoneStage"+entry.StageId,0,1,25,26,()=>StoneStageRequested?.Invoke(entry.StageId),face:face);
                }
                core.FirstEpisodePart.EpisodeModalText(row,"Title",entry.Title,x,0,265-x,15,11,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(row,"Detail",entry.Detail,x,15,265-x,14,9,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(row,"Amount",entry.Claimed?"Получено":"+"+entry.Count,265,3,62,23,10,TextAnchor.MiddleRight,CampaignCanvas.Gold);
            }
        }
    }
}
