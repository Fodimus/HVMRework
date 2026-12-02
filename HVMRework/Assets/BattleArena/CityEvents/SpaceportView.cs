using System;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace BattleArena.Presentation
{
    internal sealed class SpaceportView
    {

        readonly CampaignView core;
        internal SpaceportView(CampaignView core) => this.core = core;
        internal         static readonly string[] PortTiers={"Норма","Трудный","Эксперт"};

        public void ShowSpaceportGate(int level,Action back)
        {
            var p=core.GameWindowsPart.OpenGameWindow("SpaceportGate","Sale",245,183,back);
            core.FirstEpisodePart.EpisodeModalText(p,"PortTitle","Космопорт",15,4,197,24,14,TextAnchor.MiddleCenter,CampaignView.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"RequiredLevel",$"Будет доступно на {level} уровне команды.",15,53,215,62,13);
            core.GameWindowsPart.WindowButton(p,"ClosePortGate","Закрыть","Blue",76,132,94,29,back);
        }

        public void ShowSpaceportLevels(CityEventCatalog rules,int max,int active,int tier,int preview,Action close,
            Action<int> tab,Action<int> select,Action<int> start)
        {
            var p=core.GameWindowsPart.OpenGameWindow("SpaceportLevels","PortLevels",473,285,close);
            int unlocked=rules.flights.Last(f=>f.id<=max).spaceport_complexity;
            for(int i=1;i<=3;i++)
            {
                int n=i;
                core.GameWindowsPart.WindowButton(p,"PortTier"+n,PortTiers[n-1],n==tier?"TabActive":"Tab",8+74*(i-1),5,74,27,()=>tab(n));
            }
            var flights=rules.flights.Where(f=>f.spaceport_complexity==tier).ToArray();
            var area=CampaignView.Area(p,"LevelList",8,41,457,239);
            var scroll=area.gameObject.AddComponent<ScrollRect>();
            var vp=CampaignView.Area(area,"Viewport",0,0,457,239);
            vp.gameObject.AddComponent<Image>().color=Color.clear;vp.gameObject.AddComponent<RectMask2D>();
            scroll.viewport=vp;scroll.horizontal=true;scroll.vertical=false;scroll.scrollSensitivity=38;
            scroll.movementType=ScrollRect.MovementType.Clamped;
            var body=CampaignView.Area(vp,"Content",0,0,Math.Max(457,146*flights.Length),239);scroll.content=body;
            for(int i=0;i<flights.Length;i++)
            {
                var f=flights[i];float x=i*146;
                core.CityEventView.EventArt(body,"PortCard"+f.id,"Panel",x,5,142,229);
                core.FirstEpisodePart.EpisodeModalText(body,"PortLevel"+f.id,"Уровень "+(i+1),x+14,9,116,14,12,TextAnchor.MiddleCenter,CampaignView.Gold);
                core.FirstEpisodePart.EpisodeModalText(body,"Rewards","Награда",x+14,23,116,14,11);
                core.CityEventView.EventArt(body,"PrizePanel","nx_common_panel_line",x+4,39,134,88);
                var chests=f.opponents.GroupBy(o=>o.chest_type_name).ToArray();
                float slot=132f/chests.Length;
                for(int j=0;j<chests.Length;j++)
                {
                    string[] parts=chests[j].Key.Split('_');
                    string icon="chest_"+parts[1]+"_"+(parts[0]=="money"?"gold":"spaceport_coins");
                    float left=x+5+j*slot;
                    core.CityEventView.EventArt(body,"Chest"+j,icon,left+(slot-30)/2,41,30,28);
                    core.FirstEpisodePart.EpisodeModalText(body,"ChestCount","×"+chests[j].Count(),left,67,slot,14,9);
                }
                core.FirstEpisodePart.EpisodeModalText(body,"Guaranteed","Сетевой сундук",x+5,85,132,12,9);
                core.FirstEpisodePart.EpisodeModalText(body,"ChestType",PortChest(f.final_chest_type_name),x+5,99,132,22,10);
                core.FirstEpisodePart.EpisodeModalText(body,"BonusTitle","Бонус за завершение",x+4,131,134,15,10);
                core.CityEventView.EventArt(body,"BonusPanel","nx_common_panel_line",x+4,153,134,26);
                core.FirstEpisodePart.EpisodeArt(body,"Coin",x+23,157,15,16);
                core.FirstEpisodePart.EpisodeModalText(body,"PortBonus",f.bonus_gold.ToString("N0"),x+42,154,80,22,11);
                core.FirstEpisodePart.EpisodeModalText(body,"OpponentCount",$"Соперников: {f.opponents.Length}",x+4,180,134,15,10);
                bool canChoose=f.id==max && f.id!=active && tier<=unlocked;
                core.GameWindowsPart.WindowButton(body,"ShowFlight"+f.id,canChoose?"Выбрать":"Подробнее",canChoose?"Green":"Blue",
                    x+20,199,102,28,()=>select(f.id));
            }
            if(preview==0)
            {
                Canvas.ForceUpdateCanvases();
                float offset=Mathf.Max(0,Array.FindIndex(flights,f=>f.id==max)*146f);
                body.anchoredPosition=new Vector2(-Mathf.Min(offset,Mathf.Max(0,body.rect.width-457)),0);
                return;
            }
            var selected=flights.FirstOrDefault(f=>f.id==preview);
            if(selected==null) return;
            var block=CampaignView.Box(p,"LevelShade",0,0,473,285,new Color(0,0,0,.64f));block.raycastTarget=true;
            core.CityEventView.EventArt(p,"PortDetails","Panel",102,66,268,151).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(p,"FlightTitle","Уровень сложности "+(Array.IndexOf(flights,selected)+1),110,76,252,22,14,TextAnchor.MiddleCenter,CampaignView.Gold);
            bool launch=selected.id==max && selected.id!=active && tier<=unlocked;
            string details=selected.id==active?"Текущая экспедиция.":selected.id<max?"Экспедиция пройдена.":
                "Требуется полностью завершить экспедицию на предыдущем уровне сложности.";
            core.FirstEpisodePart.EpisodeModalText(p,"FlightDetails",launch?$"Тренировочная экспедиция. Секторов: {selected.opponents.Length}. Бонус: {selected.bonus_gold:N0} золота.":details,118,99,236,61,11);
            core.GameWindowsPart.WindowButton(p,"CancelFlight","Назад","Blue",124,176,90,27,()=>select(0));
            core.GameWindowsPart.WindowButton(p,"StartFlight","Выбрать","Green",248,176,97,27,()=>start(selected.id),launch);
        }

        internal static string PortChest(string key)=> key switch
        {
            "spaceport_silver" or "spaceport_silver_shop"=>"Серебряный сундук экспедиции",
            "spaceport_gold" or "spaceport_gold_shop"=>"Золотой сундук экспедиции",
            "spaceport_royal" or "spaceport_royal_shop"=>"Королевский сундук экспедиции",
            "spaceport_bronze"=>"Бронзовый сундук экспедиции",
            "money_bronze"=>"Бронзовый сундук сокровищ",
            "money_silver" or "money_silver_shop"=>"Серебряный сундук сокровищ",
            "money_gold" or "money_gold_shop"=>"Золотой сундук сокровищ",_=>"Сундук"
        };

        public void ShowSpaceportMap(Expedition flight,int offset,SpaceportTerritories territories,long coins,int selected,
            string opponentName,Texture2D avatar,FighterCard[] enemies,Action close,Action<int> inspect,Action levels,Action squad,
            bool online=false,string status=null,string sourceLabel=null)
        {
            core.Open("Spaceport");
            var land=core.CityEventView.EventArt(core.screen,"ExpeditionLandscape","Spaceport",0,0,CampaignView.Width,CampaignView.Height);
            float visible=CampaignView.Width/CampaignView.Height/((float)land.texture.width/land.texture.height);
            land.uvRect=new Rect(Mathf.Clamp01(offset/26f)*(1-visible),0,visible,1);
            var p=CampaignView.Area(core.screen,"Expedition",(CampaignView.Width-480*FirstEpisodePart.EpisodeScale)/2,0,480,320);p.localScale=Vector3.one*FirstEpisodePart.EpisodeScale;
            core.CityEventView.EventArt(p,"CoinsPanel","nx_common_panel_line",27,5,90,26);
            core.CityEventView.EventArt(p,"Currency","icons_currency_spaceport_coins",88,6,22,22);
            core.FirstEpisodePart.EpisodeModalText(p,"PortCurrency",coins.ToString(),35,6,47,23,12,TextAnchor.MiddleRight);
            core.GameWindowsPart.WindowButton(p,"PortRouteLevels","Уровни","Green",141,4,94,28,levels);
            core.CityEventView.EventArt(p,"PortHeader","nx_common_panel_line",247,5,136,26);
            core.FirstEpisodePart.EpisodeModalText(p,"PortHeading",(online?"Сеть":"Тренировка")+" · ур. "+flight.id,249,5,132,26,12);
            var closeFace=core.FirstEpisodePart.EpisodeArt(p,"CloseButton",450,5,25,26);
            core.FirstEpisodePart.EpisodeArt(p,"Cross",455,9,15,16);core.FirstEpisodePart.EpisodeClick(p,"Back",450,5,25,26,close,face:closeFace);
            int count=flight.opponents.Length;
            var bounds=CampaignView.Area(p,"HexMap",15,43,450,201);
            var borders=bounds.gameObject.AddComponent<SpaceportBorders>();borders.SetMap(territories);
            void Actor(string key,string name,float x,float y,float w,float h)
            {
                var face=core.CityEventView.EventArt(bounds,name,key,x,y,w,h);face.raycastTarget=false;
                int countFrames=key=="spaceship"?31:30;
                DialogPortraitsPart.PlayDialogPortrait(face,countFrames,countFrames/30d,false,0,6,new Rect(0,0,1,1), cancel: core.destroyCancellationToken).Forget();
            }
            foreach(int sector in Enumerable.Range(0,count+1).OrderBy(s=>territories.Markers[s]/flight.map_size))
            {
                var marker=borders.Cell(territories.Markers[sector]);
                float x=marker.x,y=marker.y;
                if(sector==0) {Actor("spaceship","PlayerShip",x-23,y-35,46,49);continue;}
                var enemy=flight.opponents[sector-1];
                Actor("platform","Platform"+enemy.opponent_id,x-19,y-37,38,66);
                if(!territories.Cleared[sector]) Actor("flag","EnemyFlag"+enemy.opponent_id,x-7,y-39,22,37);
                var label=core.FirstEpisodePart.EpisodeModalText(bounds,"EnemyNumber"+enemy.opponent_id,enemy.opponent_id.ToString(),x-9,y-6,18,15,9);
                label.color=territories.Cleared[sector]?Color.cyan:territories.Reachable[sector]?CampaignView.Gold:Color.white;
                core.FirstEpisodePart.EpisodeClick(bounds,"PortOpponent"+enemy.opponent_id,x-15,y-23,30,34,()=>inspect(enemy.opponent_id));
            }
            core.CityEventView.EventArt(p,"FinalChest","Panel",300,253,175,62);
            int victories=territories.Cleared.Count(c=>c)-1;
            core.FirstEpisodePart.EpisodeModalText(p,"FinalPrize",$"Секторы: {victories} / {count}",308,258,158,18,12,TextAnchor.MiddleLeft,CampaignView.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"VictoryCondition",$"Бонус: {flight.bonus_gold:N0} золота.",309,277,152,28,10,TextAnchor.MiddleLeft);
            if(selected==0) return;
            var shade=CampaignView.Box(p,"CandidateShade",0,0,480,320,new Color(0,0,0,.6f));shade.raycastTarget=true;
            var sheet=CampaignView.Area(p,"OpponentInfo",60.5f,22,359,276);
            core.GameWindowsPart.WindowArt(sheet,"PortOpponent",0,0,359,276).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(sheet,"SectorHeader",(online?"Сетевая экспедиция":"Тренировочный бой")+" · сектор "+selected,15,4,325,27,14,TextAnchor.MiddleCenter,CampaignView.Gold);
            bool accessible=territories.Reachable[selected] && !territories.Cleared[selected];
            bool canFight=accessible && enemies?.Length>0;
            if(canFight)
            {
                if(avatar) CampaignView.Picture(sheet,"PortTrainer",21,48,64,64,avatar,true);
                core.FirstEpisodePart.EpisodeArt(sheet,"HeroFrame",20,47,66,66);
                core.FirstEpisodePart.EpisodeModalText(sheet,"OpponentStatus",opponentName,90,48,230,17,12,TextAnchor.MiddleLeft,CampaignView.Gold);
                core.FirstEpisodePart.EpisodeModalText(sheet,"OpponentSource",sourceLabel??(online?"Опубликованный отряд игрока":"Отряд тренировочного лагеря"),90,67,243,52,11,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(sheet,"EnemyCaption","Противники",19,133,145,14,11,TextAnchor.MiddleLeft);
                core.CityEventView.EventArt(sheet,"EnemyLine","nx_common_panel_line",19,165,321,26);
                for(int i=0;i<enemies.Length;i++)
                {
                    var card=enemies[i];
                    float x=25+55*i;
                    CampaignView.Picture(sheet,"PortEnemy"+card.Id,x,151,43,43,card.Portrait,true);
                    core.FirstEpisodePart.EpisodeArt(sheet,"HeroFrame",x-1,150,45,45);
                    core.FirstEpisodePart.EpisodeModalText(sheet,"HeroLevel",card.Detail,x-2,195,47,15,9);
                }
                var fight=core.FirstEpisodePart.EpisodeArt(sheet,"FightButton",266,222,80,41);
                core.FirstEpisodePart.EpisodeArt(sheet,"Blades",296,231,24,20);
                core.FirstEpisodePart.EpisodeClick(sheet,"PortPracticeSquad",266,222,80,41,squad,face:fight);
            }
            else core.FirstEpisodePart.EpisodeModalText(sheet,"OpponentStatus",territories.Cleared[selected]?"Сектор пройден.":accessible?status:"Исследуйте соседний сектор.",
                20,55,319,48,12);
            if(online && accessible && !canFight)
                core.GameWindowsPart.WindowButton(sheet,"PortFindAgain","Обновить","Blue",235,223,110,34,()=>inspect(selected));
            var cross=core.FirstEpisodePart.EpisodeArt(sheet,"CloseButton",330,4,25,26);
            core.FirstEpisodePart.EpisodeArt(sheet,"Cross",335,9,15,16);core.FirstEpisodePart.EpisodeClick(sheet,"CloseOpponent",330,4,25,26,()=>inspect(0),face:cross);
        }

        public void ShowPortBattleResult(bool victory,bool draw,int stars,string sector,string reward,FighterCard[] allies,
            string opponent,FighterCard[] enemies,Action close)
        {
            var p=core.GameWindowsPart.OpenGameWindow("SpaceportResult","PortResult",480,320,close);
            string title=victory?"Победа":draw?"Ничья":"Поражение";
            core.ArenaMapView.ArenaArt(p,victory?"Victory":"Defeat",42,0,395,54);
            core.FirstEpisodePart.EpisodeModalText(p,"PortResultTitle",title,42,1,395,43,20);
            for(int i=0;i<3;i++) core.FirstEpisodePart.EpisodeArt(p,i<stars?"BigStar":"EmptyStar",173+46*i,i==1?37:39,40,40);
            void Team(int x,string name,FighterCard[] members)
            {
                core.FirstEpisodePart.EpisodeModalText(p,"TeamName",name,x+4,88,212,27,13,TextAnchor.MiddleCenter,CampaignView.Gold);
                core.CityEventView.EventArt(p,"TeamLine","nx_common_panel_line",x+6,148,208,26);
                for(int i=0;i<members.Length;i++)
                {
                    int pos=x+10+i*40;
                    CampaignView.Picture(p,"Fighter"+members[i].Id,pos,140,36,36,members[i].Portrait,true);
                    core.FirstEpisodePart.EpisodeArt(p,"HeroFrame",pos-1,139,38,38);
                    core.FirstEpisodePart.EpisodeModalText(p,"HeroLevel",members[i].Detail,pos-1,178,38,12,8);
                }
            }
            Team(13,"Ваш отряд",allies);Team(247,opponent,enemies);
            core.FirstEpisodePart.EpisodeArt(p,"Blades",228,108,24,20);
            core.FirstEpisodePart.EpisodeModalText(p,"PortResultSector",sector,30,199,420,22,12,TextAnchor.MiddleCenter,CampaignView.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"PortResultReward",reward,24,220,432,52,12);
            var next=core.FirstEpisodePart.EpisodeArt(p,"GoldButton",347,279,118,28);
            core.FirstEpisodePart.EpisodeModalText(p,"NextLabel","На карту",347,279,118,27,12);
            core.FirstEpisodePart.EpisodeClick(p,"PortResultClose",347,279,118,28,close,face:next);
        }
    }
}
