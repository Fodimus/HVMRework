using System;
using System.Collections;
using BattleArena.Collection;
using UnityEngine.UI;
using UnityEngine;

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

    public sealed partial class CampaignView
    {
        public event Action HeroSheetRequested,HeroSheetClosed,StoneSourcesRequested;
        public event Action<int> StoneQuestClaim,StoneStageRequested;

        void HeroBackdrop(string screenName,string title,string profile,string background="Interface/SquadHall")
        {
            if (HasWindow("CollectionHero")) OpenOverScreen(screenName);
            else Open(screenName);
            Picture(screen,"Hall",0,0,Width,Height,Art(background),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(10,18,27,175));
            TopBar(title,profile,true);
        }

        public void ShowHeroSheet(HeroSheetPage page)
        {
            if (page.NewHero) ShowSummonCelebration(page);
            else ShowHeroParameters(page,false);
        }

        void HeroParameterLine(RectTransform parent,string name,HeroParameterValue value,float x,float y,float w,float h,int size=10)
        {
            string text=value.Label+":  <color=#0fe7ff>"+value.Base+"</color>";
            if(value.Bonus!=0) text+=" <color=#29ff4d>"+value.Bonus.ToString("+0;-0")+"</color>";
            EpisodeModalText(parent,name,text,x,y,w,h,size,TextAnchor.MiddleLeft).supportRichText=true;
        }

        void ShowHeroParameters(HeroSheetPage page,bool recovery)
        {
            var panel=OpenGameWindow("HeroSheet",page.Evolved ? "HeroEvolutionResult" : "HeroParameters",326,244,
                ()=>HeroSheetClosed?.Invoke());
            if (page.Evolved)
            {
                EpisodeModalText(panel,"Title",page.Title,44,7,104,27,16,TextAnchor.MiddleRight);
                DrawRevealStars(panel,page.ToStars,149,13,18,20);
            }
            else EpisodeModalText(panel,"Title",page.Title,31,1,264,28,16);
            float offset=page.Evolved ? 10 : 0;
            var identity=Area(panel,"Identity",6,34+offset,314,60);
            EpisodePortraitCell(identity,new EpisodePortrait {Id=page.UnitId,Level=page.Level,
                Stars=page.Evolved ? page.ToStars : page.FromStars,Image=page.Portrait},7,6,46);
            EpisodeModalText(identity,"HeroName",page.HeroName,60,3,244,20,16,TextAnchor.MiddleLeft);
            EpisodeModalText(identity,"Power","Мощь: <color=#00d7fa>"+page.Power+"</color>",65,28,77,24,11,TextAnchor.MiddleRight).supportRichText=true;
            WindowArt(identity,"HeroPower",144,33,11,13);
            EpisodeModalText(identity,"Health","Здоровье: <color=#00d7fa>"+page.HeaderHealth+"</color>",170,28,110,24,11).supportRichText=true;
            var scroll=Scroll(panel,"AttributeList",8,104+offset,301,90-offset,110);
            scroll.content.name="Attributes";
            float y=0;
            if(!recovery && !page.Evolved)
            {
                EpisodeModalText(scroll.content,"SummaryHeading","Основные параметры",0,y,300,20,11);
                y+=20;
                for(int i=0;i<page.Primary.Length;i++)
                    HeroParameterLine(scroll.content,"Current"+i,page.Primary[i],6+151*(i%2),y+14*(i/2),144,14);
                y+=76;
            }
            var stats=recovery ? page.RecoveryStats : page.Stats;
            bool compare=page.FromStars!=page.ToStars;
            EpisodeModalText(scroll.content,"Comparison",recovery ? "Восстановление" : page.Preview ? "Следующая эволюция" : "Характеристики",
                5,y,177,19,11,TextAnchor.MiddleLeft);
            if(compare) EpisodeModalText(scroll.content,"OldStars",page.FromStars+" ★",180,y,53,19,11,TextAnchor.MiddleRight);
            EpisodeModalText(scroll.content,"NewStars",page.ToStars+" ★",237,y,59,19,11,TextAnchor.MiddleRight,Gold);
            y+=20;
            for(int i=0;i<stats.Length;i++)
            {
                var data=stats[i];
                var row=Area(scroll.content,(recovery?"ResourceStat":"Stat")+i,5,y,290,16);
                EpisodeModalText(row,"Name",data.Name,0,0,173,16,10,TextAnchor.MiddleLeft);
                if(compare) EpisodeModalText(row,"Before",data.Before,176,0,52,16,11,TextAnchor.MiddleRight,EpisodeIce);
                EpisodeModalText(row,"After",data.After,229,0,62,16,11,TextAnchor.MiddleRight,
                    compare && data.Before!=data.After ? Color.green : EpisodeIce);
                y+=16;
            }
            EpisodeModalText(scroll.content,"GrowthTitle","Прирост за уровень героя",4,y,290,19,11,TextAnchor.MiddleLeft);
            y+=19;
            foreach(var data in page.Growth)
            {
                EpisodeModalText(scroll.content,"Growth"+data.Name,data.Name+"    "+(compare ? data.Before+"  →  " : "")+data.After,
                    5,y,290,15,10,TextAnchor.MiddleLeft);
                y+=15;
            }
            if(!string.IsNullOrEmpty(page.PetBond))
            {
                EpisodeModalText(scroll.content,"PetBond",page.PetBond,5,y,290,20,10,TextAnchor.MiddleLeft,Gold);
                y+=20;
            }
            if(!string.IsNullOrEmpty(page.Payment))
            {
                EpisodeModalText(scroll.content,"Payment",page.Payment,5,y,290,20,10,TextAnchor.MiddleLeft);
                y+=20;
            }
            scroll.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,y+3);
            var thumb=WindowArt(panel,"HeroListThumb",312,105+offset,6,32);
            scroll.onValueChanged.AddListener(value=>
                thumb.rectTransform.anchoredPosition=new Vector2(312,-(105+offset+(56-offset)*(1-value.y))));
            scroll.verticalNormalizedPosition=1;
            WindowButton(panel,"HeroSheetClose","OK","Green",103,208,120,28,()=>HeroSheetClosed?.Invoke());
            // Supplemental pages keep the complete combat breakdown available from the same dialog.
            WindowButton(panel,recovery?"StatsGeneral":"StatsRecovery",recovery?"Основные":"Восстановление","Blue",
                232,213,82,18,()=>ShowHeroParameters(page,!recovery));
        }

        void DrawRevealStars(RectTransform parent,int total,float x,float y,float size,float step)
        {
            int visible=VisibleEpisodeStars(total);
            for(int i=0;i<5;i++)
            {
                float starW=size*16/22f,starH=size*15/22f;
                float left=x+i*step+(size-starW)/2,top=y+(size-starH)/2;
                if(i<visible && total>5) EpisodeArt(parent,EpisodeStarArt(total,"SmallStar"),left,top,starW,starH);
                else WindowArt(parent,i<visible?"HeroStarFilled":"HeroStarOutline",left,top,starW,starH);
            }
        }

        void ShowSummonCelebration(HeroSheetPage page)
        {
            OpenOverScreen("SummonedHero");
            float width=EpisodeViewportWidth;
            string theme=HeroStageTheme(page.UnitId);
            var back=Picture(screen,"SummonBackdrop",(Width-width)/2,0,width,Height,Art("Windows/hero_bg_"+theme),true);
            back.raycastTarget=true;
            var scene=Area(screen,"Reveal",(Width-480*EpisodeScale)/2,0,480,320);
            scene.localScale=new Vector3(EpisodeScale,EpisodeScale,1);
            WindowArt(scene,"HeroStand_"+(page.Premium?"leg":theme),189,184,101,48);
            var effects=WindowArt(scene,"HeroRevealStart",48,-13,384,256);
            var figure=Figure(scene,page.UnitId,0,false,240,204,100,0);
            if(figure!=null) windowFigures.Add(figure);
            else Picture(scene,"HeroPortrait",189,98,102,103,page.Portrait,true);
            EpisodeModalText(scene,"Title","Новый герой:",120,5,240,20,16);
            EpisodeModalText(scene,"HeroName",page.HeroName,120,30,240,15,12);
            DrawRevealStars(scene,page.ToStars,179,50,22,25);
            WindowArt(scene,"Price",124,237,232,27);
            var skills=page.RevealSkills??Array.Empty<HeroSkillLink>();
            float first=240-(skills.Length*30-5)/2f;
            for(int i=0;i<skills.Length;i++)
            {
                float x=first+30*i;
                var mask=EpisodeArt(scene,"ItemMask",x,239,25,22);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                Picture(mask.rectTransform,"SkillIcon"+skills[i].SkillId,0,0,25,22,skills[i].Icon,true);
                EpisodeArt(scene,"ItemFrame",x,239,25,22);
            }
            WindowButton(scene,"HeroSheetClose","OK","Green",198,272,90,28,()=>HeroSheetClosed?.Invoke());
            float right=240+width/(2*EpisodeScale);
            var close=EpisodeArt(scene,"CloseButton",right-30,5,25,26);
            EpisodeArt(scene,"Cross",right-25,9,15,16);
            EpisodeClick(scene,"Back",right-30,5,25,26,()=>HeroSheetClosed?.Invoke(),face:close);
            StartCoroutine(PlaySummonRings(effects));
        }

        IEnumerator PlaySummonRings(RawImage effect)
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
                    if(!loop) { loop=Art("Windows/HeroRevealLoop"); effect.texture=loop; }
                    phase=Mathf.Repeat((age-startDuration)/loopDuration,1);
                }
                int frame=Mathf.Clamp((int)(16*phase),0,15);
                effect.uvRect=new Rect(frame%4*.25f,(3-frame/4)*.25f,.25f,.25f);
                yield return null;
            }
        }

        public void DismissSummonCelebration()
        {
            if(!screen || screen.name!="SummonedHero") return;
            // A ready hero can be recruited directly in the roster. Remove the
            // full-screen reveal before opening their first detail window over it.
            var previous=OriginOf(screen);
            if(!previous) return;
            previous.SetParent(canvasRect,false);
            screen.gameObject.SetActive(false);
            Destroy(screen.gameObject);
            screen=previous;
            screenType=previous.name;
            FitScreen();
        }

        public void ShowStoneSources(string hero,Texture2D portrait,int classType,long count,int required,string origin,StoneSourceRow[] rows)
        {
            bool compact=classType>=2 && rows.Length==0;
            float h=compact?129:234;
            var panel=OpenGameWindow("StoneSources",compact?"HeroStoneSourcesShort":"HeroStoneSources",370,h,
                ()=>BackRequested?.Invoke());
            EpisodeModalText(panel,"Heading","Где взять кванты героя",32,2,306,25,15);
            var title=Area(panel,"StoneHero",15,35,340,43);
            Picture(title,"Portrait",3,3,36,36,portrait,true);
            EpisodeArt(title,"HeroFrame",2,2,39,39);
            WindowArt(title,"Price",61,13,116,16);
            if(required>0)
                Box(title,"Filled",63,16,Mathf.Clamp01((float)count/required)*112,10,new Color32(247,112,0,255));
            WindowArt(title,classType==3?"HeroSourceUnique":classType==2?"HeroSourceLegend":"HeroSourceNormal",49,10,21,21);
            EpisodeModalText(title,"Quantity",required>0 ? count+" / "+required : count.ToString(),68,13,110,16,10);
            EpisodeModalText(title,"Name",hero,184,2,154,19,12,TextAnchor.MiddleLeft);
            EpisodeModalText(title,"Balance","В рюкзаке: "+count,184,21,154,18,10,TextAnchor.MiddleLeft);
            float top=string.IsNullOrEmpty(origin)?0:29;
            var list=Scroll(panel,"QuestSources",20,87,330,h-104,top+rows.Length*33);
            if(top>0) EpisodeModalText(list.content,"Origin",origin,1,0,327,27,11,TextAnchor.MiddleLeft);
            if(top==0 && rows.Length==0)
                EpisodeModalText(list.content,"NoSource","Источник квантов этого героя пока не установлен.",2,0,325,23,11,TextAnchor.MiddleLeft);
            for(int i=0;i<rows.Length;i++)
            {
                var entry=rows[i];
                var row=Area(list.content,"Source"+entry.QuestId,1,top+33*i,328,32);
                float x=entry.Claimable||entry.StageId!=0 ? 31 : 3;
                if(entry.Claimable)
                    WindowButton(row,"StoneClaim"+entry.QuestId,"+","Green",0,1,26,26,()=>StoneQuestClaim?.Invoke(entry.QuestId));
                else if(entry.StageId!=0)
                {
                    var face=WindowArt(row,"HeroSourceForward",0,1,25,26);
                    EpisodeClick(row,"StoneStage"+entry.StageId,0,1,25,26,()=>StoneStageRequested?.Invoke(entry.StageId),face:face);
                }
                EpisodeModalText(row,"Title",entry.Title,x,0,265-x,15,11,TextAnchor.MiddleLeft);
                EpisodeModalText(row,"Detail",entry.Detail,x,15,265-x,14,9,TextAnchor.MiddleLeft);
                EpisodeModalText(row,"Amount",entry.Claimed?"Получено":"+"+entry.Count,265,3,62,23,10,TextAnchor.MiddleRight,Gold);
            }
        }
    }
}
