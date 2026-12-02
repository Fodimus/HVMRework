using System;
using System.Collections;
using BattleArena.Arena;
using System.Linq;
using BattleArena.Items;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ArenaChestView
    {

        readonly CampaignView core;
        internal ArenaChestView(CampaignView core) => this.core = core;
        public event Action<int> ArenaChestSlotRequested;
        public  Action<bool> ArenaChestAutoRequested;
        internal         readonly Text[] dockClocks=new Text[5];
        internal long nextChestChange;
        internal Text detailCountdown,detailCost;
        internal Button detailButton;
        internal int detailQuote;
        internal ChestSlotState detailState;
        internal NetworkArenaChest detailChest;
        internal long detailGems;
        internal Text soulClock;

        internal Text DrawArenaSoulBar(RectTransform root,NetworkArenaSoulState state,float x,float y,float width,float height,string label)
        {
            CampaignView.Box(root,"SoulBar",x,y,width,height,new Color32(28,48,65,255));
            float fill=state.required>0?Mathf.Clamp01(state.progress/(float)state.required):0;
            if(fill>0) CampaignView.Box(root,"SoulFill",x+1,y+1,(width-2)*fill,height-2,new Color32(206,134,30,255));
            core.ArenaMapView.ArenaArt(root,"Soul",x-4,y-2,height+4,height+4);
            return core.FirstEpisodePart.EpisodeModalText(root,"SoulProgress",label,x+8,y,width-8,height,10);
        }

        public void ShowArenaSoulChest(NetworkArenaSoulState state,long now,string notice,bool busy,Action refresh,Action reserve)
        {
            var root=(RectTransform)core.screen.Find("ArenaMap");
            float width=CampaignView.Width/FirstEpisodePart.EpisodeScale;
            var overlay=CampaignView.Area(root,"SoulChestDetail",0,0,width,320);
            Action close=()=>core.BackRequested?.Invoke();
            var shade=CampaignView.Box(overlay,"Shade",0,0,width,320,new Color32(9,17,27,136));
            CampaignView.ActionOn(shade,close,true).transition=Selectable.Transition.None;
            var panel=CampaignView.Area(overlay,"SoulPanel",Mathf.Clamp(width-453,4,width-284),59,280,171);
            CampaignView.Box(panel,"SoulPanelBacking",1,1,278,169,new Color32(29,66,88,254)).raycastTarget=true;
            core.ArenaMapView.ArenaArt(panel,"Panel",0,0,280,171).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(panel,"SoulTitle","Сундук душ",24,2,232,18,14);
            var cross=core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",253,3,23,23);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",258,7,14,15);
            core.FirstEpisodePart.EpisodeClick(panel,"SoulClose",253,3,23,23,close,face:cross);
            CampaignView.Picture(panel,"SoulChestArt",7,31,68,64,LeagueChestIcon(3));
            soulClock=null;
            string body=notice;
            if(string.IsNullOrEmpty(body))
            {
                if(state==null) body=busy?"Загрузка…":"Служба Арены не передала состояние сундука.";
                else if(!state.unlocked) body="Побеждайте героев противника на арене и зарабатывайте души, чтобы открыть сундук!";
                else if(state.available==0) body="Новый сундук доступен каждые 24 часа";
                else if(state.progress<state.required) body="Побеждайте героев противника на арене и зарабатывайте души, чтобы открыть сундук!";
                else body="Сундук готов. Его можно сохранить запечатанным. Выдача предметов пока недоступна.";
            }
            core.FirstEpisodePart.EpisodeModalText(panel,"SoulHelp",body,82,25,187,53,11);
            if(state?.unlocked==true)
            {
                DrawArenaSoulBar(panel,state,90,80,163,14,$"{Math.Min(state.progress,state.required)}/{state.required}");
                soulClock=core.FirstEpisodePart.EpisodeModalText(panel,"SoulTime","",12,98,256,17,10);
                UpdateSoulChestTimer(state,now);
                int held=state.reserved?.Length??0;
                if(held>0)
                {
                    var last=state.reserved[held-1];
                    core.FirstEpisodePart.EpisodeModalText(panel,"SoulSealed",$"Запечатано: {held}. Последний сундук — лига {last.level}. Предметы ещё не выданы.",
                        10,116,260,26,10,TextAnchor.MiddleCenter,CampaignView.Gold);
                }
                if(state.progress>=state.required && state.available>0)
                    core.GameWindowsPart.WindowButton(panel,"SoulReserve","Сохранить сундук","Green",116,143,153,24,reserve,!busy);
            }
            core.GameWindowsPart.WindowButton(panel,"SoulRefresh","Обновить","Blue",11,143,98,24,refresh,!busy);
        }

        public void UpdateSoulChestTimer(NetworkArenaSoulState state,long now)
        {
            if(!soulClock || state==null)return;
            soulClock.text=state.nextAtUnixSeconds>0
                ? $"Сундуков: {state.available}/2  ·  Следующий через {ChestDuration(state.nextAtUnixSeconds-now)}"
                : state.progress>state.required ? $"В запасе {state.progress} душ  ·  Сундуков доступно: {state.available}/2"
                : $"Сундуков доступно: {state.available}/2";
        }

        public static string LeagueChestName(int type) => type switch
        {
            0=>"Железный сундук", 1=>"Серебряный сундук", 2=>"Золотой сундук", 3=>"Королевский сундук",
            4 or 100=>"Героический сундук", 5=>"Легендарный сундук", _=>"Сундук Арены"
        };
        internal         static Texture2D LeagueChestIcon(int type)
        {
            string key=type switch {0=>"wood",1=>"silver",2=>"gold",3=>"royal",4 or 100=>"heroes",5=>"legend",_=>null};
            return key==null ? null : GameAssets.Load<Texture2D>("BattleArena/LeagueChestIcons/"+key);
        }
        internal         static string ChestDuration(long seconds)
        {
            long s=Math.Max(seconds,0);
            return $"{s/3600:00}:{s/60%60:00}:{s%60:00}";
        }

        internal 
        static string ShortChestTime(long seconds)
        {
            if(seconds>=3600 && seconds%3600==0) return (seconds/3600)+"ч.";
            if(seconds>=60 && seconds%60==0) return (seconds/60)+"м.";
            return seconds<60 ? seconds+"с." : ChestDuration(seconds);
        }

        internal RawImage ChestDockArt(RectTransform root,string name,float x,float y,float w,float h) =>
            CampaignView.Picture(root,name,x,y,w,h,GameAssets.Load<Texture2D>("BattleArena/ChestDock/"+name));

        internal IllustrationMotionGraphic ChestMotion(RectTransform parent,string name,string art,string motion,float x,float y,float w,float h)
        {
            var graphic=CampaignView.Area(parent,name,x,y,w,h).gameObject.AddComponent<IllustrationMotionGraphic>();
            graphic.raycastTarget=false;
            PlayChestMotion(graphic,art,motion);
            return graphic;
        }

        internal 
        static void PlayChestMotion(IllustrationMotionGraphic graphic,string art,string motion)
        {
            const string path="BattleArena/ChestDock/";
            graphic.Play(GameAssets.Load<TextAsset>(path+art+motion),GameAssets.Load<Texture2D>(path+art+"Atlas"),
                0,motion!="Opening",motion);
        }

        internal void DrawArenaChestSlot(RectTransform dock,NetworkArenaChestState state,int slot,long now,bool enabled)
        {
            var cell=CampaignView.Area(dock,"ChestSlot"+slot,86+slot*62,6,60,82);
            var status=ArenaChestSlots.Read(state,slot,now);
            var chest=ArenaChestSlots.At(state,slot);
            string skin=status switch { ChestSlotState.Empty=>"Empty",ChestSlotState.Locked=>"Locked",
                ChestSlotState.Ready=>"Ready",_=>"Sealed" };
            var face=ChestDockArt(cell,skin,0,0,60,status==ChestSlotState.Ready?82:80);
            dockClocks[slot]=null;
            if(status==ChestSlotState.Empty)
            {
                face.color=new Color32(48,113,146,255);
                core.FirstEpisodePart.EpisodeModalText(cell,"Empty","Место\nдля сундука",3,5,54,70,10,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
                return;
            }
            if(status==ChestSlotState.Locked)
            {
                ChestDockArt(cell,"ShadowChest",9,6,40,41);
                core.FirstEpisodePart.EpisodeModalText(cell,"Privilege","Активируйте\nпривилегии",1,49,58,30,10,TextAnchor.MiddleCenter,CampaignView.Gold);
            }
            else
            {
                bool ready=status==ChestSlotState.Ready;
                float top=status==ChestSlotState.Sealed ? 23 : status==ChestSlotState.Opening ? 14 : 5;
                ChestMotion(cell,"ChestModel",ArenaChestSlots.Type(chest.typeId).art,ready?"Ready":"Static",6,top,48,48);
                if(status==ChestSlotState.Opening)
                {
                    var header=CampaignView.Area(cell,"OpeningHeader",1,1,58,18);
                    header.gameObject.AddComponent<RectMask2D>();
                    ChestDockArt(header,"Empty",0,0,58,18).color=new Color32(96,156,184,255);
                    ChestMotion(header,"PanelGlint","Glint","Loop",0,0,58,18);
                    ChestMotion(header,"TimerAnimation","Timer","Loop",1,3,13,13);
                    dockClocks[slot]=core.FirstEpisodePart.EpisodeModalText(header,"ChestTime"+slot,ChestDuration(chest.readyAtUnixSeconds-now),13,-1,44,20,10);
                    nextChestChange=Math.Min(nextChestChange,chest.readyAtUnixSeconds);
                    core.FirstEpisodePart.EpisodeModalText(cell,"State","Открыть сразу",3,59,54,18,9);
                }
                else if(ready) core.FirstEpisodePart.EpisodeModalText(cell,"State","Открыть",3,55,54,15,12);
                else
                {
                    bool available=status==ChestSlotState.Sealed;
                    if(available) ChestDockArt(cell,"Empty",1,1,58,20).color=new Color32(48,113,146,255);
                    core.FirstEpisodePart.EpisodeModalText(cell,"State",available?"Нажмите, чтобы открыть":"Закрыт",2,1,56,available?18:13,9);
                    core.FirstEpisodePart.EpisodeModalText(cell,"Duration",ShortChestTime(ArenaChestSlots.Seconds(chest,now)),3,available?19:64,54,13,10,TextAnchor.MiddleCenter,CampaignView.Gold);
                    core.FirstEpisodePart.EpisodeModalText(cell,"Level","Уровень "+chest.level,3,available?66:54,54,13,10,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
                }
            }
            core.FirstEpisodePart.EpisodeClick(cell,"ArenaChestSlot"+slot,0,0,60,82,()=>ArenaChestSlotRequested?.Invoke(slot),enabled,face);
        }

        public bool UpdateChestDock(NetworkArenaChestState state,long now)
        {
            if(now>=nextChestChange) return true;
            for(int i=0;i<dockClocks.Length;i++) if(dockClocks[i])
                dockClocks[i].text=ChestDuration(ArenaChestSlots.At(state,i).readyAtUnixSeconds-now);
            return false;
        }

        internal RectTransform ChestOverlay(string id,string art,int height,Action close)
        {
            var root=(RectTransform)core.screen.Find("ArenaMap");
            float w=CampaignView.Width/FirstEpisodePart.EpisodeScale;
            var overlay=CampaignView.Area(root,id,0,0,w,320);
            var shade=CampaignView.Box(overlay,"Shade",0,0,w,320,new Color32(9,17,27,143));
            CampaignView.ActionOn(shade,close,true).transition=Selectable.Transition.None;
            var panel=CampaignView.Area(overlay,"Card",(w-258)/2,(320-height)/2,258,height);
            ChestDockArt(panel,art,0,0,258,height).raycastTarget=true;
            var cross=core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",230,3,25,26);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",235,7,15,16);
            core.FirstEpisodePart.EpisodeClick(panel,"CloseChestCard",230,3,25,26,close,face:cross);
            return panel;
        }

        public void ShowChestPrivilege(Action close)
        {
            var p=ChestOverlay("ChestPrivilege","Detail",140,close);
            ChestDockArt(p,"ShadowChest",16,28,54,56);
            core.FirstEpisodePart.EpisodeModalText(p,"Title","Дополнительная ячейка",72,15,149,35,14);
            core.FirstEpisodePart.EpisodeModalText(p,"PrivilegeHelp","Для пятой ячейки сундука Арены активируйте привилегии чемпиона.",73,49,167,46,11);
            core.GameWindowsPart.WindowButton(p,"ChestPrivilegeOk","ОК","Green",86,103,86,25,close);
        }

        internal void ShowChestCard(NetworkArenaChest chest,ChestSlotState status,long now,long gems,bool busy,string notice,
            Action close,Action<int> act,Action refresh)
        {
            var p=ChestOverlay("ArenaChestDetail","Detail",176,close);
            var kind=ArenaChestSlots.Type(chest.typeId);
            ChestMotion(p,"ChestModel",kind.art,"Static",157,3,61,61);
            core.FirstEpisodePart.EpisodeModalText(p,"ChestName",LeagueChestName(chest.typeId),6,13,143,23,15,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeModalText(p,"Level","Уровень "+chest.level,6,40,143,18,11,TextAnchor.MiddleRight);
            var rewards=kind.rewards.Where(r=>r.level_from<=chest.level && (r.level_to==0 || chest.level<=r.level_to)).ToArray();
            float x=27;
            foreach(var reward in rewards.Where(r=>r.type==6 || r.type==12))
            {
                core.ArenaMapView.ArenaArt(p,reward.type==6?"Coin":"RelicCoin",x,71,20,20);
                core.FirstEpisodePart.EpisodeModalText(p,"Guaranteed"+reward.type,reward.amount.ToString(),x+22,70,29,21,11,TextAnchor.MiddleLeft);
                x+=65;
            }
            core.FirstEpisodePart.EpisodeModalText(p,"Contents","Случайные предметы",6,94,246,17,11,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            detailCountdown=core.FirstEpisodePart.EpisodeModalText(p,"ChestTime","",7,114,244,18,11,TextAnchor.MiddleCenter,CampaignView.Gold);
            detailChest=chest;
            detailState=status;
            detailGems=gems;
            detailButton=core.GameWindowsPart.WindowButton(p,"ChestAccept","","Green",75,140,108,27,()=>act(detailQuote),!busy);
            detailCost=p.Find("ChestAcceptLabel").GetComponent<Text>();
            UpdateChestCard(now,busy);
            if(!string.IsNullOrEmpty(notice))
            {
                detailCountdown.text=notice;
                detailButton.gameObject.SetActive(false);
                detailCost.gameObject.SetActive(false);
                core.GameWindowsPart.WindowButton(p,"ChestRetry","Обновить","Blue",75,140,108,27,refresh,!busy);
            }
        }

        public void UpdateChestCard(long now,bool busy)
        {
            if(!detailButton || !detailCountdown || detailChest==null) return;
            var time=ArenaChestSlots.Seconds(detailChest,now);
            bool rush=detailState==ChestSlotState.Waiting || detailState==ChestSlotState.Opening && time>0;
            detailQuote=rush?ArenaChestSlots.RushCost(detailChest,now):0;
            detailCountdown.text=time==0?"Сундук готов":(detailState==ChestSlotState.Opening?"Осталось: ":"Время открытия: ")+ChestDuration(time);
            detailCost.text=rush?"Открыть за "+detailQuote+" ♦":detailState==ChestSlotState.Sealed?"Начать открытие":"Открыть";
            detailButton.interactable=!busy && (!rush || detailGems>=detailQuote);
            if(rush && detailGems<detailQuote) detailCost.color=new Color32(255,146,124,255);
        }

        public void ShowChestReceipt(int slot,int type,int level,(string Name,int Amount,Texture2D Icon,ItemDefinition Item)[] items,
            long gold,long gems,long coins,Action close)
        {
            float w=CampaignView.Width/FirstEpisodePart.EpisodeScale;
            var root=(RectTransform)core.screen.Find("ArenaMap");
            var overlay=CampaignView.Area(root,"ArenaChestReceipt",0,0,w,320);
            var background=GameAssets.Load<Texture2D>("BattleArena/ChestDock/Opening");
            float fill=Mathf.Max(w/background.width,320f/background.height);
            float bw=background.width*fill,bh=background.height*fill;
            CampaignView.Picture(overlay,"OpeningBackdrop",(w-bw)/2,(320-bh)/2,bw,bh,background).raycastTarget=true;
            float scale=Mathf.Min(1f,w/480f);
            var p=CampaignView.Area(overlay,"Window",(w-480*scale)/2,(320-320*scale)/2,480,320);
            p.localScale=Vector3.one*scale;
            void Wallet(string name,long amount,float x,Texture2D icon)
            {
                core.ArenaMapView.ArenaArt(overlay,"Panel",x,0,105,26);
                CampaignView.Picture(overlay,name+"Icon",x+80,4,22,18,icon,true);
                core.FirstEpisodePart.EpisodeModalText(overlay,name,amount.ToString("N0"),x+4,2,73,20,12,TextAnchor.MiddleRight);
            }
            Wallet("Gold",gold,0,GameAssets.Load<Texture2D>("BattleArena/ChestDock/gold"));
            Wallet("Gems",gems,110,GameAssets.Load<Texture2D>("BattleArena/ChestDock/gems"));
            Wallet("ArenaCoins",coins,220,core.Art("ArenaMap/Coin"));
            var cross=core.FirstEpisodePart.EpisodeArt(overlay,"CloseButton",w-30,5,25,26);
            core.FirstEpisodePart.EpisodeArt(overlay,"Cross",w-25,9,15,16);
            core.FirstEpisodePart.EpisodeClick(overlay,"CloseChestCard",w-30,5,25,26,close,face:cross);
            core.FirstEpisodePart.EpisodeModalText(p,"Title",LeagueChestName(type),58,45,170,30,17,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeModalText(p,"Level","Лига "+level,108,80,120,18,12,TextAnchor.MiddleRight);
            string art=ArenaChestSlots.Type(type).art;
            var chest=ChestMotion(p,"OpenedChest",art,"Opening",0,0,160,160);
            const int cols=8;
            int rows=(items.Length+cols-1)/cols;
            var scroll=core.Scroll(p,"ChestLoot",4,118,472,124,Math.Max(124,rows*58));
            var tip=core.FirstEpisodePart.EpisodeModalText(p,"RewardLabel","",35,241,300,28,12,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            for(int i=0;i<items.Length;i++)
            {
                var item=items[i];
                int col=i%cols, row=i/cols;
                int n=Math.Min(cols,items.Length-row*cols);
                float x=(472-n*55)/2+col*55, y=row*58;
                var tile=CampaignView.Area(scroll.content,"Reward"+i,x,y,51,56);
                if(item.Item!=null) core.BagSaleView.InventoryIcon(tile,0,5,item.Item,item.Icon);
                else if(item.Icon) CampaignView.Picture(tile,"Icon",0,2,51,51,item.Icon,true);
                core.FirstEpisodePart.EpisodeModalText(tile,"Amount","×"+item.Amount.ToString("N0"),1,36,48,18,11,TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeClick(tile,"InspectChestReward"+i,0,0,51,56,()=>tip.text=item.Name);
            }
            var take=core.GameWindowsPart.WindowButton(p,"ChestDone","Забрать","Green",350,245,110,28,close);
            var contents=scroll.gameObject.AddComponent<CanvasGroup>();
            var start=new Vector2((w-280+62*slot-(w-480*scale)/2)/scale,(282-(320-320*scale)/2)/scale);
            RevealChestReceipt(chest,art,start,contents,take, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask RevealChestReceipt(IllustrationMotionGraphic chest,string art,Vector2 start,CanvasGroup contents,Button take, CancellationToken cancel)
        {
            float began=Time.unscaledTime;
            var destination=new Vector2(282,90);
            take.interactable=false;
            contents.alpha=0;
            contents.blocksRaycasts=false;
            while(chest && Time.unscaledTime-began<.74f)
            {
                float elapsed=Time.unscaledTime-began;
                float size=Mathf.Lerp(.30f,.45f,elapsed/.5f);
                var pos=Vector2.Lerp(start,destination,(elapsed-.2f)/.3f)-new Vector2(80,124)*size;
                chest.rectTransform.localScale=Vector3.one*size;
                chest.rectTransform.anchoredPosition=new Vector2(pos.x,-pos.y);
                await Frames.Next(cancel);
            }
            if(!chest) return;
            chest.rectTransform.localScale=Vector3.one*.45f;
            chest.rectTransform.anchoredPosition=new Vector2(246,-34.2f);
            PlayChestMotion(chest,art,"Distribute");
            float reveal=Time.unscaledTime;
            while(chest && Time.unscaledTime-reveal<.4f)
            {
                contents.alpha=Mathf.Clamp01((Time.unscaledTime-reveal)/.3f);
                await Frames.Next(cancel);
            }
            if(!chest) return;
            PlayChestMotion(chest,art,"Opened");
            contents.alpha=1;
            contents.blocksRaycasts=true;
            take.interactable=true;
        }
    }
}
