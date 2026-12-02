using System;
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    public sealed class EpisodePortrait
    {
        public int Id, Level, Stars, Role;
        public bool Boss, Opponent, Hired;
        public float Experience;
        public string Name, Tag;
        public Texture2D Image;
    }

    public sealed class EpisodeTrophy
    {
        public string Name, Description;
        public long Count, Owned;
        public bool Scroll;
        public Texture2D Image;
        public Campaign.StageTrophyDetails Preview;
    }

    internal sealed class FirstEpisodePart
    {

        readonly CampaignView core;
        internal FirstEpisodePart(CampaignView core) => this.core = core;
        internal const float EpisodeScale = CampaignView.Height / 320f;
        internal RectTransform episodeBackground, episodeTooltip;
        internal ScrollRect episodeHeroScroll;
        internal int episodeHeroFilter;
        internal static readonly Color EpisodeIce = new Color32(0,215,250,255);

        internal float EpisodeViewportWidth => Mathf.Max(CampaignView.Width,core.canvasRect.rect.width/Mathf.Max(.001f,core.screen.localScale.x));

        internal RectTransform EpisodeDialog(string type,string frame,float w,float h,bool guided)
        {
            // The original dialogs leave the chapter (or last battlefield) visible behind the modal.
            var behind = episodeBackground && episodeBackground.parent == core.screen ? episodeBackground : core.screen;
            float previousScale=behind ? behind.lossyScale.x : 1;
            if (behind)
            {
                if (behind == core.screen) core.screen = null;
                else behind.SetParent(core.canvasRect,false);
            }
            core.Open(type);
            if (behind)
            {
                if(type=="Result" && behind.name=="Battle")
                    foreach(Transform layer in behind)
                        if(layer.name!="Battlefield" && layer.name!="BattleHeader") layer.gameObject.SetActive(false);
                var chapterList=behind.Find("OpeningIslands/RegionPanel");
                var chapterGuide=behind.Find("OpeningIslands/RegionGuide");
                if(chapterList) chapterList.gameObject.SetActive(type=="Squad" && !guided);
                if(chapterGuide) chapterGuide.gameObject.SetActive(false);
                behind.SetParent(core.screen,false);
                behind.localScale=Vector3.one*(previousScale/Mathf.Max(.001f,core.screen.lossyScale.x));
                var group=behind.GetComponent<CanvasGroup>() ?? behind.gameObject.AddComponent<CanvasGroup>();
                group.blocksRaycasts=false;
                group.interactable=false;
            }
            episodeBackground=behind;
            float display=EpisodeViewportWidth;
            // The guided dialog dims both the previous screen and the area outside its focused control.
            CampaignView.Box(core.screen,"ModalShade",(CampaignView.Width-display)/2,0,display,CampaignView.Height,new Color(0,0,0,guided?.945f:.82f)).raycastTarget=true;
            var panel=CampaignView.Area(core.screen,"EpisodeDialog",(CampaignView.Width-w*EpisodeScale)/2,(CampaignView.Height-h*EpisodeScale)/2,w,h);
            panel.localScale=new Vector3(EpisodeScale,EpisodeScale,1);
            panel.gameObject.AddComponent<RectMask2D>();
            EpisodeArt(panel,frame,0,0,w,h);
            return panel;
        }

        internal RawImage EpisodeArt(RectTransform p,string key,float x,float y,float w,float h)
            => CampaignView.Picture(p,key,x,y,w,h,core.Art("FirstEpisode/"+key));

        internal Text EpisodeModalText(RectTransform p,string name,string value,float x,float y,float w,float h,int size,
            TextAnchor align=TextAnchor.MiddleCenter,Color? color=null)
        {
            const float proportion=.86f;
            var label=core.Label(p,name,value,x,y,w*3/proportion,h*3,size*3,color??Color.white,align,true);
            label.rectTransform.localScale=new Vector3(proportion/3f,1f/3f,1f);
            label.resizeTextMinSize=Math.Max(12,(int)(size*2.0f));
            var edge=label.gameObject.AddComponent<Outline>();
            edge.effectColor=new Color(.025f,.05f,.07f,.95f);
            edge.effectDistance=new Vector2(2,-2);
            return label;
        }

        internal Button EpisodeClick(RectTransform p,string id,float x,float y,float w,float h,Action click,bool enabled=true,Graphic face=null)
        {
            var button=CampaignView.ActionOn(CampaignView.Box(p,id,x,y,w,h,Color.clear),click,enabled);
            if(face) EpisodePressGraphic(button,face);
            return button;
        }

        internal static void EpisodePressGraphic(Button button,Graphic face)
        {
            var tint=button.colors;
            tint.disabledColor=tint.selectedColor=Color.white;
            tint.pressedColor=new Color(.70f,.72f,.70f);
            tint.fadeDuration=.06f;
            button.colors=tint;
            button.targetGraphic=face;
        }

        internal void EpisodeClose(RectTransform p,float x,Action close,bool guided=false)
        {
            EpisodeArt(p,guided?"GrayClose":"CloseButton",x,4,25,26);
            EpisodeArt(p,"Cross",x+5,9,15,15);
            EpisodeClick(p,"Close",x,4,25,26,close);
        }

        internal 
        static int VisibleEpisodeStars(int total)
        {
            int stars=Mathf.Clamp(total,0,15);
            return stars==0 ? 0 : 1+(stars-1)%5;
        }

        internal 
        static string EpisodeStarArt(int total,string firstBand) =>
            total>10 ? "TierThreeStar" : total>5 ? "TierTwoStar" : firstBand;

        internal RawImage EpisodePortraitCell(RectTransform p,EpisodePortrait hero,float x,float y,float size)
        {
            var portrait=CampaignView.Picture(p,"Portrait"+hero.Id,x,y,size,size,hero.Image,true);
            EpisodeArt(p,"HeroFrame",x-1,y-1,size+2,size+2);
            int visible=VisibleEpisodeStars(hero.Stars);
            string starArt=EpisodeStarArt(hero.Stars,"SmallStar");
            float star=size*.23f, step=Mathf.Min(star,(size-star)/4f);
            for (int i=0;i<visible;i++)
                EpisodeArt(p,starArt,x+(size-star-(visible-1)*step)*.5f+step*i,y+size-star*.68f,star,star);
            float badge=size*(hero.Opponent ? .40f : .30f);
            EpisodeArt(p,"LevelStar",x-badge*.45f,y+size-badge*.75f,badge,badge);
            EpisodeModalText(p,"Level",hero.Level.ToString(),x-badge*.45f,y+size-badge*.77f,badge,badge,
                Math.Max(5,(int)(badge*.65f)));
            if(hero.Hired) EpisodeArt(p,"Coin",x+size*.74f,y-size*.016f,size*.29f,size*.29f).name="HireCoin";
            if(hero.Boss) EpisodeModalText(p,"Boss","BOSS",x-2,y-8,size+4,14,12,TextAnchor.MiddleCenter,CampaignView.Gold);
            return portrait;
        }

        internal void EpisodeTip(RectTransform p,string caption,float x,float y,float w=181,float h=89,bool side=false)
        {
            EpisodeArt(p,side?"SideHint":"Hint",x,y,w,h);
            EpisodeModalText(p,"TutorialCaption",caption,x+8,y+4,w-16,h-14,11);
        }

        internal void EpisodeFocus(RectTransform p,Rect focus,float w,float h)
        {
            var shade=new Color(0,0,0,.69f);
            var spot=new Rect(focus.x-focus.width*.46f,focus.y-focus.height*.46f,focus.width*1.92f,focus.height*1.92f);
            spot.xMin=Mathf.Max(0,spot.xMin); spot.yMin=Mathf.Max(0,spot.yMin);
            spot.xMax=Mathf.Min(w,spot.xMax); spot.yMax=Mathf.Min(h,spot.yMax);
            focus=spot;
            CampaignView.Box(p,"ShadeTop",0,0,w,focus.y,shade);
            CampaignView.Box(p,"ShadeLeft",0,focus.y,focus.x,focus.height,shade);
            CampaignView.Box(p,"ShadeRight",focus.xMax,focus.y,w-focus.xMax,focus.height,shade);
            CampaignView.Box(p,"ShadeBottom",0,focus.yMax,w,h-focus.yMax,shade);
            var soft=EpisodeArt(p,"TutorialSpot",focus.x,focus.y,focus.width,focus.height);
            soft.color=new Color(1,1,1,shade.a);
        }

        internal RectTransform EpisodeLootArt(RectTransform p,EpisodeTrophy loot,int index,float x,float y,float size)
        {
            float height=size*46f/51;
            var mask=EpisodeArt(p,"ItemMask",x,y,size,height);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
            CampaignView.Picture(mask.rectTransform,"LootIcon"+index,0,0,size,height,loot.Image,true);
            EpisodeArt(p,"ItemFrame",x,y,size,height);
            if(loot.Scroll) EpisodeArt(p,"ScrollType",x+2,y+3,size*.34f,size*.34f);
            if(loot.Count>1) EpisodeModalText(p,"LootCount",loot.Count.ToString(),x+size*.5f,y+size*.66f,size*.5f,size*.32f,10,TextAnchor.MiddleRight);
            return mask.rectTransform;
        }

        internal void EpisodeLoot(RectTransform p,EpisodeTrophy loot,int index,float x,float y,float size,bool describe=false)
        {
            EpisodeLootArt(p,loot,index,x,y,size);
            EpisodeClick(p,"Loot"+index,x,y,size,size,()=>
            {
                if(episodeTooltip) global::UnityEngine.Object.Destroy(episodeTooltip.gameObject);
                bool description=describe && !string.IsNullOrWhiteSpace(loot.Description);
                float width=description?177:144, tipHeight=description?76:51;
                episodeTooltip=CampaignView.Area(p,"LootDetails",Mathf.Clamp(x+(size-width)/2,5,p.rect.width-width-5),
                    Math.Max(3,y-tipHeight),width,tipHeight);
                // Put the tooltip above sibling trophies as well as its triggering icon.
                if(p.name.StartsWith("Trophy",StringComparison.Ordinal)) p.SetAsLastSibling();
                EpisodeArt(episodeTooltip,"Hint",0,0,width,tipHeight);
                EpisodeModalText(episodeTooltip,"ItemName",loot.Name,7,3,width-14,21,11);
                EpisodeModalText(episodeTooltip,"Owned","В наличии: "+loot.Owned,6,22,width-12,17,10);
                if(description) EpisodeModalText(episodeTooltip,"ItemDescription",loot.Description,8,38,width-16,29,10);
                EpisodeClick(episodeTooltip,"DismissTooltip",0,0,width,tipHeight,()=>global::UnityEngine.Object.Destroy(episodeTooltip.gameObject));
            });
        }

        public void ShowEpisodeCard(string title,int chapterId,string chapter,int difficulty,int availableEnergy,int maximumEnergy,int cost,int stars,
            EpisodePortrait[] enemies,EpisodeTrophy[] drops,bool tutorial,bool canAuto,string autoReason,
            Action choose,Action auto,Action close)
        {
            var p=EpisodeDialog("Squad",stars==3?"RaidStageWindow":"EpisodeWindow",stars==3?359:360,312,tutorial);
            EpisodeModalText(p,"Energy",availableEnergy+"/"+maximumEnergy,12,5,43,22,11,TextAnchor.MiddleRight);
            EpisodeArt(p,"Energy",55,7,15,17);
            EpisodeModalText(p,"Heading",title,80,2,231,25,15);
            EpisodeClose(p,330,close,tutorial);
            EpisodeModalText(p,"ChapterLabel","Глава "+chapterId+":",18,46,70,15,11,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"Chapter",chapter,93,46,219,15,11,TextAnchor.MiddleLeft,EpisodeIce);
            EpisodeModalText(p,"DifficultyLabel","Сложность:",18,61,75,15,11,TextAnchor.MiddleLeft);
            string mode=difficulty==3 ? "Эксперт" : difficulty==2 ? "Трудный" : "Норма";
            EpisodeModalText(p,"Difficulty",mode,93,61,72,15,11,TextAnchor.MiddleLeft,EpisodeIce);
            EpisodeModalText(p,"CostLabel","Стоимость:",178,61,74,15,11,TextAnchor.MiddleLeft);
            EpisodeModalText(p,"Cost",cost.ToString(),248,61,14,15,11,TextAnchor.MiddleRight,EpisodeIce);
            EpisodeArt(p,"Energy",262,63,15,15);
            EpisodeModalText(p,"StarsLabel","Результат:",18,76,72,15,11,TextAnchor.MiddleLeft);
            for(int i=0;i<3;i++) EpisodeArt(p,i<stars?"BigStar":"EmptyStar",94+20*i,78,14,14);
            EpisodeModalText(p,"EnemiesLabel","Противники:",18,111,130,16,11,TextAnchor.MiddleLeft);
            float x=25;
            foreach(var e in enemies)
            {
                float size=e.Boss?45:35;
                var portrait=EpisodePortraitCell(p,e,x,167-size,size);
                EpisodeClick(p,"InspectEnemy"+e.Id,x,167-size,size,size,()=>core.MissionHintsPart.ShowMissionHint(p,portrait.rectTransform,e.Name,null),!tutorial,portrait);
                x+=size+12;
            }
            EpisodeModalText(p,"TrophyLabel","Трофеи:",18,186,120,15,11,TextAnchor.MiddleLeft);
            for(int i=0;i<drops.Length;i++)
                core.MissionHintsPart.MissionLootButton(p,p,drops[i],i,"Loot"+i,19+54*i,200,51,!tutorial);
            if(stars==3) core.CampaignRaidView.DrawRaidButtons(p, difficulty, availableEnergy, cost, canAuto, autoReason, auto);
            else
            {
                EpisodeModalText(p,"AutoLabel","Соберите",19,269,61,22,10,TextAnchor.MiddleRight);
                for(int i=0;i<3;i++) EpisodeArt(p,"BigStar",81+i*16,273,14,14);
                EpisodeModalText(p,"AutoCondition","чтобы открыть автобой.",129,269,128,22,10,TextAnchor.MiddleLeft);
                EpisodeClick(p,"StageAutoHelp",14,267,247,26,()=>core.CampaignRaidView.RaidHelp(p,"Автобои доступны для эпизодов пройденых на ★★★, в автобое сражение происходит мгновенно победой вашего отряда."));
            }
            var chooseFace=EpisodeArt(p,"FightButton",267,260,80,40);
            EpisodeArt(p,"Blades",295,270,25,21);
            EpisodeClick(p,"EpisodeSelectSquad",267,260,80,40,choose,face:chooseFace);
            if(tutorial)
            {
                EpisodeFocus(p,new Rect(267,260,80,40),360,312);
                var hand=EpisodeArt(p,"TutorialHand",300,262,31,35);
                hand.rectTransform.localEulerAngles=new Vector3(0,0,45);
            }
        }

        public void ShowEpisodeSquad(EpisodePortrait[] roster,int[] chosen,int filter,int required,
            string power,bool canEnter,Action<int> toggle,Action<int> filterChanged,Action fight,Action back,Action close,FighterCard[] opponents=null,SquadPetSlot pet=null,
            Action hire=null,bool canHire=false,int? availableSlots=null)
        {
            float previousScroll = episodeHeroScroll && episodeHeroScroll.gameObject.activeInHierarchy && episodeHeroFilter==filter
                ? episodeHeroScroll.verticalNormalizedPosition : 1;
            var p=EpisodeDialog("Squad","SquadWindow",480,320,required>=0);
            EpisodeArt(p,required<0?"BlueButton":"GrayBack",6,4,25,26);
            EpisodeArt(p,"BackArrow",11,9,15,15);
            EpisodeClick(p,"Back",6,4,25,26,back,required<0);
            EpisodeClose(p,449,close,required>=0);
            EpisodeModalText(p,"Heading","Настройте отряд",86,2,363,25,15);
            string[] tabs={"Все","Танки","Убийцы","Спец-сты","Целители"};
            string[] icons={"All","Tank","Assassin","Specialist","Healer"};
            int[] roles={0,2,4,3,5};
            for(int i=0;i<tabs.Length;i++)
            {
                int role=roles[i];
                float y=39+30*i;
                EpisodeArt(p,role==filter?"SelectedTab":"Tab",6,y,87,27);
                EpisodeArt(p,icons[i],16,y+5,19,18);
                EpisodeModalText(p,"FilterLabel",tabs[i],37,y+1,52,25,11,TextAnchor.MiddleRight);
                EpisodeClick(p,"Role"+role,6,y,87,27,()=>filterChanged(role),required<0);
            }
            EpisodeArt(p,"Power",9,240,13,17);
            var powerText=EpisodeModalText(p,"PowerValue",power,23,238,62,20,11,TextAnchor.MiddleLeft,
                availableSlots.HasValue?Color.white:CampaignView.Gold);
            int percentAt=power.IndexOf(" (",StringComparison.Ordinal);
            if(availableSlots.HasValue && percentAt>=0 && power.EndsWith("%)",StringComparison.Ordinal) &&
                int.TryParse(power.Substring(percentAt+2,power.Length-percentAt-4),out int percent))
            {
                float amount=Mathf.Clamp01(percent/100f);
                var tint=new Color(Mathf.Min(1,2*(1-amount)),Mathf.Min(1,2*amount),0);
                powerText.supportRichText=true;
                powerText.text=power.Substring(0,percentAt+1)+"<color=#"+ColorUtility.ToHtmlStringRGB(tint)+">"+
                    power.Substring(percentAt+1)+"</color>";
            }
            if (hire!=null) core.CampaignHireView.DrawCampaignHireButton(p,hire,canHire);
            core.CampaignSquadPetsView.DrawSquadPetSlot(p,pet,required<0);
            var available=roster.Where(h=>filter==0||h.Role==filter).ToArray();
            Rect focus=new Rect(385,262,83,45);
            int listTop=opponents==null?32:77;
            if(opponents!=null)
            {
                EpisodeModalText(p,"Opponents","Противники",104,38,170,32,12,TextAnchor.MiddleLeft,CampaignView.Gold);
                for(int i=0;i<opponents.Length;i++) {
                    float x=283+34*i;
                    CampaignView.Picture(p,"Opponent"+i,x,37,31,31,opponents[i].Portrait,true);
                    EpisodeArt(p,"HeroFrame",x-1,36,33,33);
                }
            }
            var area=core.Scroll(p,"Heroes",98,listTop,372,249-listTop,Math.Max(249-listTop,((available.Length+5)/6)*57));
            episodeHeroScroll=area;
            episodeHeroFilter=filter;
            for(int i=0;i<available.Length;i++)
            {
                var h=available[i];
                float x=14+(i%6)*60,y=7+(i/6)*57;
                var portrait=EpisodePortraitCell(area.content,h,x,y,42);
                if(chosen.Contains(h.Id))
                {
                    CampaignView.Box(area.content,"ChosenShade",x,y,42,42,new Color(0,0,0,.32f));
                    EpisodeArt(area.content,"Chosen",x+22,y+21,32,25);
                }
                EpisodeClick(area.content,"Hero"+h.Id,x-3,y-2,52,52,()=>toggle(h.Id),required<0||required==h.Id,portrait);
                if(h.Id==required) focus=new Rect(98+x-10,32+y-9,67,65);
            }
            area.verticalNormalizedPosition=previousScroll;
            int slots=availableSlots??Math.Min(5,Math.Max(3,chosen.Length));
            for(int i=0;i<slots;i++)
            {
                float x=109+i*54;
                if(i>=chosen.Length) { EpisodeArt(p,"Slot",x,264,44,44); continue; }
                var h=roster.First(a=>a.Id==chosen[i]);
                var portrait=EpisodePortraitCell(p,h,x,266,42);
                EpisodeClick(p,"RemoveHero"+h.Id,x,263,45,48,()=>toggle(h.Id),required<0,portrait);
            }
            var startFace=EpisodeArt(p,chosen.Length>0?"FightButton":"DisabledFight",387,266,80,41);
            EpisodeArt(p,"Blades",415,276,24,20);
            EpisodeClick(p,"StartBattle",387,266,80,41,fight,canEnter,startFace);
            if(required>=0)
            {
                EpisodeFocus(p,focus,480,320);
                if(required>0) EpisodeTip(p,"Выберите героев для боя",Mathf.Min(293,focus.xMax+16),30,181,89,true);
                else EpisodeTip(p,"Нажмите для продолжения",282,171);
                EpisodeArt(p,"TutorialHand",required>0?focus.xMax-9:439,required>0?focus.y:218,32,36);
            }
        }

        public void ShowEpisodeVictory(int stars,EpisodePortrait[] team,EpisodeTrophy[] items,
            int gold,int teamXp,int heroXp,int energy,bool tutorial,Action next,Action back=null)
        {
            var p=EpisodeDialog("Result","ResultWindow",480,320,tutorial);
            EpisodeArt(p,"VictoryBanner",42,-54,395,160);
            EpisodeModalText(p,"Heading","Победа",102,4,276,43,30,TextAnchor.MiddleCenter,new Color32(255,202,65,255));
            for(int i=0;i<3;i++) EpisodeArt(p,i<stars?"BigStar":"EmptyStar",175+i*45,i==1?37:39,40,40);
            for(int i=0;i<team.Length;i++)
            {
                float x=(480-team.Length*71)/2+i*71;
                EpisodePortraitCell(p,team[i],x+4,86,60);
                EpisodeArt(p,"ExperienceBar",x+3,154,62,13);
                // The original progress skin retains a rounded leading cap even at 0 XP.
                CampaignView.Box(p,"ExperienceFill",x+5,156,10+48*team[i].Experience,8,CampaignView.EnergyBlue);
                if(heroXp>0 && !team[i].Hired) EpisodeModalText(p,"HeroExperience","Опыт: +"+heroXp,x-2,167,72,14,10);
            }
            EpisodeModalText(p,"TrophyLabel","Трофеи:",80,189,320,16,12);
            float step=Mathf.Min(56,440f/Mathf.Max(1,items.Length));
            var reveals=new CanvasGroup[items.Length];
            for(int i=0;i<items.Length;i++)
            {
                var itemLayer=CampaignView.Area(p,"Trophy"+i,0,0,480,320);
                reveals[i]=itemLayer.gameObject.AddComponent<CanvasGroup>();
                reveals[i].alpha=0;
                EpisodeLoot(itemLayer,items[i],i,(480-items.Length*step)/2+i*step,210,Mathf.Min(51,step-2));
            }
            if(items.Length==0) EpisodeModalText(p,"NoLoot","Нет трофеев",80,215,320,39,12);
            float pos=20;
            var wallet=CampaignView.Area(p,"SettledRewards",0,0,480,320);
            if(gold>0){EpisodeModalText(wallet,"Gold","+"+gold,pos,280,54,25,12,TextAnchor.MiddleRight); EpisodeArt(wallet,"Coin",pos+56,284,18,18); pos+=85;}
            if(teamXp>0){EpisodeModalText(wallet,"TeamXP","+"+teamXp,pos,280,45,25,12,TextAnchor.MiddleRight); EpisodeArt(wallet,"Experience",pos+47,284,18,18); pos+=80;}
            if(energy>0){EpisodeModalText(wallet,"EnergyReturn","+"+energy,pos,280,40,25,12,TextAnchor.MiddleRight); EpisodeArt(wallet,"Energy",pos+43,284,18,18);}
            wallet.gameObject.SetActive(false);
            if(back!=null)
            {
                var closeFace=EpisodeArt(p,"CloseButton",449,4,25,26);
                EpisodeArt(p,"Cross",454,9,15,15);
                EpisodeClick(p,"Campaign",449,4,25,26,back,face:closeFace);
            }
            var face=EpisodeArt(p,"DisabledFight",347,279,118,28);
            EpisodeModalText(p,"NextLabel","Далее",347,279,118,28,10);
            var confirm=EpisodeClick(p,"Next",347,279,118,28,next,false,face);
            RevealEpisodeRewards(p,reveals,wallet,face,confirm,tutorial,step, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask RevealEpisodeRewards(RectTransform panel,CanvasGroup[] rewards,RectTransform wallet,
            RawImage face,Button confirm,bool tutorial,float step, CancellationToken cancel)
        {
            var flare=EpisodeArt(panel,"LootGlow",0,200,71,67);
            float start=Time.unscaledTime;
            float interval=.25f;
            while(panel && panel.gameObject.activeInHierarchy)
            {
                float age=Time.unscaledTime-start;
                for(int i=0;i<rewards.Length;i++)
                    rewards[i].alpha=Mathf.Clamp01((age-i*interval)/.19f);
                int active=Mathf.Clamp((int)(age/interval),0,Mathf.Max(0,rewards.Length-1));
                float opacity=Mathf.Clamp01(1-(age-active*interval)/.31f);
                flare.rectTransform.anchoredPosition=new Vector2((480-rewards.Length*step)/2f+active*step-10,-198);
                flare.color=new Color(1,1,1,rewards.Length==0 ? 0 : opacity);
                if(age>=Mathf.Max(.38f,rewards.Length*interval+.22f)) break;
                await Frames.Next(cancel);
            }
            if(!panel || !panel.gameObject.activeInHierarchy) return;
            global::UnityEngine.Object.Destroy(flare.gameObject);
            wallet.gameObject.SetActive(true);
            face.texture=core.Art("FirstEpisode/GoldButton");
            confirm.interactable=true;
            if(!tutorial) return;
            await Frames.Realtime(.85f, cancel);
            if(!panel || !panel.gameObject.activeInHierarchy) return;
            EpisodeFocus(panel,new Rect(347,279,118,28),480,320);
            EpisodeTip(panel,"Вы нашли новое снаряжение. Используйте его для экипировки героев.",306,191,172,85);
            EpisodeArt(panel,"TutorialHand",426,231,30,34);
        }

        public void ShowEpisodeEquipmentHint(Action equip,EpisodeTrophy[] earned=null,int gold=0)
        {
            // Anchor to the real chapter's Heroes entry: it can move when the map layout changes.
            var target=core.screen.Find("Collection") as RectTransform;
            if(!target) target=core.screen.Find("OpeningIslands/Collection") as RectTransform;
            if(!target) target=core.screen.Find("ChapterHeroes") as RectTransform;
            if(!target) return;
            var corners=new Vector3[4];
            target.GetWorldCorners(corners);
            var top=core.screen.InverseTransformPoint(corners[1]);
            var bottom=core.screen.InverseTransformPoint(corners[3]);
            var focus=new Rect(top.x+CampaignView.Width/2,CampaignView.Height/2-top.y,bottom.x-top.x,top.y-bottom.y);
            float display=EpisodeViewportWidth,left=(CampaignView.Width-display)/2;
            focus.x-=left;
            var overlay=CampaignView.Area(core.screen,"FirstEquipmentGuide",left,0,display,CampaignView.Height);
            CampaignView.Box(overlay,"InputShield",0,0,display,CampaignView.Height,Color.clear).raycastTarget=true;
            EpisodeFocus(overlay,focus,display,CampaignView.Height);
            var bubble=CampaignView.Area(overlay,"Hint",focus.x,focus.y-204,181,89);
            bubble.localScale=new Vector3(2.2f,2.2f,1);
            EpisodeTip(bubble,"Давайте посмотрим, как экипировать героя!",0,0);
            EpisodeArt(overlay,"TutorialHand",focus.xMax-31,focus.y-7,58,66);
            EpisodeClick(overlay,"EpisodeHeroes",focus.x,focus.y,focus.width,focus.height,equip);
            if(earned!=null && earned.Length>0) EpisodeMapRewardFlight(overlay,earned,gold, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask EpisodeMapRewardFlight(RectTransform overlay,EpisodeTrophy[] loot,int gold, CancellationToken cancel)
        {
            var wallet=core.screen.Find("OpeningIslands/ReturnWallet") as RectTransform;
            var balance=wallet ? wallet.Find("GoldBalance")?.GetComponent<Text>() : null;
            long finish=0;
            if(gold>0 && balance && long.TryParse(balance.text,out finish))
            {
                wallet.gameObject.SetActive(true);
                balance.text=Math.Max(0,finish-gold).ToString();
            }
            var sprites=new RectTransform[loot.Length+(gold>0?1:0)];
            for(int i=0;i<loot.Length;i++)
            {
                var token=CampaignView.Area(overlay,"EarnedItem"+i,0,0,58,52);
                var mask=EpisodeArt(token,"ItemMask",0,0,58,52);
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                CampaignView.Picture(mask.rectTransform,"Item",0,0,58,52,loot[i].Image,true);
                EpisodeArt(token,"ItemFrame",0,0,58,52);
                if(loot[i].Scroll) EpisodeArt(token,"ScrollType",3,4,19,19);
                sprites[i]=token;
            }
            if(gold>0)
            {
                sprites[loot.Length]=CampaignView.Area(overlay,"EarnedGold",0,0,134,48);
                EpisodeModalText(sprites[loot.Length],"Value","+"+gold,0,0,87,44,25,TextAnchor.MiddleRight,CampaignView.Gold);
                EpisodeArt(sprites[loot.Length],"Coin",91,2,37,37);
            }
            float start=Time.unscaledTime;
            while(overlay && overlay.gameObject.activeInHierarchy)
            {
                float age=Time.unscaledTime-start;
                if(gold>0 && balance) balance.text=(finish-gold+Mathf.RoundToInt(gold*Mathf.Clamp01((age-.68f)/.22f))).ToString();
                for(int i=0;i<sprites.Length;i++)
                {
                    float t=Mathf.Clamp01((age-.055f*i)/.72f);
                    var source=new Vector2(CampaignView.Width*.5f+(i-(sprites.Length-1)*.5f)*60,-CampaignView.Height*.54f);
                    var goal=i==loot.Length ? new Vector2(112,-18) : new Vector2(220,-CampaignView.Height+70);
                    sprites[i].anchoredPosition=Vector2.LerpUnclamped(source,goal,t*t)+Vector2.up*(112*Mathf.Sin(Mathf.PI*t));
                    sprites[i].localScale=Vector3.one*(1-.42f*t);
                }
                if(age>.72f+.055f*sprites.Length) break;
                await Frames.Next(cancel);
            }
            foreach(var sprite in sprites) if(sprite) global::UnityEngine.Object.Destroy(sprite.gameObject);
            if(wallet) wallet.gameObject.SetActive(false);
        }
    }
}
