using System;
using System.Linq;
using BattleArena.CityEvents;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class CityEventView
    {

        readonly CampaignCanvas core;
        internal CityEventView(CampaignCanvas core) => this.core = core;
        public event Action CityMailRequested,CityValorRequested;
        internal RectTransform cityEventButtons,cityValorEntry,mailBody;
        internal Image cityUnreadDot;
        internal RawImage mailTabFace,eventsTabFace;
        internal Text valorClock;
        internal long valorDeadline;

        internal RawImage EventArt(RectTransform parent,string name,string key,float x,float y,float w,float h)
            =>UiWidgets.Picture(parent,name,x,y,w,h,core.Art("CityEvents/"+key));

        public void SetCityEventButtons(bool unread,bool valor)
        {
            if(!cityEventButtons || cityEventButtons.parent!=core.screen)
            {
                cityEventButtons=UiWidgets.Area(core.screen,"CityEventButtons",CampaignCanvas.Width-135,0,135,CampaignCanvas.Height);
                var mail=Icon("CityMail","MailIcon","Сообщения",453,()=>CityMailRequested?.Invoke());
                cityUnreadDot=UiWidgets.Box(mail,"CityMailUnread",87,3,13,13,new Color(.98f,.16f,.10f));
                cityValorEntry=Icon("CityValor","icons_currency_valor_points_common","Одиссея доблести",311,()=>CityValorRequested?.Invoke());
            }
            cityUnreadDot.gameObject.SetActive(unread);
            cityValorEntry.gameObject.SetActive(valor);
            RectTransform Icon(string id,string key,string title,int y,Action open)
            {
                var entry=UiWidgets.Area(cityEventButtons,id+"Entry",0,y,135,123);
                var face=EventArt(entry,id+"Art",key,0,0,113,109);
                core.FirstEpisodePart.EpisodeClick(entry,id,0,0,115,123,open,face:face);
                var titleView=core.UiWidgets.Label(entry,id+"Label",title,0,90,116,26,18,Color.white,TextAnchor.MiddleCenter,true);
                titleView.gameObject.AddComponent<Outline>().effectDistance=new Vector2(1,-1);
                return entry;
            }
        }

        public void ShowCityMail(bool actions,CityInboxLetter[] mail,string opened,
            ValorSeason season,long now,Action back,Action<bool> tab,Action<string> toggle,Action<string> take,Action valor)
        {
            var panel=core.screen && core.screen.name=="CityMail" ? core.screen.Find("Window") as RectTransform : null;
            if(!panel)
            {
                panel=core.GameWindowsPart.OpenGameWindow("CityMail","Mail",480,312,back);
                mailTabFace=(RawImage)core.GameWindowsPart.WindowButton(panel,"MailTab","Почтовый ящик","Tab",8,5,100,27,()=>tab(false)).targetGraphic;
                eventsTabFace=(RawImage)core.GameWindowsPart.WindowButton(panel,"EventsTab","Акции","Tab",108,5,100,27,()=>tab(true)).targetGraphic;
            }
            mailTabFace.texture=core.Art(actions?"Windows/Tab":"Windows/TabActive");
            eventsTabFace.texture=core.Art(actions?"Windows/TabActive":"Windows/Tab");
            if(mailBody && mailBody.parent==panel)
            {
                mailBody.gameObject.SetActive(false);
                global::UnityEngine.Object.Destroy(mailBody.gameObject);
            }
            var p=mailBody=UiWidgets.Area(panel,"MailboxContent",0,0,480,312);
            if(actions)
            {
                if(season==null) core.FirstEpisodePart.EpisodeModalText(p,"EmptyEvents","Нет акций",13,36,454,268,14);
                else
                {
                    var row=EventArt(p,"EventCell","Panel",13,36,454,60);
                    EventArt(p,"ValorIcon","icons_currency_valor_points_common",24,42,46,46);
                    core.FirstEpisodePart.EpisodeModalText(p,"EventName","Одиссея доблести",83,41,230,20,13,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
                    core.FirstEpisodePart.EpisodeModalText(p,"EventEnds","До завершения: "+EventTime(season.start_at+season.length-now),83,62,259,18,10,TextAnchor.MiddleLeft);
                    core.FirstEpisodePart.EpisodeClick(p,"MailValor",13,36,454,60,valor,face:row);
                }
                return;
            }
            if(mail.Length==0){core.FirstEpisodePart.EpisodeModalText(p,"EmptyMail","Нет сообщений",13,36,454,268,14);return;}
            var list=UiWidgets.Area(p,"Letters",13,36,454,268);
            var scroll=list.gameObject.AddComponent<ScrollRect>();
            var viewport=UiWidgets.Area(list,"Viewport",0,0,454,268);
            viewport.gameObject.AddComponent<Image>().color=Color.clear;
            viewport.gameObject.AddComponent<RectMask2D>();
            scroll.viewport=viewport;
            float total=mail.Sum(m=>m.Key==opened?88:48);
            var body=UiWidgets.Area(viewport,"Content",0,0,454,Mathf.Max(268,total));
            scroll.content=body;scroll.horizontal=false;scroll.vertical=true;
            scroll.movementType=ScrollRect.MovementType.Clamped;scroll.scrollSensitivity=24;
            float y=0;
            foreach(var letter in mail)
            {
                bool selected=letter.Key==opened;
                int h=selected?86:46;
                var row=EventArt(body,"Letter"+letter.Key,"Panel",0,y,454,h);
                EventArt(body,"MailEnvelope",selected?"EnvelopeOpen":"Envelope",14,y+(selected?7:13),31,selected?26:16);
                core.FirstEpisodePart.EpisodeModalText(body,"LetterTitle"+letter.Key,letter.Title,56,y+2,270,20,12,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
                var description=core.FirstEpisodePart.EpisodeModalText(body,"LetterBody"+letter.Key,letter.Body,56,y+21,selected?378:282,selected?34:20,10,TextAnchor.UpperLeft);
                description.supportRichText=letter.RichText;
                if(selected && letter.Gold.HasValue)
                {
                    core.FirstEpisodePart.EpisodeArt(body,"Coin",56,y+57,20,20);
                    core.FirstEpisodePart.EpisodeModalText(body,"LetterGold"+letter.Key,letter.Gold.ToString(),80,y+57,76,20,13,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
                }
                if(selected && !string.IsNullOrEmpty(letter.Status))
                    core.FirstEpisodePart.EpisodeModalText(body,"LetterStatus",letter.Status,149,y+56,201,24,10,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeClick(body,"SelectLetter"+letter.Key,0,y,454,h,()=>toggle(letter.Key),face:row);
                if(letter.CanTake)
                    core.GameWindowsPart.WindowButton(body,"TakeLetter"+letter.Key,"Забрать","Green",357,y+(selected?57:9),84,26,()=>take(letter.Key));
                y+=h+2;
            }
        }

        internal 
        static string EventTime(long seconds)
        {
            var t=TimeSpan.FromSeconds(Math.Max(0,seconds));
            return t.Days>0?$"{t.Days}д. {t.Hours}ч.":$"{t.Hours:00}:{t.Minutes:00}:{t.Seconds:00}";
        }

        internal 
        static string ValorItemName(ValorPrize p) => p.type switch
        {
            0=>p.tag=="legend"?"Легендарный сундук":"Сундук",1=>Items.ItemCatalog.Load().TryGetItem(p.id,out var item)?item.Name:"Предмет №"+p.id,
            9=>"Энергия",17=>"Очки атаки",28=>"Знаки",40=>"Камень призыва",41=>"Свитки силы питомцев",
            43=>"Руна",44=>"Мана возвышения",46=>"Эссенция",100=>"Парный сундук",107=>"Бонусные очки способностей",_=>"Награда"
        };

        internal Texture2D ValorIcon(ValorPrize prize)
        {
            if(prize.type==9) return core.Art("FirstEpisode/Energy");
            if(prize.type==43 && prize.choose) return core.Art("CityEvents/add_rune_0"+prize.tag);
            if(prize.type==0 && prize.tag=="legend") return GameAssets.Load<Texture2D>("BattleArena/LeagueChestIcons/legend");
            if(prize.type==1 && Items.ItemCatalog.Load().TryGetItem(prize.id,out var item) && !string.IsNullOrEmpty(item.Icon))
                return GameAssets.Load<Texture2D>("BattleArena/ItemIcons/"+item.Icon);
            string name=prize.type switch{17=>"icons_currency_attackpoints",28=>"icons_currency_skin_coins",
                40=>"icons_currency_pet_coins",41=>"icons_currency_pet_fragments",44=>"icons_currency_paragon_mana",
                46=>"icons_currency_essence",100=>"pair_chest",107=>"skillpoints",_=>null};
            return name==null?null:core.Art("CityEvents/"+name);
        }
        public void ShowValorChest(string profile,long gems,RaidLootRow[] loot,Action close) =>
            core.BossRaidView.ShowChestLoot(profile,45,gems,loot,close,"ValorChest","Одиссея доблести","CloseValorChest","К наградам");

        public void ShowCityValor(ValorSeason season,ValorJournal journal,int level,int selected,long now,Action back,
            Action<int> page,Action<int> inspect,Action<int> claim,Func<int,bool> runePassAtLevel)
        {
            core.Open("CityValor");
            string bg=season.skin=="winter"?"back_winter":season.skin=="halloween"?"back_halloween":"back";
            var background=EventArt(core.screen,"ValorLandscape",bg,0,0,CampaignCanvas.Width,CampaignCanvas.Height);
            CoverDialogArt(background);
            var p=UiWidgets.Area(core.screen,"ValorTree",(CampaignCanvas.Width-480*FirstEpisodePart.EpisodeScale)/2,0,480,320);
            p.localScale=Vector3.one*FirstEpisodePart.EpisodeScale;
            var rules=CityEventCatalog.Load();
            var all=rules.Prizes(season);
            int last=all.Max(r=>r.level);
            level=Mathf.Clamp(level,1,last);
            EventArt(p,"Points","icons_currency_valor_points_common",81,8,30,28);
            core.FirstEpisodePart.EpisodeModalText(p,"ValorPoints",journal.points.ToString(),109,12,42,20,13,TextAnchor.MiddleLeft,CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"ValorTitle","Одиссея доблести",157,1,166,21,15,TextAnchor.MiddleCenter,CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"ValorTier",$"Уровень {level}/{last}",167,24,146,19,12);
            valorDeadline=season.start_at+season.length;
            valorClock=core.FirstEpisodePart.EpisodeModalText(p,"ValorClock",EventTime(valorDeadline-now),319,8,95,22,10);
            var closeFace=core.FirstEpisodePart.EpisodeArt(p,"CloseButton",450,5,25,26);
            core.FirstEpisodePart.EpisodeArt(p,"Cross",455,9,15,16);core.FirstEpisodePart.EpisodeClick(p,"Back",450,5,25,26,back,face:closeFace);
            var prizes=all.Where(r=>r.level==level).OrderBy(r=>r.num).ToArray();
            var positions=rules.treeLayout.Where(w=>w.name.StartsWith("reward_",StringComparison.Ordinal)).ToArray();
            foreach(var line in rules.treeLayout.Where(w=>w.name.StartsWith("line_",StringComparison.Ordinal)))
            {
                var b=line.bounds;
                var texture=b[2]>=b[3]*1.6f?"arrow_straight":line.name.EndsWith("_2",StringComparison.Ordinal)?"arrow_dd":"arrow_du";
                EventArt(p,line.name,texture,b[0],48+b[1],b[2],b[3]);
            }
            for(int i=0;i<prizes.Length && i<positions.Length;i++)
            {
                var reward=prizes[i];var b=positions[i].bounds;
                float x=b[0]+11,y=51+b[1];
                var face=EventArt(p,"PrizeFrame"+reward.num,"cell_gold_frame_w_sh_mask",x,y,50,48);
                bool earned=journal.collected.Contains(reward.num);
                bool reachable=reward.prev_rewards.Length==0 || reward.prev_rewards.Any(journal.collected.Contains);
                bool passLocked=reward.pass_lock && (reward.type!=43 || !runePassAtLevel(reward.level));
                if(!reachable || passLocked) face.color=new Color(.62f,.63f,.68f);
                var icon=ValorIcon(reward);
                if(icon) UiWidgets.Picture(p,"RewardItem"+reward.num,x+10,y+2,29,29,icon,true);
                else core.FirstEpisodePart.EpisodeModalText(p,"RewardName",ValorItemName(reward),x+2,y+2,46,30,9);
                core.FirstEpisodePart.EpisodeModalText(p,"RewardAmount",earned?"✓":"×"+reward.amount,x+4,y+26,43,16,10,TextAnchor.MiddleRight);
                EventArt(p,"Cost","nx_valor_point",x+3,y+44,44,19);
                core.FirstEpisodePart.EpisodeModalText(p,"CostLabel",reward.points.ToString(),x+5,y+44,40,17,9);
                core.FirstEpisodePart.EpisodeClick(p,"ValorPrize"+reward.num,x,y,50,63,()=>inspect(reward.num),face:face);
            }
            if(level>1) core.GameWindowsPart.WindowButton(p,"PreviousTree","‹","Blue",4,284,36,27,()=>page(-1));
            if(level<last) core.GameWindowsPart.WindowButton(p,"NextTree","›","Blue",439,284,36,27,()=>page(1));
            var item=prizes.FirstOrDefault(n=>n.num==selected);
            if(item!=null)
            {
                var popup=EventArt(p,"SelectedPrize","Panel",107,101,266,101);popup.raycastTarget=true;
                core.FirstEpisodePart.EpisodeModalText(p,"RewardDetails",ValorItemName(item)+" ×"+item.amount,112,109,256,20,13,TextAnchor.MiddleCenter,CampaignCanvas.Gold);
                string text=journal.collected.Contains(item.num)?"Получено":item.pass_lock?"Требуется пропуск":item.points+" очков доблести";
                core.FirstEpisodePart.EpisodeModalText(p,"RewardCondition",text,117,132,247,19,11);
                core.GameWindowsPart.WindowButton(p,"CloseValorReward","Закрыть","Blue",135,164,92,26,()=>inspect(0));
                core.GameWindowsPart.WindowButton(p,"TakeValorReward","Забрать","Green",245,164,92,26,()=>claim(item.num),global::BattleArena.Progression.CityEventProgress.CanBuyValor(journal,item));
            }
        }

        internal 
        static void CoverDialogArt(RawImage image)
        {
            if(!image || !image.texture) return;
            float imageRatio=(float)image.texture.width/image.texture.height;
            float viewRatio=CampaignCanvas.Width/CampaignCanvas.Height;
            if(imageRatio>viewRatio){float w=viewRatio/imageRatio;image.uvRect=new Rect((1-w)/2,0,w,1);}
            else {float h=imageRatio/viewRatio;image.uvRect=new Rect(0,(1-h)/2,1,h);}
        }
        public bool TickCityValor(long now)
        {
            if(valorClock) valorClock.text=EventTime(valorDeadline-now);
            return now<=valorDeadline;
        }
    }
}
