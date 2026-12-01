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

    public sealed partial class CampaignView
    {
        public event Action DungeonGateRequested, DungeonSquadRequested, DungeonChestsRequested, DungeonMarketRequested;
        public event Action<int> DungeonMilestoneRequested, DungeonMilestonePageRequested, DungeonAdvanceRequested;
        public event Action<int,int,int> DungeonChestRequested;
        public event Action DungeonResultAccepted;
        public event Action DungeonResetRequested, DungeonResetCancelled;
        public event Action<int,int,int> DungeonResetAccepted;

        void DungeonBackdrop(string screenName, string background, string title, string wallet)
        {
            Open(screenName);
            Picture(screen,"DungeonBackdrop",0,0,Width,Height,Art("Dungeon/"+background),true);
            TopBar(title,wallet,true);
        }

        void DungeonWallet(RectTransform parent, long coins, float x, float y)
        {
            var wallet=Box(parent,"DungeonWallet",x,y,230,54,Navy).rectTransform;
            Picture(wallet,"Coin",13,8,38,38,Art("Dungeon/Coin"));
            Label(wallet,"DungeonCoins",coins.ToString("N0"),61,0,149,54,23,Gold,TextAnchor.MiddleLeft,true);
        }

        public void ShowDungeonHub(string wallet, long coins, int floor, bool hasFloor, bool cleared, bool unlocked,
            int requiredLevel, DungeonMilestoneCard[] milestones, int page, int pages, string notice, Texture2D[] team)
        {
            DungeonBackdrop("DungeonHub","Hall","Подземелье",wallet);
            Picture(screen,"PortalIllustration",635,88,723,488,Art("Dungeon/Portal"));
            if (hasFloor && unlocked)
            {
                var portal=Box(screen,"DungeonPortal",782,96,441,459,Color.clear);
                ActionOn(portal,()=> { if (cleared) DungeonChestsRequested?.Invoke(); else DungeonGateRequested?.Invoke(); },true);
            }
            DungeonWallet(screen,coins,46,108);
            if (unlocked && DungeonMarketRequested!=null)
                ActionButton(screen,"DungeonMarket","Магазин",290,108,180,54,()=>DungeonMarketRequested?.Invoke());
            if (unlocked)
                ActionButton(screen,"DungeonLeaders","Рейтинг",483,108,162,54,()=>DungeonLeadersRequested?.Invoke());
            if (unlocked && team.Length>0)
            {
                var party=Box(screen,"DungeonCurrentTeam",46,219,Mathf.Max(205,team.Length*90+27),143,Panel).rectTransform;
                Label(party,"Title","Отряд",13,1,183,39,21,Paper,bold:true);
                for(int i=0;i<team.Length;i++) Portrait(party,13+i*90,43,78,team[i]);
            }
            var floorPanel=Box(screen,"FloorPanel",46,394,591,155,Panel).rectTransform;
            Label(floorPanel,"DungeonFloor",$"Этаж {floor}",
                21,9,548,61,40,Paper,bold:true);
            if (!unlocked)
                Label(floorPanel,"DungeonLocked",$"Откроется на {requiredLevel}-м уровне команды",22,79,546,50,24,Muted);
            else if (hasFloor)
                ActionButton(floorPanel,cleared ? "DungeonOpenChests" : "DungeonGateOpen",cleared ? "К сундукам" : "Войти в портал",
                    21,78,386,55,()=> { if (cleared) DungeonChestsRequested?.Invoke(); else DungeonGateRequested?.Invoke(); },true,true);
            else Label(floorPanel,"DungeonFloorLimit","Все доступные этажи пройдены",22,79,546,50,24,Muted);
            var rail=Box(screen,"DungeonMilestones",32,571,1376,216,Panel).rectTransform;
            Label(rail,"MilestoneTitle","Награды за этажи",20,9,430,46,29,Paper,bold:true);
            if (!string.IsNullOrEmpty(notice))
                Label(rail,"DungeonNotice",notice,450,9,873,46,21,Gold,TextAnchor.MiddleRight,true);
            for (int i=0;i<milestones.Length;i++)
            {
                var card=milestones[i];
                var cell=Box(rail,"DungeonMilestoneCard"+card.Floor,68+i*414,68,401,116,PanelLight).rectTransform;
                if (card.Icon) Picture(cell,"RewardArt",12,17,74,74,card.Icon,true);
                Label(cell,"Floor",$"Этаж {card.Floor}",97,6,287,35,22,Paper,bold:true);
                Label(cell,"Reward",card.Rewards,97,39,287,31,19,Paper);
                if (card.Ready && !card.Claimed)
                    ActionButton(cell,"DungeonMilestone"+card.Floor,"Забрать",96,73,232,36,
                        ()=>DungeonMilestoneRequested?.Invoke(card.Floor),true,true);
                else Label(cell,"Status",card.Claimed?"Получено":"За прохождение этажа",97,74,287,30,17,
                    card.Claimed?Gold:Muted);
            }
            if (page>0) ActionButton(rail,"DungeonMilestonePrevious","‹",7,90,48,66,
                ()=>DungeonMilestonePageRequested?.Invoke(page-1));
            if (page+1<pages) ActionButton(rail,"DungeonMilestoneNext","›",1317,90,48,66,
                ()=>DungeonMilestonePageRequested?.Invoke(page+1));
        }

        public void ShowDungeonGate(string wallet, long coins, int number, int cost, int victoryCoins,
            DungeonEnemyCard[] enemies, bool enoughEnergy)
        {
            DungeonBackdrop("DungeonGate","Hall",$"Подземелье · этаж {number}",wallet);
            var panel=Box(screen,"GatePanel",94,138,1252,564,Panel).rectTransform;
            DungeonWallet(panel,coins,991,22);
            Label(panel,"Title","Противники",34,18,758,57,34,Paper,bold:true);
            int count=enemies.Length;
            float cellWidth=Mathf.Min(212,1149f/Math.Max(1,count));
            for (int i=0;i<count;i++)
            {
                var enemy=enemies[i];
                var cell=Box(panel,"DungeonEnemy"+i,34+i*(cellWidth+12),102,cellWidth,233,PanelLight).rectTransform;
                var face=Portrait(cell,(cellWidth-108)/2,12,108,enemy.Portrait);
                if (enemy.HealthFraction<=0) face.color=new Color(.45f,.45f,.45f);
                Label(cell,"Name",enemy.Name,5,125,cellWidth-10,36,23,Paper,TextAnchor.MiddleCenter,true);
                Label(cell,"Details",$"Ур. {enemy.Level}  ·  {enemy.Stars} ★",5,161,cellWidth-10,33,20,Gold,TextAnchor.MiddleCenter);
                var hp=Box(cell,"EnemyHealth",13,205,cellWidth-26,11,Navy).rectTransform;
                Box(hp,"Remaining",0,0,(cellWidth-26)*Mathf.Clamp01(enemy.HealthFraction),11,HealthGreen);
                if (enemy.HealthFraction<=0)
                    Label(cell,"Defeated","Побеждён",5,192,cellWidth-10,33,17,Muted,TextAnchor.MiddleCenter,true);
            }
            Picture(panel,"GatePrize",36,365,77,77,Art("Dungeon/ChestClosed"));
            Label(panel,"ChestTitle","Сундуки за пройденный этаж",128,362,575,44,25,Paper,bold:true);
            Label(panel,"DungeonGateCoins",$"За урон · до {victoryCoins} монет Подземелья",128,411,647,33,20,Gold);
            Label(panel,"DungeonGateCost",enoughEnergy ? $"Вход · {cost} энергии" : $"Для входа нужно {cost} энергии",
                784,386,433,47,23,enoughEnergy?Paper:Gold,TextAnchor.MiddleRight,true);
            ActionButton(panel,"DungeonChooseSquad","Выбрать отряд",806,467,410,64,
                ()=>DungeonSquadRequested?.Invoke(),true,true);
        }

        public void ShowDungeonRoster(string wallet, int floor, FighterCard[] heroes, float[] health, float[] energy,
            int energyCost, bool canFight, bool canReset)
        {
            float prior=screenType=="DungeonSquad" && rosterScroll ? rosterScroll.verticalNormalizedPosition : 1;
            DungeonBackdrop("DungeonSquad","Hall","Выбор отряда",wallet);
            var team=Box(screen,"DungeonParty",40,114,446,658,Panel).rectTransform;
            Label(team,"Floor",$"Подземелье · этаж {floor}",19,19,409,56,33,Paper,bold:true);
            int selected=0;
            for(int i=0;i<heroes.Length;i++)
            {
                var hero=heroes[i];
                if(!hero.Selected) continue;
                var row=Box(team,"DungeonSelected"+hero.Id,17,96+selected*73,411,66,PanelLight);
                Portrait(row.rectTransform,6,4,58,hero.Portrait);
                Label(row.rectTransform,"Name",hero.Name,79,7,275,52,23,Paper,bold:true);
                Label(row.rectTransform,"Remove","−",366,7,32,52,27,Gold);
                ActionOn(row,()=>FighterToggled?.Invoke(hero.Id),true);
                selected++;
            }
            if (selected==0)
                Label(team,"Empty","Выберите живого героя",19,105,409,58,24,Muted);
            Label(team,"PartyCount",$"В отряде {selected} / 5",19,475,409,42,25,Gold);
            if (canReset)
                ActionButton(team,"DungeonReset","Обновить отряды",17,525,411,47,()=>DungeonResetRequested?.Invoke());
            ActionButton(team,"StartBattle",$"В бой · {energyCost} энергии",17,585,411,55,()=>FightRequested?.Invoke(),canFight,true);
            var roster=Box(screen,"DungeonRoster",507,114,895,658,Panel).rectTransform;
            Label(roster,"Title","Герои",21,14,660,54,30,Paper,bold:true);
            rosterScroll=Scroll(roster,"RosterScroll",17,77,857,562,Mathf.CeilToInt(heroes.Length/4f)*179);
            for(int i=0;i<heroes.Length;i++)
            {
                var hero=heroes[i];
                bool alive=health[i]>0;
                var cell=Box(rosterScroll.content,"Hero"+hero.Id,i%4*213,i/4*179,202,168,
                    hero.Selected?Teal:alive?PanelLight:Navy);
                var portrait=Portrait(cell.rectTransform,62,7,78,hero.Portrait);
                if (!alive) portrait.color=new Color(.45f,.45f,.45f);
                Label(cell.rectTransform,"Name",hero.Name,4,88,194,29,21,Paper,TextAnchor.MiddleCenter,true);
                Label(cell.rectTransform,"Details",alive?hero.Detail:"Мёртв",4,116,194,22,16,alive?Muted:Gold,TextAnchor.MiddleCenter);
                var hp=Box(cell.rectTransform,"Health",14,149,88,7,Navy).rectTransform;
                Box(hp,"Value",0,0,88*Mathf.Clamp01(health[i]),7,HealthGreen);
                Label(cell.rectTransform,"Energy",$"{energy[i]:0} эн.",106,138,82,24,15,EnergyBlue,TextAnchor.MiddleRight);
                ActionOn(cell,()=>FighterToggled?.Invoke(hero.Id),alive && (hero.Selected || selected<5));
            }
            rosterScroll.verticalNormalizedPosition=prior;
        }

        public void ShowDungeonResetPrompt(string wallet,int floor,int revision,int price,bool allowed,long freeAt)
        {
            DungeonBackdrop("DungeonResetPrompt","Hall","Обновление отрядов",wallet);
            var panel=Box(screen,"ResetPanel",289,191,862,389,Panel).rectTransform;
            Label(panel,"Title",$"Обновить этаж {floor}?",26,18,810,66,37,Paper,TextAnchor.MiddleCenter,true);
            Label(panel,"ResetDescription","Погибшие герои воскреснут. Энергия героев обнулится, все противники получат полное здоровье.",
                54,101,754,115,27,Paper,TextAnchor.MiddleCenter);
            string priceText=price==0?"Бесплатно":allowed?$"Стоимость · {price} кристаллов":$"Недостаточно кристаллов · нужно {price}";
            if (price>0 && freeAt>0)
                priceText+="    ·    Бесплатное обновление в "+DateTimeOffset.FromUnixTimeSeconds(freeAt).UtcDateTime.ToString("HH:mm")+" UTC";
            Label(panel,"ResetPrice",priceText,37,220,788,57,24,Gold,TextAnchor.MiddleCenter,true);
            ActionButton(panel,"DungeonResetCancel","Отмена",52,302,336,59,()=>DungeonResetCancelled?.Invoke());
            ActionButton(panel,"DungeonResetConfirm","Обновить",426,302,383,59,()=>DungeonResetAccepted?.Invoke(floor,revision,price),allowed,true);
        }

        public void ShowDungeonBattleResult(string wallet, int floor, bool won, float damage, float fraction,
            long coins, long experience, int returnedEnergy)
        {
            DungeonBackdrop("DungeonResult","Hall",$"Подземелье · этаж {floor}",wallet);
            var panel=Box(screen,"ResultPanel",273,151,894,505,Panel).rectTransform;
            Picture(panel,"Banner",160,18,574,96,Art("Interface/"+(won?"Victor":"Defeat")));
            Label(panel,"Outcome",won?"Победа":"Поражение",170,29,554,66,41,Navy,TextAnchor.MiddleCenter,true);
            Label(panel,"DungeonResultDamage",$"Нанесено урона  {damage:N0}",55,140,776,66,34,Paper,TextAnchor.MiddleCenter,true);
            var bar=Box(panel,"FloorDamageBar",83,228,728,24,Navy).rectTransform;
            Box(bar,"Progress",0,0,728*Mathf.Clamp01(fraction),24,Teal);
            Label(panel,"DungeonResultProgress",$"{Mathf.Clamp01(fraction)*100:0} %",322,256,250,36,23,Gold,TextAnchor.MiddleCenter);
            Picture(panel,"ResultCoin",171,318,41,41,Art("Dungeon/Coin"));
            Label(panel,"DungeonResultCoins",$"Монеты  +{coins:N0}",223,311,278,53,25,Gold,TextAnchor.MiddleLeft,true);
            Label(panel,"DungeonResultExperience",$"Опыт команды  +{experience:N0}",492,311,340,53,25,Paper,TextAnchor.MiddleLeft,true);
            if (returnedEnergy>0)
                Label(panel,"DungeonEnergyReturned",$"Возврат энергии  +{returnedEnergy}",190,364,514,38,19,Muted,TextAnchor.MiddleCenter);
            ActionButton(panel,"DungeonResultContinue",won?"К сундукам":"К порталу",225,411,444,67,
                ()=>DungeonResultAccepted?.Invoke(),true,true);
        }

        public void ShowDungeonChestRoom(string wallet, long coins, int floor, DungeonChestCard[] chests,
            int opened, bool hasNextFloor, string possible, string notice)
        {
            DungeonBackdrop("DungeonChests","Treasury",$"Сундуки · этаж {floor}",wallet);
            DungeonWallet(screen,coins,63,108);
            Label(screen,"DungeonChestNotice",!string.IsNullOrEmpty(notice)?notice:
                opened==0?"Первый сундук можно открыть бесплатно.":"Награды открытых сундуков уже в профиле.",
                324,104,1026,63,26,Paper,TextAnchor.MiddleCenter,true);
            for (int i=0;i<chests.Length;i++)
            {
                int index=i;
                var card=chests[i];
                var cell=Box(screen,"DungeonChestCard"+i,112+i*418,190,384,332,Panel).rectTransform;
                Picture(cell,"Chest",112,22,160,160,Art("Dungeon/"+(card.Opened?"ChestOpened":"ChestClosed")));
                if (card.Opened)
                {
                    if (card.Icon) Picture(cell,"RewardArt",23,205,67,67,card.Icon,true);
                    Label(cell,"DungeonChestReward"+i,card.Reward,card.Icon?100:14,189,card.Icon?263:356,78,23,Gold,
                        TextAnchor.MiddleCenter,true);
                    Label(cell,"DungeonChestPrice"+i,"Получено",14,271,356,37,22,Muted,TextAnchor.MiddleCenter);
                }
                else
                {
                    string price=card.Price<0?"Цена недоступна":card.Price==0?"Бесплатно":$"{card.Price} кристаллов";
                    Label(cell,"DungeonChestPrice"+i,price,
                        14,190,356,55,25,card.Affordable?Gold:Muted,TextAnchor.MiddleCenter,true);
                    ActionButton(cell,"DungeonChest"+i,"Открыть",39,258,306,52,
                        ()=>DungeonChestRequested?.Invoke(floor,index,opened),card.Affordable,card.Affordable);
                }
            }
            if (!string.IsNullOrWhiteSpace(possible))
            {
                var pool=Box(screen,"DungeonChestPool",110,545,1219,77,Panel).rectTransform;
                Label(pool,"PossibleRewards","В сундуках можно найти",18,6,265,63,20,Muted);
                Label(pool,"Rewards",possible,291,6,907,63,23,Paper);
            }
            if (opened>0)
                ActionButton(screen,"DungeonAdvance",hasNextFloor?"На следующий этаж":"Завершить этаж",477,674,486,69,
                    ()=>DungeonAdvanceRequested?.Invoke(floor),true,true);
        }
    }
}
