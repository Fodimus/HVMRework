using System;
using System.Collections;
using System.Linq;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class EpisodeMapPart
    {

        readonly CampaignView core;
        internal EpisodeMapPart(CampaignView core) => this.core = core;
        internal (int chapter,int mode,float position)? returnStagePosition;
        internal int visibleStageChapter;
        internal float stagePanelRevealStarted;
        internal         const float StagePanelRevealDuration=.18f;

        internal 
        static async UniTask RevealStagePanel(CanvasGroup panel,float started, CancellationToken cancel)
        {
            while(panel)
            {
                float fraction=(Time.unscaledTime-started)/StagePanelRevealDuration;
                panel.alpha=Mathf.SmoothStep(0,1,fraction);
                if(fraction>=1) return;
                await Frames.Next(cancel);
            }
        }

        internal void AddStageScrollbar(RectTransform region,ScrollRect list)
        {
            if(list.content.rect.height<=list.viewport.rect.height) return;
            var track=CampaignView.Box(region,"StageScrollbar",252,37,8,265,Color.clear);
            track.raycastTarget=true;
            var thumb=core.GameWindowsPart.WindowArt(track.rectTransform,"HeroListThumb",0,0,8,27);
            thumb.raycastTarget=true;
            CampaignView.Stretch(thumb.rectTransform);
            thumb.rectTransform.pivot=new Vector2(.5f,.5f);
            var bar=track.gameObject.AddComponent<Scrollbar>();
            bar.direction=Scrollbar.Direction.BottomToTop;
            bar.handleRect=thumb.rectTransform;
            bar.targetGraphic=thumb;
            list.verticalScrollbar=bar;
        }

        public void ShowOpeningArchipelago(StageCard[] stages,string energy,long gold,int mode,bool list,bool guided,
            bool equipmentDue,bool muted,Func<bool> toggleSound,Action<int> difficultyChanged,Func<int,EpisodeTrophy[]> rewards,Action exit,
            int firstVisibleStage=0,int chapterId=1,Action<int> changeChapter=null,bool matureMap=false)
        {
            bool sameRegion=list && core.screenType=="Campaign" && core.screen && core.screen.gameObject.activeInHierarchy &&
                visibleStageChapter==chapterId;
            core.Open(list?"Campaign":"WorldMap");
            if(!list) returnStagePosition=null;
            core.FirstEpisodePart.episodeBackground=null;
            float display=core.FirstEpisodePart.EpisodeViewportWidth,left=(CampaignView.Width-display)/2,w=display/FirstEpisodePart.EpisodeScale;
            const float h=320;
            bool panorama=matureMap || changeChapter!=null;
            if(!panorama)
                CampaignView.Picture(core.screen,"OpeningArchipelago",left,0,CampaignView.Width*1536/1280,CampaignView.Height,core.Art("FirstEpisode/OpeningArchipelago"));
            var world=CampaignView.Area(core.screen,"OpeningIslands",left,0,w,h);
            world.localScale=new Vector3(FirstEpisodePart.EpisodeScale,FirstEpisodePart.EpisodeScale,1);
            var chapters=stages.ToLookup(s=>s.Chapter);
            var islands=NavigationMaps.Load().Chapters.OrderBy(c=>c.Order).ThenBy(c=>c.Id).ToArray();
            if(panorama)
            {
                core.RegionAtlasPart.DrawCampaignAtlas(world,w,stages,chapterId,list,id=>
                {
                    if(list) changeChapter?.Invoke(id);
                    else core.NavigationMapView.WorldChapterRequested?.Invoke(id);
                });
            }
            else
            {
                const float mapScale=h/720, leftEdge=153;
                foreach(var c in islands.Where(c=>c.X+c.Width>=leftEdge && (c.X-leftEdge)*mapScale<w))
                {
                    var entry=chapters[c.Id].FirstOrDefault();
                    if(entry==null) continue;
                    float x=(c.X+c.AnchorX-leftEdge)*mapScale, y=(c.Y+c.AnchorY)*mapScale;
                    bool available=chapters[c.Id].Any(s=>s.Unlocked);
                    if(!available) CampaignView.Picture(world,"ChapterLock"+c.Id,x-9,y-26,18,20,core.Art("City/ChapterLock"));
                    float cap=c.Id==1?121:102;
                    core.FirstEpisodePart.EpisodeArt(world,"IslandNameplate",x-cap/2,y-7,cap,16);
                    core.FirstEpisodePart.EpisodeModalText(world,"ChapterName"+c.Id,c.Id+". "+entry.ChapterName,x-cap/2+4,y-8,cap-8,18,9);
                    if(available && !list) core.FirstEpisodePart.EpisodeClick(world,"WorldChapter"+c.Id,x-cap/2-9,y-16,cap+18,72,()=>core.NavigationMapView.WorldChapterRequested?.Invoke(c.Id));
                }
            }
            core.FirstEpisodePart.EpisodeArt(world,"BlueButton",5,5,25,25);
            core.FirstEpisodePart.EpisodeArt(world,"BackArrow",10,10,15,15);
            core.FirstEpisodePart.EpisodeClick(world,list && changeChapter!=null?"WorldMap":"WorldBack",5,5,25,25,exit);
            if(equipmentDue)
            {
                var wallet=CampaignView.Area(world,"ReturnWallet",32,5,71,25);
                core.FirstEpisodePart.EpisodeArt(wallet,"MapLabel",0,0,71,25);
                core.FirstEpisodePart.EpisodeModalText(wallet,"GoldBalance",gold.ToString(),4,0,43,25,11,TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeArt(wallet,"Coin",50,3,18,18);
                wallet.gameObject.SetActive(false);
            }
            core.FirstEpisodePart.EpisodeArt(world,"MapLabel",w/2-64,5,102,25);
            core.FirstEpisodePart.EpisodeArt(world,"MapGreen",w/2-64,5,25,25);
            core.FirstEpisodePart.EpisodeModalText(world,"Plus","+",w/2-64,3,25,25,21);
            core.FirstEpisodePart.EpisodeModalText(world,"CurrentEnergy",energy,w/2-39,5,54,25,11,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(world,"Energy",w/2+18,8,17,18);
            core.FirstEpisodePart.EpisodeClick(world,"OpenEnergyPurchase",w/2-64,5,102,25,()=>core.EnergyPurchaseView.EnergyWindowRequested?.Invoke());
            core.FirstEpisodePart.EpisodeArt(world,"MapGreen",w-59,5,25,25);
            var speaker=CampaignView.Picture(world,"SoundIcon",w-55,9,18,17,core.Art("EpisodeBattle/Sound"));
            speaker.color=muted?Color.gray:Color.white;
            core.FirstEpisodePart.EpisodeClick(world,"MapSound",w-59,5,25,25,()=>speaker.color=toggleSound()?Color.gray:Color.white);
            core.FirstEpisodePart.EpisodeArt(world,"CloseButton",w-30,5,25,25);
            core.FirstEpisodePart.EpisodeArt(world,"Cross",w-25,10,15,15);
            core.FirstEpisodePart.EpisodeClick(world,"ExitChapter",w-30,5,25,25,exit);
            OpeningMapButton(world,"Collection","MapHeroes","Герои",5,260,59,57,()=>core.CollectionView.CollectionRequested?.Invoke());
            OpeningMapButton(world,"Inventory","MapBag","Вещи",74,272,49,44,()=>core.BagSaleView.BagRequested?.Invoke());
            OpeningMapButton(world,"Quests","MapQuests","Задания",5,202,49,47,()=>core.CollectionView.QuestsRequested?.Invoke());
            if(equipmentDue) core.FirstEpisodePart.EpisodeArt(world,"ProgressDot",54,259,11,11);
            if(changeChapter!=null)
            {
                void MoveChapter(int id)
                {
                    var next=chapters[id].FirstOrDefault();
                    if(next==null) return;
                    if(chapters[id].Any(s=>s.Unlocked)) changeChapter(id);
                    else core.RegionAtlasPart.ShowRegionLock(world,w,next);
                }
                core.GameWindowsPart.WindowButton(world,"PreviousChapter","‹","Blue",34,5,23,25,()=>MoveChapter(chapterId-1),chapterId>1);
                core.GameWindowsPart.WindowButton(world,"NextChapter","›","Blue",59,5,23,25,()=>MoveChapter(chapterId+1),chapterId<islands.Length);
                float x=128, width=Mathf.Min(63,(w-264-x-4)/3);
                if(width<34){x=68;width=Mathf.Max(27,(w-264-x-4)/3);}
                void Route(string id,string label,int col,int row,Action action)
                    =>core.GameWindowsPart.WindowButton(world,id,label,"Blue",x+col*width,263+row*24,width-2,22,action);
                Route("Guilds","Альянс",0,0,()=>core.GuildView.GuildsRequested?.Invoke());
                Route("Skills","Навыки",1,0,()=>core.HeroSkillsView.SkillsRequested?.Invoke());
                Route("Activities","Походы",2,0,()=>core.CampaignActivities.ActivitiesRequested?.Invoke());
                Route("Arena","Арена",0,1,()=>core.ArenaView.ArenaRequested?.Invoke());
                Route("Tournament","Турнир",1,1,()=>core.TournamentView.TournamentRequested?.Invoke());
                Route("Equipment","Экипировка",2,1,()=>core.EquipmentView.InventoryRequested?.Invoke());
            }
            if(list)
            {
                var region=CampaignView.Area(world,"RegionPanel",w-264,3,260,314);
                core.FirstEpisodePart.EpisodeArt(region,"RegionWindow",0,0,260,314).raycastTarget=true;
                var visibility=region.gameObject.AddComponent<CanvasGroup>();
                visibleStageChapter=chapterId;
                if(!sameRegion) stagePanelRevealStarted=Time.unscaledTime;
                if(Time.unscaledTime-stagePanelRevealStarted<StagePanelRevealDuration)
                    RevealStagePanel(visibility,stagePanelRevealStarted, cancel: core.destroyCancellationToken).Forget();
                string[] captions={"Норма","Трудный","Эксперт"};
                var first=chapters[chapterId].ToArray();
                for(int m=1;m<=3;m++)
                {
                    int value=m;
                    int x=8+(m-1)*74;
                    core.FirstEpisodePart.EpisodeArt(region,mode==m?"SelectedTab":"Tab",x,5,74,26);
                    core.FirstEpisodePart.EpisodeModalText(region,"DifficultyCaption",captions[m-1],x,5,74,26,11);
                    core.FirstEpisodePart.EpisodeClick(region,"Difficulty"+m,x,5,74,26,()=>difficultyChanged(value),first.Any(s=>s.Difficulty==value));
                }
                core.FirstEpisodePart.EpisodeArt(region,"CloseButton",229,4,23,24);
                core.FirstEpisodePart.EpisodeArt(region,"Cross",233,9,15,15);
                core.FirstEpisodePart.EpisodeClick(region,"CloseChapter",229,4,24,24,exit);
                var rows=first.Where(e=>e.Difficulty==mode).OrderBy(e=>e.Number).ToArray();
                var lastAvailable=rows.LastOrDefault(stage=>stage.Unlocked && stage.Stars==0);
                const int stride=66, viewportHeight=277;
                var scroll=core.Scroll(region,"Stages",8,31,244,viewportHeight,4+rows.Length*stride);
                AddStageScrollbar(region,scroll);
                scroll.onValueChanged.AddListener(_=>core.MissionHintsPart.CloseMissionHint());
                for(int i=0;i<rows.Length;i++)
                {
                    var s=rows[i];
                    float y=2+i*stride;
                    core.FirstEpisodePart.EpisodeArt(scroll.content,s.Unlocked?"StageOpenPanel":"StageLockedPanel",5,y,235,62);
                    if(s.StoryBoss!=null || s==lastAvailable)
                        core.FirstEpisodePart.EpisodeArt(scroll.content,s.StoryBoss!=null?"StageTaskFrame":"StageSelectedFrame",5,y,235,62);
                    void SelectStage()
                    {
                        if(!s.Unlocked) { core.RegionAtlasPart.ShowStageLock(world,w,s); return; }
                        scroll.StopMovement();
                        returnStagePosition=(chapterId,mode,scroll.verticalNormalizedPosition);
                        core.StageSelected?.Invoke(s.Id);
                    }
                    core.FirstEpisodePart.EpisodeClick(scroll.content,"StageRow"+s.Id,5,y,235,62,SelectStage,!guided || s.Unlocked);
                    core.FirstEpisodePart.EpisodeModalText(scroll.content,"StageName"+s.Id,s.Number+". "+s.Name,12,y+7,177,12,10,TextAnchor.MiddleLeft);
                    for(int j=0;j<3;j++) core.FirstEpisodePart.EpisodeArt(scroll.content,j<s.Stars?"StageEarnedStar":"StageMissingStar",190+15*j,y+5,16,15);
                    var loot=rewards(s.Id);
                    int limit=s.StoryBoss==null ? 5 : 3;
                    for(int j=0;j<Math.Min(limit,loot.Length);j++)
                    {
                        core.MissionHintsPart.MissionLootButton(scroll.content,world,loot[j],j,"StageTrophy"+s.Id+"_"+j,12+j*33,y+24,38,!guided);
                    }
                    if(s.StoryBoss!=null) core.MissionHintsPart.DrawStageBoss(scroll.content,world,s,y,guided);
                    var battleButton=core.FirstEpisodePart.EpisodeArt(scroll.content,s.Unlocked?"StageFight":"StageLockedFight",195,y+25,37,31);
                    core.FirstEpisodePart.EpisodeArt(scroll.content,s.Unlocked?"Blades":"StageDisabledBlades",201,y+29,24,20);
                    var button=core.FirstEpisodePart.EpisodeClick(scroll.content,"Stage"+s.Id,195,y+25,37,31,SelectStage,s.Unlocked,battleButton);
                    if(!s.Unlocked) button.GetComponent<Image>().raycastTarget=false;
                }
                Canvas.ForceUpdateCanvases();
                int firstVisible=Array.FindIndex(rows,s=>s.Id==firstVisibleStage);
                if(returnStagePosition is { } saved && saved.chapter==chapterId && saved.mode==mode)
                    scroll.verticalNormalizedPosition=saved.position;
                else if(firstVisible>1 && scroll.content.rect.height>viewportHeight)
                    scroll.verticalNormalizedPosition=1-Mathf.Clamp01((firstVisible-1)*stride/(scroll.content.rect.height-viewportHeight));
                returnStagePosition=null;
                if(guided)
                {
                    var overlay=CampaignView.Area(world,"RegionGuide",0,0,w,h);
                    core.FirstEpisodePart.EpisodeFocus(overlay,new Rect(w-255,32,241,65),w,h);
                    core.FirstEpisodePart.EpisodeTip(overlay,"Давайте посмотрим на состав отряда врага! Нажмите на эпизод.",w-279,112,183,86);
                    core.FirstEpisodePart.EpisodeArt(overlay,"TutorialHand",w-25,50,29,32);
                }
            }
            else if(guided)
            {
                core.FirstEpisodePart.EpisodeFocus(world,new Rect(186,183,94,57),w,h);
                core.FirstEpisodePart.EpisodeTip(world,"Демоны вторглись в эти земли! Выберите регион и вступайте с ними в бой!",w-175,190,173,88);
                core.FirstEpisodePart.EpisodeArt(world,"TutorialHand",192,204,31,35);
            }
        }

        internal RectTransform secretMissionShortcut;
        internal Text secretMissionClock;
        internal bool genericMissionShortcut;

        public void AddSecretMissionShortcut(long remaining, Action open)
        {
            if (core.screen.Find("SecretMissionShortcut")) return;
            var world=core.screen.Find("OpeningIslands") as RectTransform;
            if (!world)
            {
                var button=core.ActionButton(core.screen,"SecretMissionShortcut","Секретная миссия",948,727,270,51,open);
                secretMissionShortcut=(RectTransform)button.transform;
                secretMissionClock=button.GetComponentInChildren<Text>();
                genericMissionShortcut=true;
                UpdateSecretMissionShortcut(remaining);
                return;
            }
            if (world.Find("SecretMissionShortcut")) return;
            var panel=CampaignView.Area(world,"SecretMissionShortcut",5,76,44,44);
            core.FirstEpisodePart.EpisodeArt(panel,"MapGold",0,0,44,44);
            var icon=GameAssets.Load<Texture2D>("BattleArena/ItemIcons/100022");
            CampaignView.Picture(panel,"BookCover",3,3,38,38,icon,true);
            secretMissionShortcut=panel;
            genericMissionShortcut=false;
            secretMissionClock=core.FirstEpisodePart.EpisodeModalText(panel,"MissionClock","",0,31,44,12,8);
            UpdateSecretMissionShortcut(remaining);
            core.FirstEpisodePart.EpisodeClick(panel,"OpenSecretMission",0,0,44,44,open);
        }

        public void UpdateSecretMissionShortcut(long seconds)
        {
            if (!secretMissionShortcut || !secretMissionClock) return;
            if (seconds<=0)
            {
                secretMissionShortcut.gameObject.SetActive(false);
                return;
            }
            long hours=(seconds-1)/3600;
            string time=hours>=24 ? $"{hours/24}д. {hours%24}ч." : hours>0 ? $"{hours}ч." : $"{(seconds-1)/60}м.";
            secretMissionClock.text=genericMissionShortcut ? "Секретная миссия · "+time : time;
        }

        internal void OpeningMapButton(RectTransform world,string id,string artKey,string caption,float x,float y,float w,float h,Action clicked)
        {
            var p=CampaignView.Area(world,id,x,y,w,h);
            core.FirstEpisodePart.EpisodeArt(p,"MapGold",0,0,w,h);
            core.FirstEpisodePart.EpisodeArt(p,artKey,(w-h*.71f)/2,2,h*.71f,h*.72f);
            core.FirstEpisodePart.EpisodeModalText(p,"Caption",caption,1,h*.66f,w-2,h*.32f,10);
            core.FirstEpisodePart.EpisodeClick(p,"Face",0,0,w,h,clicked);
        }
    }
}
