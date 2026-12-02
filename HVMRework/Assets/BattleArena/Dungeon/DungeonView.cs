using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class DungeonMilestoneCard
    {
        public int Floor;
        public string Rewards;
        public Texture2D Icon;
        public bool Ready, Claimed;
    }

    public sealed class DungeonEnemyCard
    {
        public string Name;
        public int Level, Stars;
        public float HealthFraction;
        public Texture2D Portrait;
    }

    public sealed class DungeonChestCard
    {
        public string Reward;
        public Texture2D Icon;
        public int Price;
        public bool Opened, Affordable;
    }

    internal sealed class DungeonView
    {

        readonly CampaignView core;
        internal DungeonView(CampaignView core) => this.core = core;
        public event Action DungeonGateRequested, DungeonSquadRequested, DungeonChestsRequested, DungeonMarketRequested;
        public event Action<int> DungeonMilestoneRequested, DungeonMilestonePageRequested, DungeonAdvanceRequested;
        public event Action<int,int,int> DungeonChestRequested;
        public event Action DungeonResultAccepted;
        public event Action DungeonResetRequested, DungeonResetCancelled;
        public event Action<int,int,int> DungeonResetAccepted;

        internal void DungeonBackdrop(string screenName, string background, string title, string wallet)
        {
            core.Open(screenName);
            CampaignView.Picture(core.screen,"DungeonBackdrop",0,0,CampaignView.Width,CampaignView.Height,core.Art("Dungeon/"+background),true);
            core.TopBar(title,wallet,true);
        }

        internal void DungeonWallet(RectTransform parent, long coins, float x, float y)
        {
            var wallet=CampaignView.Box(parent,"DungeonWallet",x,y,230,54,CampaignView.Navy).rectTransform;
            CampaignView.Picture(wallet,"Coin",13,8,38,38,core.Art("Dungeon/Coin"));
            core.Label(wallet,"DungeonCoins",coins.ToString("N0"),61,0,149,54,23,CampaignView.Gold,TextAnchor.MiddleLeft,true);
        }

        public void ShowDungeonHub(string wallet, long coins, int floor, bool hasFloor, bool cleared, bool unlocked,
            int requiredLevel, DungeonMilestoneCard[] milestones, int page, int pages, string notice, Texture2D[] team)
        {
            DungeonBackdrop("DungeonHub","Hall","Подземелье",wallet);
            CampaignView.Picture(core.screen,"PortalIllustration",635,88,723,488,core.Art("Dungeon/Portal"));
            if (hasFloor && unlocked)
            {
                var portal=CampaignView.Box(core.screen,"DungeonPortal",782,96,441,459,Color.clear);
                CampaignView.ActionOn(portal,()=> { if (cleared) DungeonChestsRequested?.Invoke(); else DungeonGateRequested?.Invoke(); },true);
            }
            DungeonWallet(core.screen,coins,46,108);
            if (unlocked && DungeonMarketRequested!=null)
                core.ActionButton(core.screen,"DungeonMarket","Магазин",290,108,180,54,()=>DungeonMarketRequested?.Invoke());
            if (unlocked)
                core.ActionButton(core.screen,"DungeonLeaders","Рейтинг",483,108,162,54,()=>core.DungeonLeaderboardView.DungeonLeadersRequested?.Invoke());
            if (unlocked && team.Length>0)
            {
                var party=CampaignView.Box(core.screen,"DungeonCurrentTeam",46,219,Mathf.Max(205,team.Length*90+27),143,CampaignView.Panel).rectTransform;
                core.Label(party,"Title","Отряд",13,1,183,39,21,CampaignView.Paper,bold:true);
                for(int i=0;i<team.Length;i++) core.Portrait(party,13+i*90,43,78,team[i]);
            }
            var floorPanel=CampaignView.Box(core.screen,"FloorPanel",46,394,591,155,CampaignView.Panel).rectTransform;
            core.Label(floorPanel,"DungeonFloor",$"Этаж {floor}",
                21,9,548,61,40,CampaignView.Paper,bold:true);
            if (!unlocked)
                core.Label(floorPanel,"DungeonLocked",$"Откроется на {requiredLevel}-м уровне команды",22,79,546,50,24,CampaignView.Muted);
            else if (hasFloor)
                core.ActionButton(floorPanel,cleared ? "DungeonOpenChests" : "DungeonGateOpen",cleared ? "К сундукам" : "Войти в портал",
                    21,78,386,55,()=> { if (cleared) DungeonChestsRequested?.Invoke(); else DungeonGateRequested?.Invoke(); },true,true);
            else core.Label(floorPanel,"DungeonFloorLimit","Все доступные этажи пройдены",22,79,546,50,24,CampaignView.Muted);
            var rail=CampaignView.Box(core.screen,"DungeonMilestones",32,571,1376,216,CampaignView.Panel).rectTransform;
            core.Label(rail,"MilestoneTitle","Награды за этажи",20,9,430,46,29,CampaignView.Paper,bold:true);
            if (!string.IsNullOrEmpty(notice))
                core.Label(rail,"DungeonNotice",notice,450,9,873,46,21,CampaignView.Gold,TextAnchor.MiddleRight,true);
            for (int i=0;i<milestones.Length;i++)
            {
                var card=milestones[i];
                var cell=CampaignView.Box(rail,"DungeonMilestoneCard"+card.Floor,68+i*414,68,401,116,CampaignView.PanelLight).rectTransform;
                if (card.Icon) CampaignView.Picture(cell,"RewardArt",12,17,74,74,card.Icon,true);
                core.Label(cell,"Floor",$"Этаж {card.Floor}",97,6,287,35,22,CampaignView.Paper,bold:true);
                core.Label(cell,"Reward",card.Rewards,97,39,287,31,19,CampaignView.Paper);
                if (card.Ready && !card.Claimed)
                    core.ActionButton(cell,"DungeonMilestone"+card.Floor,"Забрать",96,73,232,36,
                        ()=>DungeonMilestoneRequested?.Invoke(card.Floor),true,true);
                else core.Label(cell,"Status",card.Claimed?"Получено":"За прохождение этажа",97,74,287,30,17,
                    card.Claimed?CampaignView.Gold:CampaignView.Muted);
            }
            if (page>0) core.ActionButton(rail,"DungeonMilestonePrevious","‹",7,90,48,66,
                ()=>DungeonMilestonePageRequested?.Invoke(page-1));
            if (page+1<pages) core.ActionButton(rail,"DungeonMilestoneNext","›",1317,90,48,66,
                ()=>DungeonMilestonePageRequested?.Invoke(page+1));
        }

        public void ShowDungeonGate(string wallet, long coins, int number, int cost, int victoryCoins,
            DungeonEnemyCard[] enemies, bool enoughEnergy)
        {
            DungeonBackdrop("DungeonGate","Hall",$"Подземелье · этаж {number}",wallet);
            var panel=CampaignView.Box(core.screen,"GatePanel",94,138,1252,564,CampaignView.Panel).rectTransform;
            DungeonWallet(panel,coins,991,22);
            core.Label(panel,"Title","Противники",34,18,758,57,34,CampaignView.Paper,bold:true);
            int count=enemies.Length;
            float cellWidth=Mathf.Min(212,1149f/Math.Max(1,count));
            for (int i=0;i<count;i++)
            {
                var enemy=enemies[i];
                var cell=CampaignView.Box(panel,"DungeonEnemy"+i,34+i*(cellWidth+12),102,cellWidth,233,CampaignView.PanelLight).rectTransform;
                var face=core.Portrait(cell,(cellWidth-108)/2,12,108,enemy.Portrait);
                if (enemy.HealthFraction<=0) face.color=new Color(.45f,.45f,.45f);
                core.Label(cell,"Name",enemy.Name,5,125,cellWidth-10,36,23,CampaignView.Paper,TextAnchor.MiddleCenter,true);
                core.Label(cell,"Details",$"Ур. {enemy.Level}  ·  {enemy.Stars} ★",5,161,cellWidth-10,33,20,CampaignView.Gold,TextAnchor.MiddleCenter);
                var hp=CampaignView.Box(cell,"EnemyHealth",13,205,cellWidth-26,11,CampaignView.Navy).rectTransform;
                CampaignView.Box(hp,"Remaining",0,0,(cellWidth-26)*Mathf.Clamp01(enemy.HealthFraction),11,CampaignView.HealthGreen);
                if (enemy.HealthFraction<=0)
                    core.Label(cell,"Defeated","Побеждён",5,192,cellWidth-10,33,17,CampaignView.Muted,TextAnchor.MiddleCenter,true);
            }
            CampaignView.Picture(panel,"GatePrize",36,365,77,77,core.Art("Dungeon/ChestClosed"));
            core.Label(panel,"ChestTitle","Сундуки за пройденный этаж",128,362,575,44,25,CampaignView.Paper,bold:true);
            core.Label(panel,"DungeonGateCoins",$"За урон · до {victoryCoins} монет Подземелья",128,411,647,33,20,CampaignView.Gold);
            core.Label(panel,"DungeonGateCost",enoughEnergy ? $"Вход · {cost} энергии" : $"Для входа нужно {cost} энергии",
                784,386,433,47,23,enoughEnergy?CampaignView.Paper:CampaignView.Gold,TextAnchor.MiddleRight,true);
            core.ActionButton(panel,"DungeonChooseSquad","Выбрать отряд",806,467,410,64,
                ()=>DungeonSquadRequested?.Invoke(),true,true);
        }

        public void ShowDungeonRoster(string wallet, int floor, FighterCard[] heroes, float[] health, float[] energy,
            int energyCost, bool canFight, bool canReset)
        {
            float prior=core.screenType=="DungeonSquad" && core.CampaignMenuView.rosterScroll ? core.CampaignMenuView.rosterScroll.verticalNormalizedPosition : 1;
            DungeonBackdrop("DungeonSquad","Hall","Выбор отряда",wallet);
            var team=CampaignView.Box(core.screen,"DungeonParty",40,114,446,658,CampaignView.Panel).rectTransform;
            core.Label(team,"Floor",$"Подземелье · этаж {floor}",19,19,409,56,33,CampaignView.Paper,bold:true);
            int selected=0;
            for(int i=0;i<heroes.Length;i++)
            {
                var hero=heroes[i];
                if(!hero.Selected) continue;
                var row=CampaignView.Box(team,"DungeonSelected"+hero.Id,17,96+selected*73,411,66,CampaignView.PanelLight);
                core.Portrait(row.rectTransform,6,4,58,hero.Portrait);
                core.Label(row.rectTransform,"Name",hero.Name,79,7,275,52,23,CampaignView.Paper,bold:true);
                core.Label(row.rectTransform,"Remove","−",366,7,32,52,27,CampaignView.Gold);
                CampaignView.ActionOn(row,()=>core.FighterToggled?.Invoke(hero.Id),true);
                selected++;
            }
            if (selected==0)
                core.Label(team,"Empty","Выберите живого героя",19,105,409,58,24,CampaignView.Muted);
            core.Label(team,"PartyCount",$"В отряде {selected} / 5",19,475,409,42,25,CampaignView.Gold);
            if (canReset)
                core.ActionButton(team,"DungeonReset","Обновить отряды",17,525,411,47,()=>DungeonResetRequested?.Invoke());
            core.ActionButton(team,"StartBattle",$"В бой · {energyCost} энергии",17,585,411,55,()=>core.FightRequested?.Invoke(),canFight,true);
            var roster=CampaignView.Box(core.screen,"DungeonRoster",507,114,895,658,CampaignView.Panel).rectTransform;
            core.Label(roster,"Title","Герои",21,14,660,54,30,CampaignView.Paper,bold:true);
            core.CampaignMenuView.rosterScroll=core.Scroll(roster,"RosterScroll",17,77,857,562,Mathf.CeilToInt(heroes.Length/4f)*179);
            for(int i=0;i<heroes.Length;i++)
            {
                var hero=heroes[i];
                bool alive=health[i]>0;
                var cell=CampaignView.Box(core.CampaignMenuView.rosterScroll.content,"Hero"+hero.Id,i%4*213,i/4*179,202,168,
                    hero.Selected?CampaignView.Teal:alive?CampaignView.PanelLight:CampaignView.Navy);
                var portrait=core.Portrait(cell.rectTransform,62,7,78,hero.Portrait);
                if (!alive) portrait.color=new Color(.45f,.45f,.45f);
                core.Label(cell.rectTransform,"Name",hero.Name,4,88,194,29,21,CampaignView.Paper,TextAnchor.MiddleCenter,true);
                core.Label(cell.rectTransform,"Details",alive?hero.Detail:"Мёртв",4,116,194,22,16,alive?CampaignView.Muted:CampaignView.Gold,TextAnchor.MiddleCenter);
                var hp=CampaignView.Box(cell.rectTransform,"Health",14,149,88,7,CampaignView.Navy).rectTransform;
                CampaignView.Box(hp,"Value",0,0,88*Mathf.Clamp01(health[i]),7,CampaignView.HealthGreen);
                core.Label(cell.rectTransform,"Energy",$"{energy[i]:0} эн.",106,138,82,24,15,CampaignView.EnergyBlue,TextAnchor.MiddleRight);
                CampaignView.ActionOn(cell,()=>core.FighterToggled?.Invoke(hero.Id),alive && (hero.Selected || selected<5));
            }
            core.CampaignMenuView.rosterScroll.verticalNormalizedPosition=prior;
        }

        public void ShowDungeonResetPrompt(string wallet,int floor,int revision,int price,bool allowed,long freeAt)
        {
            DungeonBackdrop("DungeonResetPrompt","Hall","Обновление отрядов",wallet);
            var panel=CampaignView.Box(core.screen,"ResetPanel",289,191,862,389,CampaignView.Panel).rectTransform;
            core.Label(panel,"Title",$"Обновить этаж {floor}?",26,18,810,66,37,CampaignView.Paper,TextAnchor.MiddleCenter,true);
            core.Label(panel,"ResetDescription","Погибшие герои воскреснут. Энергия героев обнулится, все противники получат полное здоровье.",
                54,101,754,115,27,CampaignView.Paper,TextAnchor.MiddleCenter);
            string priceText=price==0?"Бесплатно":allowed?$"Стоимость · {price} кристаллов":$"Недостаточно кристаллов · нужно {price}";
            if (price>0 && freeAt>0)
                priceText+="    ·    Бесплатное обновление в "+DateTimeOffset.FromUnixTimeSeconds(freeAt).UtcDateTime.ToString("HH:mm")+" UTC";
            core.Label(panel,"ResetPrice",priceText,37,220,788,57,24,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            core.ActionButton(panel,"DungeonResetCancel","Отмена",52,302,336,59,()=>DungeonResetCancelled?.Invoke());
            core.ActionButton(panel,"DungeonResetConfirm","Обновить",426,302,383,59,()=>DungeonResetAccepted?.Invoke(floor,revision,price),allowed,true);
        }

        public void ShowDungeonBattleResult(string wallet, int floor, bool won, float damage, float fraction,
            long coins, long experience, int returnedEnergy)
        {
            DungeonBackdrop("DungeonResult","Hall",$"Подземелье · этаж {floor}",wallet);
            var panel=CampaignView.Box(core.screen,"ResultPanel",273,151,894,505,CampaignView.Panel).rectTransform;
            CampaignView.Picture(panel,"Banner",160,18,574,96,core.Art("Interface/"+(won?"Victor":"Defeat")));
            core.Label(panel,"Outcome",won?"Победа":"Поражение",170,29,554,66,41,CampaignView.Navy,TextAnchor.MiddleCenter,true);
            core.Label(panel,"DungeonResultDamage",$"Нанесено урона  {damage:N0}",55,140,776,66,34,CampaignView.Paper,TextAnchor.MiddleCenter,true);
            var bar=CampaignView.Box(panel,"FloorDamageBar",83,228,728,24,CampaignView.Navy).rectTransform;
            CampaignView.Box(bar,"Progress",0,0,728*Mathf.Clamp01(fraction),24,CampaignView.Teal);
            core.Label(panel,"DungeonResultProgress",$"{Mathf.Clamp01(fraction)*100:0} %",322,256,250,36,23,CampaignView.Gold,TextAnchor.MiddleCenter);
            CampaignView.Picture(panel,"ResultCoin",171,318,41,41,core.Art("Dungeon/Coin"));
            core.Label(panel,"DungeonResultCoins",$"Монеты  +{coins:N0}",223,311,278,53,25,CampaignView.Gold,TextAnchor.MiddleLeft,true);
            core.Label(panel,"DungeonResultExperience",$"Опыт команды  +{experience:N0}",492,311,340,53,25,CampaignView.Paper,TextAnchor.MiddleLeft,true);
            if (returnedEnergy>0)
                core.Label(panel,"DungeonEnergyReturned",$"Возврат энергии  +{returnedEnergy}",190,364,514,38,19,CampaignView.Muted,TextAnchor.MiddleCenter);
            core.ActionButton(panel,"DungeonResultContinue",won?"К сундукам":"К порталу",225,411,444,67,
                ()=>DungeonResultAccepted?.Invoke(),true,true);
        }

        public void ShowDungeonChestRoom(string wallet, long coins, int floor, DungeonChestCard[] chests,
            int opened, bool hasNextFloor, string possible, string notice)
        {
            DungeonBackdrop("DungeonChests","Treasury",$"Сундуки · этаж {floor}",wallet);
            DungeonWallet(core.screen,coins,63,108);
            core.Label(core.screen,"DungeonChestNotice",!string.IsNullOrEmpty(notice)?notice:
                opened==0?"Первый сундук можно открыть бесплатно.":"Награды открытых сундуков уже в профиле.",
                324,104,1026,63,26,CampaignView.Paper,TextAnchor.MiddleCenter,true);
            for (int i=0;i<chests.Length;i++)
            {
                int index=i;
                var card=chests[i];
                var cell=CampaignView.Box(core.screen,"DungeonChestCard"+i,112+i*418,190,384,332,CampaignView.Panel).rectTransform;
                CampaignView.Picture(cell,"Chest",112,22,160,160,core.Art("Dungeon/"+(card.Opened?"ChestOpened":"ChestClosed")));
                if (card.Opened)
                {
                    if (card.Icon) CampaignView.Picture(cell,"RewardArt",23,205,67,67,card.Icon,true);
                    core.Label(cell,"DungeonChestReward"+i,card.Reward,card.Icon?100:14,189,card.Icon?263:356,78,23,CampaignView.Gold,
                        TextAnchor.MiddleCenter,true);
                    core.Label(cell,"DungeonChestPrice"+i,"Получено",14,271,356,37,22,CampaignView.Muted,TextAnchor.MiddleCenter);
                }
                else
                {
                    string price=card.Price<0?"Цена недоступна":card.Price==0?"Бесплатно":$"{card.Price} кристаллов";
                    core.Label(cell,"DungeonChestPrice"+i,price,
                        14,190,356,55,25,card.Affordable?CampaignView.Gold:CampaignView.Muted,TextAnchor.MiddleCenter,true);
                    core.ActionButton(cell,"DungeonChest"+i,"Открыть",39,258,306,52,
                        ()=>DungeonChestRequested?.Invoke(floor,index,opened),card.Affordable,card.Affordable);
                }
            }
            if (!string.IsNullOrWhiteSpace(possible))
            {
                var pool=CampaignView.Box(core.screen,"DungeonChestPool",110,545,1219,77,CampaignView.Panel).rectTransform;
                core.Label(pool,"PossibleRewards","В сундуках можно найти",18,6,265,63,20,CampaignView.Muted);
                core.Label(pool,"Rewards",possible,291,6,907,63,23,CampaignView.Paper);
            }
            if (opened>0)
                core.ActionButton(core.screen,"DungeonAdvance",hasNextFloor?"На следующий этаж":"Завершить этаж",477,674,486,69,
                    ()=>DungeonAdvanceRequested?.Invoke(floor),true,true);
        }
    }
}
