using System;
using System.Linq;
using BattleArena.Arena;
using BattleArena.Arena.Training;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class ArenaMapView
    {

        readonly CampaignView core;
        internal ArenaMapView(CampaignView core) => this.core = core;
        internal ArenaIsland[] arenaIslands;
        internal RectTransform arenaInfo;
        internal Text soulDockLabel;

        internal RawImage ArenaArt(RectTransform root,string name,float x,float y,float w,float h)
            => CampaignView.Picture(root,name,x,y,w,h,core.Art("ArenaMap/"+name));

        public void ShowArena(ArenaTrainingState training,FighterCard[] squad,
            string guest,bool hasCredential,bool waiting,bool busy,string status,bool lastResult,NetworkArenaHistory history,long coins,
            NetworkArenaChestState chests,long chestTime)
        {
            core.Open("Arena");
            arenaInfo=null;
            soulDockLabel=null;
            arenaIslands ??= GameData.Read<ArenaIslandCatalog>("BattleArena/Presentation/ArenaMap/Leagues").leagues;
            const float h=320;
            float w=CampaignView.Width/FirstEpisodePart.EpisodeScale;
            var root=CampaignView.Area(core.screen,"ArenaMap",0,0,w,h);
            root.localScale=Vector3.one*FirstEpisodePart.EpisodeScale;
            float mapScale=Mathf.Max(w/1680f,h/720f);
            var map=CampaignView.Area(root,"Islands",(w-1680*mapScale)/2,(h-720*mapScale)/2,1680,720);
            map.localScale=Vector3.one*mapScale;
            ArenaArt(map,"Clouds",0,0,1680,720);
            var camp=CampaignView.Area(root,"TrainingCamp",0,0,w,h);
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
                core.FirstEpisodePart.EpisodeArt(camp,"MapLabel",x-tagWidth/2,y-20,tagWidth,tagHeight);
                core.FirstEpisodePart.EpisodeModalText(camp,"LeagueName"+n,island.name,x-tagWidth/2+2,y-21,tagWidth-4,tagHeight+2,
                    offset==0?11:offset==1||offset==-1?9:7);
                if(offset==0)
                {
                    ArenaArt(camp,"Flag",x-28,y-6,56,37);
                    core.FirstEpisodePart.EpisodeModalText(camp,"Wins",training.Completed?(history?.self?.rating??0).ToString():
                        "Победы:\n"+training.Wins+"/"+training.RequiredWins,x-28,y-6,56,27,10);
                }
                if(offset==0 && !training.Completed)
                    core.FirstEpisodePart.EpisodeClick(camp,"ArenaTrain",x-65,y-131,130,156,()=>core.ArenaView.ArenaTrain?.Invoke(),
                        training.IsAccessible && !busy);
                else
                    core.FirstEpisodePart.EpisodeClick(camp,"ArenaIsland"+n,x-tagWidth/2,y-63,tagWidth,62,()=>ArenaLeagueInfo(root,w,island));
            }
            var back=core.FirstEpisodePart.EpisodeArt(root,"BlueButton",4,4,25,26);
            core.FirstEpisodePart.EpisodeArt(root,"BackArrow",9,9,15,15); core.FirstEpisodePart.EpisodeClick(root,"Back",4,4,25,26,()=>core.BackRequested?.Invoke(),face:back);
            var close=core.FirstEpisodePart.EpisodeArt(root,"CloseButton",w-29,4,25,26);
            core.FirstEpisodePart.EpisodeArt(root,"Cross",w-24,8,15,16); core.FirstEpisodePart.EpisodeClick(root,"ArenaClose",w-29,4,25,26,()=>core.BackRequested?.Invoke(),face:close);
            ArenaArt(root,"Panel",34,4,108,26);
            core.FirstEpisodePart.EpisodeArt(root,"MapGreen",35,5,24,24);
            core.FirstEpisodePart.EpisodeModalText(root,"Add","+",34,3,25,24,17);
            core.FirstEpisodePart.EpisodeModalText(root,"Coins",coins.ToString(),61,6,53,21,12,TextAnchor.MiddleRight);
            ArenaArt(root,"Coin",117,8,20,17);
            core.GameWindowsPart.WindowButton(root,"ArenaMarket","Магазин","Green",141,4,78,26,()=>core.ArenaView.ArenaMarketRequested?.Invoke(),
                training.Completed && !busy && !waiting);
            var controls=CampaignView.Area(root,"UnratedArena",0,0,w,h);
            if(!training.Completed)
            {
                ArenaArt(camp,"Panel",(w-400)/2,35,400,23);
                string notice=training.IsAccessible?$"Одержите {training.RequiredWins} побед в тренировочном лагере, чтобы открыть PvP сражения.":
                    $"Арена откроется на уровне команды {training.RequiredTeamLevel}.";
                core.FirstEpisodePart.EpisodeModalText(camp,training.IsAccessible?"TrainingNotice":"EntryLevel",notice,(w-392)/2,35,392,23,10,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            }
            else DrawMatchControls(controls,w,squad,guest,hasCredential,waiting,busy,status,history);
            void Side(string id,string art,string caption,float y,Action action,bool enabled)
            {
                var slot=CampaignView.Area(root,id+"Slot",w-50,y,46,46);
                var baseArt=core.FirstEpisodePart.EpisodeArt(slot,"MapGold",0,0,46,46);
                ArenaArt(slot,art,4,0,38,39);
                core.FirstEpisodePart.EpisodeModalText(slot,"Caption",caption,0,31,46,14,10);
                core.FirstEpisodePart.EpisodeClick(slot,id,0,0,46,46,action,enabled,baseArt);
            }
            Side("ArenaLadder","Rating","Рейтинг",31,()=>core.ArenaView.ArenaLadderRequested?.Invoke(),history!=null && !waiting && !busy);
            Side("ArenaPrevious","Replays","Повторы",78,()=>core.ArenaView.ArenaPrevious?.Invoke(),lastResult && !waiting && !busy);
            var shield=ArenaArt(root,"Shield",7,81,29,29);
            core.FirstEpisodePart.EpisodeClick(root,"ArenaInfo",5,79,34,34,()=>ArenaLeagueInfo(root,w,arenaIslands[league]),face:shield);
            core.EpisodeMapPart.OpeningMapButton(root,"Quests","MapQuests","Задания",5,198,46,46,()=>core.CollectionView.QuestsRequested?.Invoke());
            core.EpisodeMapPart.OpeningMapButton(root,"Collection","MapHeroes","Герои",5,260,59,57,()=>core.CollectionView.CollectionRequested?.Invoke());
            core.EpisodeMapPart.OpeningMapButton(root,"Inventory","MapBag","Вещи",74,272,49,44,()=>core.BagSaleView.BagRequested?.Invoke());
            DrawArenaChestDock(root,w,!waiting && !busy,chests,chestTime);
            if(waiting) controls.SetAsLastSibling();
        }

        internal void DrawMatchControls(RectTransform root,float w,FighterCard[] squad,string guest,bool hasCredential,bool waiting,
            bool busy,string status,NetworkArenaHistory history)
        {
            var box=CampaignView.Area(root,"MatchControls",(w-275)/2,35,275,67);
            ArenaArt(box,"Panel",0,0,275,22);
            string mode=history?.self==null || history.self.league<=0 ? "Сетевые бои" : history.self.leagueName+" · "+history.self.rating;
            core.FirstEpisodePart.EpisodeModalText(box,"Mode",mode,2,0,268,18,11);
            bool ranked=history?.self!=null && history.self.league>0;
            if(ranked && !waiting)
            {
                ArenaArt(box,"Panel",0,51,275,22);
                core.FirstEpisodePart.EpisodeModalText(box,"PaidWins",$"Победы с наградой: {history.paidWinsToday} / {history.paidWinLimit}",
                    4,51,138,20,9);
                string threshold=history.nextLeagueRating>0?$"Следующая лига: {history.nextLeagueRating}":"Высшая лига";
                core.FirstEpisodePart.EpisodeModalText(box,"NextLeague",threshold,143,51,128,20,9);
            }
            if(!waiting && !string.IsNullOrWhiteSpace(status))
            {
                float y=ranked?75:58;
                ArenaArt(box,"Panel",0,y,275,20);
                core.FirstEpisodePart.EpisodeModalText(box,"Status",status,4,y,267,20,9);
            }
            if(busy)return;
            if(guest==null && !hasCredential)
            {
                var fieldRoot=CampaignView.Area(box,"Registration",2,22,157,27);fieldRoot.localScale=Vector3.one*.5f;
                var name=core.GuildView.TextInput(fieldRoot,"ArenaName",0,0,307,"Имя игрока");
                core.GameWindowsPart.WindowButton(box,"ArenaRegister","Войти","Green",161,22,111,27,()=>core.ArenaView.ArenaRegister?.Invoke(name.text));
            }
            else if(guest==null) core.GameWindowsPart.WindowButton(box,"ArenaRefresh","Подключиться","Green",54,22,167,27,()=>core.ArenaView.ArenaRefresh?.Invoke());
            else
            {
                core.GameWindowsPart.WindowButton(box,"ArenaUnratedQueue","Без рейтинга","Blue",3,22,132,27,()=>core.ArenaView.ArenaUnratedQueue?.Invoke(),squad.Length>0);
                core.GameWindowsPart.WindowButton(box,"ArenaQueue","Рейтинговый бой","Green",140,22,132,27,()=>core.ArenaView.ArenaQueue?.Invoke(),squad.Length>0);
            }
            core.GameWindowsPart.WindowButton(root,"ArenaEdit","Настроить отряд","Blue",5,125,98,25,()=>core.ArenaView.ArenaEdit?.Invoke(),!busy && !waiting);
            core.FirstEpisodePart.EpisodeModalText(root,"Complete","Лагерь пройден",5,152,98,16,9);
        }

        internal void DrawArenaChestDock(RectTransform root,float w,bool enabled,NetworkArenaChestState chests,long now)
        {
            var dock=CampaignView.Area(root,"Chests",w-396,228,400,90);
            core.ArenaChestView.ChestDockArt(dock,"Tray",0,0,400,90).color=new Color(1,1,1,.7f);
            core.ArenaChestView.ChestDockArt(dock,"Sealed",6,6,76,80);
            core.FirstEpisodePart.EpisodeModalText(dock,"Souls","Сундук душ",8,6,72,15,10);
            CampaignView.Picture(dock,"Chest",17,17,55,52,ArenaChestView.LeagueChestIcon(3));
            var souls=chests?.souls;
            if(souls!=null)
            {
                string label=souls.available==0?ArenaChestView.ChestDuration(souls.nextAtUnixSeconds-now):
                    souls.progress>=souls.required?"Собрать":$"{souls.progress}/{souls.required}";
                soulDockLabel=core.ArenaChestView.DrawArenaSoulBar(dock,souls,9,68,70,15,label);
            }
            core.FirstEpisodePart.EpisodeClick(dock,"ArenaSoulChest",6,6,76,80,()=>core.ArenaView.ArenaSoulChestRequested?.Invoke(),enabled && souls!=null);
            core.ArenaChestView.nextChestChange=long.MaxValue;
            for(int i=0;i<5;i++)
                core.ArenaChestView.DrawArenaChestSlot(dock,chests,i,now,enabled);

            if(chests?.autoAvailable==true)
            {
                core.ArenaChestView.ChestDockArt(root,"AutoPanel",w-144,207,144,22).color=new Color(1,1,1,.7f);
                var check=core.FirstEpisodePart.EpisodeArt(root,"MapLabel",w-142,211,18,16);
                if(chests.autoEnabled) core.FirstEpisodePart.EpisodeModalText(root,"Checked","✓",w-142,209,18,18,12);
                core.FirstEpisodePart.EpisodeModalText(root,"AutoCaption","Открывать автоматически",w-120,209,115,17,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeClick(root,"ChestAuto",w-143,207,141,22,()=>core.ArenaChestView.ArenaChestAutoRequested?.Invoke(!chests.autoEnabled),enabled,check);
            }
        }

        public void UpdateArenaSoulDock(NetworkArenaSoulState state,long now)
        {
            if(soulDockLabel && state.available==0) soulDockLabel.text=ArenaChestView.ChestDuration(state.nextAtUnixSeconds-now);
        }

        internal IllustrationMotionGraphic ArenaIslandGraphic(RectTransform parent,string id,ArenaIsland island,float x,float y,float size)
        {
            var rig=CampaignView.Area(parent,id,x,y,size,size).gameObject.AddComponent<IllustrationMotionGraphic>();
            var clip=GameAssets.Load<TextAsset>("BattleArena/Presentation/ArenaMap/League"+island.id+"Motion");
            rig.Play(clip,core.Art("ArenaMap/League"+island.id+"Atlas"),0,true,island.name);
            return rig;
        }

        public bool CloseArenaLeagueCard()
        {
            if(!arenaInfo) return false;
            CampaignBattleView.Drop(arenaInfo);
            arenaInfo=null;
            return true;
        }

        internal void ArenaLeagueInfo(RectTransform root,float w,ArenaIsland island)
        {
            CloseArenaLeagueCard();
            arenaInfo=CampaignView.Area(root,"ArenaLeagueInfo",0,0,w,320);
            Action dismiss=()=>CloseArenaLeagueCard();
            var shade=CampaignView.Box(arenaInfo,"Shade",0,0,w,320,new Color(0,0,0,.65f));
            CampaignView.ActionOn(shade,dismiss,true).transition=Selectable.Transition.None;
            var panel=CampaignView.Area(arenaInfo,"LeagueCard",(w-388)/2,19.5f,388,281);
            CampaignView.Picture(panel,"Window",0,0,388,281,core.Art("ArenaMap/LeagueCard")).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(panel,"League",$"Арена уровня {island.id}: {island.name}",29,1,330,28,15);
            var close=core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",358,4,25,26);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",363,8,15,16);
            core.FirstEpisodePart.EpisodeClick(panel,"ArenaLeagueClose",358,4,25,26,dismiss,face:close);
            void Arrow(string name,int id,float x)
            {
                if(id<0 || id>=arenaIslands.Length) return;
                var face=ArenaArt(panel,name,x,116,29,49);
                core.FirstEpisodePart.EpisodeClick(panel,"League"+name,x,116,29,49,()=>ArenaLeagueInfo(root,w,arenaIslands[id]),face:face);
            }
            Arrow("Previous",island.id-1,-29);
            Arrow("Next",island.id+1,388);
            const float size=160;
            ArenaIslandGraphic(panel,"LeaguePreview",island,84-island.originX*size/512f,40,size);
            core.FirstEpisodePart.EpisodeModalText(panel,"Common","Общая информация:",168,39,203,17,12,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"LeagueTerms","Мин. рейтинг:",175,58,119,21,11,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"RatingValue",island.enter.ToString(),290,58,52,21,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeArt(panel,"Blades",346,62,17,13);
            core.FirstEpisodePart.EpisodeModalText(panel,"DayLimit","Лимит монет в сутки:",175,79,131,21,11,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"CoinsValue",island.coins==0?"0":$"{island.coins}×{island.paidWins}",291,79,52,21,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
            ArenaArt(panel,"Coin",347,83,15,13);
            core.FirstEpisodePart.EpisodeModalText(panel,"Alliance","Запросы и пожертвования альянса:",168,104,206,17,11,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"Requests","Запросы (каждые 7 часов):",175,123,160,20,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"Donations","Пожертвования (на запрос):",175,147,160,20,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"RequestsValue",island.request.ToString(),335,123,29,20,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(panel,"DonationsValue",island.donate.ToString(),335,147,29,20,11,TextAnchor.MiddleRight,FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(panel,"ChestTitle","Монеты в сундуках",13,173,363,18,12);
            for(int i=0;i<island.chests.Length;i++)
            {
                var chest=island.chests[i];
                float x=19+177*(i/2),y=197+32*(i%2);
                CampaignView.Picture(panel,"LeagueChest"+chest.type,x,y,28,28,ArenaChestView.LeagueChestIcon(chest.type));
                ArenaArt(panel,"Panel",x+30,y,130,29);
                ArenaArt(panel,"Coin",x+39,y+6,17,16);
                core.FirstEpisodePart.EpisodeModalText(panel,"Coins"+chest.type,chest.coins.ToString(),x+58,y,40,27,11,TextAnchor.MiddleLeft);
                if(chest.relicCoins==0) continue;
                ArenaArt(panel,"RelicCoin",x+98,y+6,17,16);
                core.FirstEpisodePart.EpisodeModalText(panel,"Relics"+chest.type,chest.relicCoins.ToString(),x+117,y,39,27,11,TextAnchor.MiddleLeft);
            }
        }
    }

    [Serializable] internal sealed class ArenaIsland
        {
            public int id, enter, coins, paidWins, originX, request, donate;
            public string name;
            public ArenaChestPreview[] chests;
        }

    [Serializable] internal sealed class ArenaChestPreview { public int type, coins, relicCoins; }

    [Serializable] internal sealed class ArenaIslandCatalog { public ArenaIsland[] leagues; }
}
