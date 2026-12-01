using System;
using System.Linq;
using BattleArena.Arena;
using BattleArena.Arena.Training;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        [Serializable] sealed class ArenaIsland
        {
            public int id, enter, coins, paidWins, originX, request, donate;
            public string name;
            public ArenaChestPreview[] chests;
        }
        [Serializable] sealed class ArenaChestPreview { public int type, coins, relicCoins; }
        [Serializable] sealed class ArenaIslandCatalog { public ArenaIsland[] leagues; }
        ArenaIsland[] arenaIslands;
        RectTransform arenaInfo;
        Text soulDockLabel;

        RawImage ArenaArt(RectTransform root,string name,float x,float y,float w,float h)
            => Picture(root,name,x,y,w,h,Art("ArenaMap/"+name));

        public void ShowArena(ArenaTrainingState training,FighterCard[] squad,
            string guest,bool hasCredential,bool waiting,bool busy,string status,bool lastResult,NetworkArenaHistory history,long coins,
            NetworkArenaChestState chests,long chestTime)
        {
            Open("Arena");
            arenaInfo=null;
            soulDockLabel=null;
            arenaIslands ??= JsonUtility.FromJson<ArenaIslandCatalog>(
                Resources.Load<TextAsset>("BattleArena/Presentation/ArenaMap/Leagues").text).leagues;
            const float h=320;
            float w=Width/EpisodeScale;
            var root=Area(screen,"ArenaMap",0,0,w,h);
            root.localScale=Vector3.one*EpisodeScale;
            float mapScale=Mathf.Max(w/1680f,h/720f);
            var map=Area(root,"Islands",(w-1680*mapScale)/2,(h-720*mapScale)/2,1680,720);
            map.localScale=Vector3.one*mapScale;
            ArenaArt(map,"Clouds",0,0,1680,720);
            var camp=Area(root,"TrainingCamp",0,0,w,h);
            int league=training.Completed?Mathf.Clamp(history?.self?.league??1,1,arenaIslands.Length-1):0;
            var points=new[]{new Vector2(395,240),new Vector2(550,365),new Vector2(840,460),
                new Vector2(1130,365),new Vector2(1285,240)};
            var scales=new[]{.25f,.5f,1f,.5f,.25f};
            foreach(int offset in new[]{-2,2,-1,1,0})
            {
                int n=league+offset;
                if(n<0 || n>=arenaIslands.Length) continue;
                var island=arenaIslands[n];
                var point=points[offset+2];
                float scale=scales[offset+2]*.8f;
                var rig=ArenaIslandGraphic(map,"League"+n,island,point.x-island.originX*scale,point.y-492*scale,512*scale);
                rig.color=new Color(1,1,1,1-.2f*Mathf.Abs(offset));
                float x=(w-1680*mapScale)/2+point.x*mapScale;
                float y=(h-720*mapScale)/2+point.y*mapScale;
                float tagWidth=offset==0?142:offset==1||offset==-1?88:58;
                float tagHeight=offset==0?15:offset==1||offset==-1?12:9;
                EpisodeArt(camp,"MapLabel",x-tagWidth/2,y-20,tagWidth,tagHeight);
                EpisodeModalText(camp,"LeagueName"+n,island.name,x-tagWidth/2+2,y-21,tagWidth-4,tagHeight+2,
                    offset==0?11:offset==1||offset==-1?9:7);
                if(offset==0)
                {
                    ArenaArt(camp,"Flag",x-28,y-6,56,37);
                    EpisodeModalText(camp,"Wins",training.Completed?(history?.self?.rating??0).ToString():
                        "Победы:\n"+training.Wins+"/"+training.RequiredWins,x-28,y-6,56,27,10);
                }
                if(offset==0 && !training.Completed)
                    EpisodeClick(camp,"ArenaTrain",x-65,y-131,130,156,()=>ArenaTrain?.Invoke(),
                        training.IsAccessible && !busy);
                else
                    EpisodeClick(camp,"ArenaIsland"+n,x-tagWidth/2,y-63,tagWidth,62,()=>ArenaLeagueInfo(root,w,island));
            }
            var back=EpisodeArt(root,"BlueButton",4,4,25,26);
            EpisodeArt(root,"BackArrow",9,9,15,15); EpisodeClick(root,"Back",4,4,25,26,()=>BackRequested?.Invoke(),face:back);
            var close=EpisodeArt(root,"CloseButton",w-29,4,25,26);
            EpisodeArt(root,"Cross",w-24,8,15,16); EpisodeClick(root,"ArenaClose",w-29,4,25,26,()=>BackRequested?.Invoke(),face:close);
            ArenaArt(root,"Panel",34,4,108,26);
            EpisodeArt(root,"MapGreen",35,5,24,24);
            EpisodeModalText(root,"Add","+",34,3,25,24,17);
            EpisodeModalText(root,"Coins",coins.ToString(),61,6,53,21,12,TextAnchor.MiddleRight);
            ArenaArt(root,"Coin",117,8,20,17);
            WindowButton(root,"ArenaMarket","Магазин","Green",141,4,78,26,()=>ArenaMarketRequested?.Invoke(),
                training.Completed && !busy && !waiting);
            var controls=Area(root,"UnratedArena",0,0,w,h);
            if(!training.Completed)
            {
                ArenaArt(camp,"Panel",(w-400)/2,35,400,23);
                string notice=training.IsAccessible?$"Одержите {training.RequiredWins} побед в тренировочном лагере, чтобы открыть PvP сражения.":
                    $"Арена откроется на уровне команды {training.RequiredTeamLevel}.";
                EpisodeModalText(camp,training.IsAccessible?"TrainingNotice":"EntryLevel",notice,(w-392)/2,35,392,23,10,TextAnchor.MiddleCenter,EpisodeIce);
            }
            else DrawMatchControls(controls,w,squad,guest,hasCredential,waiting,busy,status,history);
            void Side(string id,string art,string caption,float y,Action action,bool enabled)
            {
                var slot=Area(root,id+"Slot",w-50,y,46,46);
                var baseArt=EpisodeArt(slot,"MapGold",0,0,46,46);
                ArenaArt(slot,art,4,0,38,39);
                EpisodeModalText(slot,"Caption",caption,0,31,46,14,10);
                EpisodeClick(slot,id,0,0,46,46,action,enabled,baseArt);
            }
            Side("ArenaLadder","Rating","Рейтинг",31,()=>ArenaLadderRequested?.Invoke(),history!=null && !waiting && !busy);
            Side("ArenaPrevious","Replays","Повторы",78,()=>ArenaPrevious?.Invoke(),lastResult && !waiting && !busy);
            var shield=ArenaArt(root,"Shield",7,81,29,29);
            EpisodeClick(root,"ArenaInfo",5,79,34,34,()=>ArenaLeagueInfo(root,w,arenaIslands[league]),face:shield);
            OpeningMapButton(root,"Quests","MapQuests","Задания",5,198,46,46,()=>QuestsRequested?.Invoke());
            OpeningMapButton(root,"Collection","MapHeroes","Герои",5,260,59,57,()=>CollectionRequested?.Invoke());
            OpeningMapButton(root,"Inventory","MapBag","Вещи",74,272,49,44,()=>BagRequested?.Invoke());
            DrawArenaChestDock(root,w,!waiting && !busy,chests,chestTime);
            if(waiting) controls.SetAsLastSibling();
        }

        void DrawMatchControls(RectTransform root,float w,FighterCard[] squad,string guest,bool hasCredential,bool waiting,
            bool busy,string status,NetworkArenaHistory history)
        {
            var box=Area(root,"MatchControls",(w-275)/2,35,275,67);
            ArenaArt(box,"Panel",0,0,275,22);
            string mode=history?.self==null || history.self.league<=0 ? "Сетевые бои" : history.self.leagueName+" · "+history.self.rating;
            EpisodeModalText(box,"Mode",mode,2,0,268,18,11);
            bool ranked=history?.self!=null && history.self.league>0;
            if(ranked && !waiting)
            {
                ArenaArt(box,"Panel",0,51,275,22);
                EpisodeModalText(box,"PaidWins",$"Победы с наградой: {history.paidWinsToday} / {history.paidWinLimit}",
                    4,51,138,20,9);
                string threshold=history.nextLeagueRating>0?$"Следующая лига: {history.nextLeagueRating}":"Высшая лига";
                EpisodeModalText(box,"NextLeague",threshold,143,51,128,20,9);
            }
            if(!waiting && !string.IsNullOrWhiteSpace(status))
            {
                float y=ranked?75:58;
                ArenaArt(box,"Panel",0,y,275,20);
                EpisodeModalText(box,"Status",status,4,y,267,20,9);
            }
            if(busy)return;
            if(guest==null && !hasCredential)
            {
                var fieldRoot=Area(box,"Registration",2,22,157,27);fieldRoot.localScale=Vector3.one*.5f;
                var name=TextInput(fieldRoot,"ArenaName",0,0,307,"Имя игрока");
                WindowButton(box,"ArenaRegister","Войти","Green",161,22,111,27,()=>ArenaRegister?.Invoke(name.text));
            }
            else if(guest==null) WindowButton(box,"ArenaRefresh","Подключиться","Green",54,22,167,27,()=>ArenaRefresh?.Invoke());
            else
            {
                WindowButton(box,"ArenaUnratedQueue","Без рейтинга","Blue",3,22,132,27,()=>ArenaUnratedQueue?.Invoke(),squad.Length>0);
                WindowButton(box,"ArenaQueue","Рейтинговый бой","Green",140,22,132,27,()=>ArenaQueue?.Invoke(),squad.Length>0);
            }
            WindowButton(root,"ArenaEdit","Настроить отряд","Blue",5,125,98,25,()=>ArenaEdit?.Invoke(),!busy && !waiting);
            EpisodeModalText(root,"Complete","Лагерь пройден",5,152,98,16,9);
        }

        void DrawArenaChestDock(RectTransform root,float w,bool enabled,NetworkArenaChestState chests,long now)
        {
            var dock=Area(root,"Chests",w-396,228,400,90);
            ChestDockArt(dock,"Tray",0,0,400,90).color=new Color(1,1,1,.7f);
            ChestDockArt(dock,"Sealed",6,6,76,80);
            EpisodeModalText(dock,"Souls","Сундук душ",8,6,72,15,10);
            Picture(dock,"Chest",17,17,55,52,LeagueChestIcon(3));
            var souls=chests?.souls;
            if(souls!=null)
            {
                string label=souls.available==0?ChestDuration(souls.nextAtUnixSeconds-now):
                    souls.progress>=souls.required?"Собрать":$"{souls.progress}/{souls.required}";
                soulDockLabel=DrawArenaSoulBar(dock,souls,9,68,70,15,label);
            }
            EpisodeClick(dock,"ArenaSoulChest",6,6,76,80,()=>ArenaSoulChestRequested?.Invoke(),enabled && souls!=null);
            nextChestChange=long.MaxValue;
            for(int i=0;i<5;i++)
                DrawArenaChestSlot(dock,chests,i,now,enabled);

            if(chests?.autoAvailable==true)
            {
                ChestDockArt(root,"AutoPanel",w-144,207,144,22).color=new Color(1,1,1,.7f);
                var check=EpisodeArt(root,"MapLabel",w-142,211,18,16);
                if(chests.autoEnabled) EpisodeModalText(root,"Checked","✓",w-142,209,18,18,12);
                EpisodeModalText(root,"AutoCaption","Открывать автоматически",w-120,209,115,17,10,TextAnchor.MiddleLeft);
                EpisodeClick(root,"ChestAuto",w-143,207,141,22,()=>ArenaChestAutoRequested?.Invoke(!chests.autoEnabled),enabled,check);
            }
        }

        public void UpdateArenaSoulDock(NetworkArenaSoulState state,long now)
        {
            if(soulDockLabel && state.available==0) soulDockLabel.text=ChestDuration(state.nextAtUnixSeconds-now);
        }

        IllustrationMotionGraphic ArenaIslandGraphic(RectTransform parent,string id,ArenaIsland island,float x,float y,float size)
        {
            var rig=Area(parent,id,x,y,size,size).gameObject.AddComponent<IllustrationMotionGraphic>();
            var clip=Resources.Load<TextAsset>("BattleArena/Presentation/ArenaMap/League"+island.id+"Motion");
            rig.Play(clip,Art("ArenaMap/League"+island.id+"Atlas"),0,true,island.name);
            return rig;
        }

        public bool CloseArenaLeagueCard()
        {
            if(!arenaInfo) return false;
            Drop(arenaInfo);
            arenaInfo=null;
            return true;
        }

        void ArenaLeagueInfo(RectTransform root,float w,ArenaIsland island)
        {
            CloseArenaLeagueCard();
            arenaInfo=Area(root,"ArenaLeagueInfo",0,0,w,320);
            Action dismiss=()=>CloseArenaLeagueCard();
            var shade=Box(arenaInfo,"Shade",0,0,w,320,new Color(0,0,0,.65f));
            ActionOn(shade,dismiss,true).transition=Selectable.Transition.None;
            var panel=Area(arenaInfo,"LeagueCard",(w-388)/2,19.5f,388,281);
            Picture(panel,"Window",0,0,388,281,Art("ArenaMap/LeagueCard")).raycastTarget=true;
            EpisodeModalText(panel,"League",$"Арена уровня {island.id}: {island.name}",29,1,330,28,15);
            var close=EpisodeArt(panel,"CloseButton",358,4,25,26);
            EpisodeArt(panel,"Cross",363,8,15,16);
            EpisodeClick(panel,"ArenaLeagueClose",358,4,25,26,dismiss,face:close);
            void Arrow(string name,int id,float x)
            {
                if(id<0 || id>=arenaIslands.Length) return;
                var face=ArenaArt(panel,name,x,116,29,49);
                EpisodeClick(panel,"League"+name,x,116,29,49,()=>ArenaLeagueInfo(root,w,arenaIslands[id]),face:face);
            }
            Arrow("Previous",island.id-1,-29);
            Arrow("Next",island.id+1,388);
            const float size=160;
            ArenaIslandGraphic(panel,"LeaguePreview",island,84-island.originX*size/512f,40,size);
            EpisodeModalText(panel,"Common","Общая информация:",168,39,203,17,12,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"LeagueTerms","Мин. рейтинг:",175,58,119,21,11,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"RatingValue",island.enter.ToString(),290,58,52,21,11,TextAnchor.MiddleRight,EpisodeIce);
            EpisodeArt(panel,"Blades",346,62,17,13);
            EpisodeModalText(panel,"DayLimit","Лимит монет в сутки:",175,79,131,21,11,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"CoinsValue",island.coins==0?"0":$"{island.coins}×{island.paidWins}",291,79,52,21,11,TextAnchor.MiddleRight,EpisodeIce);
            ArenaArt(panel,"Coin",347,83,15,13);
            EpisodeModalText(panel,"Alliance","Запросы и пожертвования альянса:",168,104,206,17,11,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"Requests","Запросы (каждые 7 часов):",175,123,160,20,10,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"Donations","Пожертвования (на запрос):",175,147,160,20,10,TextAnchor.MiddleLeft);
            EpisodeModalText(panel,"RequestsValue",island.request.ToString(),335,123,29,20,11,TextAnchor.MiddleRight,EpisodeIce);
            EpisodeModalText(panel,"DonationsValue",island.donate.ToString(),335,147,29,20,11,TextAnchor.MiddleRight,EpisodeIce);
            EpisodeModalText(panel,"ChestTitle","Монеты в сундуках",13,173,363,18,12);
            for(int i=0;i<island.chests.Length;i++)
            {
                var chest=island.chests[i];
                float x=19+177*(i/2),y=197+32*(i%2);
                Picture(panel,"LeagueChest"+chest.type,x,y,28,28,LeagueChestIcon(chest.type));
                ArenaArt(panel,"Panel",x+30,y,130,29);
                ArenaArt(panel,"Coin",x+39,y+6,17,16);
                EpisodeModalText(panel,"Coins"+chest.type,chest.coins.ToString(),x+58,y,40,27,11,TextAnchor.MiddleLeft);
                if(chest.relicCoins==0) continue;
                ArenaArt(panel,"RelicCoin",x+98,y+6,17,16);
                EpisodeModalText(panel,"Relics"+chest.type,chest.relicCoins.ToString(),x+117,y,39,27,11,TextAnchor.MiddleLeft);
            }
        }
    }
}
