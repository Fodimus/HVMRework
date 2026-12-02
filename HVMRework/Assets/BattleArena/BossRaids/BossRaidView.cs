using System;
using BattleArena.BossRaids;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class BossRaidCard
    {
        public BossRaidStage Raid;
        public Texture2D BossPortrait;
        public bool Eligible;
        public int Wins, Energy;
    }

    public sealed class RaidLootRow
    {
        public string Name;
        public int Amount;
        public Texture2D Icon;
    }

    internal sealed class BossRaidView
    {

        readonly CampaignCanvas core;
        internal BossRaidView(CampaignCanvas core) => this.core = core;
        public  Action BossRaidRequested;
        public event Action<int> BossRaidStageSelected;

        public void ShowBossRaids(string profile, BossRaidCard[] cards, long goldChests, long royalChests,
            Action<int> openChest, Action lastReward)
        {
            core.Open("BossRaidHub");
            UiWidgets.Picture(core.screen, "Hall", 0, 0, CampaignCanvas.Width, CampaignCanvas.Height, core.Art("Fields/bg_ch_5_st_1"), true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(11,18,31,180));
            core.UiWidgets.TopBar("Бои с боссами",profile,true);
            core.UiWidgets.Label(core.screen,"RaidChests","Сундуки",68,116,164,61,30,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.ActionButton(core.screen,"OpenRaidRoyal","Открыть королевский · "+royalChests,241,119,357,62,()=>openChest(5),royalChests>0);
            core.UiWidgets.ActionButton(core.screen,"OpenRaidGold","Открыть золотой · "+goldChests,614,119,322,62,()=>openChest(4),goldChests>0);
            if (lastReward!=null)
                core.UiWidgets.ActionButton(core.screen,"LastRaidLoot","Последняя награда",1021,119,349,62,lastReward);
            for (int i = 0; i < cards.Length; i++)
            {
                var card = cards[i];
                var raid = card.Raid;
                var field = raid.Battle;
                var panel = UiWidgets.Box(core.screen,"BossRaidCard" + field.Id,68+i*660,204,642,513,CampaignCanvas.Panel).rectTransform;
                UiWidgets.Box(panel,"Edge",0,0,642,4,CampaignCanvas.Brass);
                core.UiWidgets.Label(panel,"Difficulty","Уровень " + raid.Level,27,21,581,51,30,CampaignCanvas.Gold,bold:true);
                core.UiWidgets.Portrait(panel,28,93,104,card.BossPortrait);
                core.UiWidgets.Label(panel,"Name",field.Name,150,94,458,66,32,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(panel,"Enemies",$"Противников: {field.Waves[0].Enemies.Length}     Побед: {card.Wins}",152,162,455,46,21,CampaignCanvas.Muted);
                UiWidgets.Box(panel,"Divider",28,220,585,2,CampaignCanvas.PanelLight);
                core.UiWidgets.Label(panel,"Chest",raid.ChestName(card.Wins == 0),28,242,586,47,28,CampaignCanvas.Gold,bold:true);
                core.UiWidgets.Label(panel,"Rewards",$"Опыт для героев: {field.HeroExperienceReward} всего    Золото: {raid.BossMoney}",29,303,581,44,21,CampaignCanvas.Paper);
                core.UiWidgets.Label(panel,"Cost",$"Энергия для входа: {field.EnergyCost}    В наличии: {card.Energy}",29,361,581,46,21,CampaignCanvas.Muted);
                var title = !card.Eligible ? "Требуется уровень " + raid.Level :
                    card.Energy < field.EnergyCost ? "Недостаточно энергии" : "Выбрать отряд";
                core.UiWidgets.ActionButton(panel,"BossRaidSquad" + field.Id,title,28,429,586,59,() => BossRaidStageSelected?.Invoke(field.Id),
                    card.Eligible && card.Energy >= field.EnergyCost,true);
            }
        }

        public void ShowRaidChestLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close)
            => ShowChestLoot(profile,chestId,gems,rewards,close,"BossRaidChest","Награда за бой с боссом","RaidChestDone","К боссам");

        public void ShowDailyChestLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close)
            => ShowChestLoot(profile,chestId,gems,rewards,close,"DailyChestLoot","Награда за ежедневные задания","DailyChestDone","К заданиям");

        public void ShowWorkshopLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close,
            string repeatCaption,bool affordable,Action repeat)
        {
            ShowChestLoot(profile,chestId,gems,rewards,close,"WorkshopLoot","Мастерская сундуков","WorkshopDone","Забрать");
            core.UiWidgets.ActionButton(core.screen,"WorkshopRepeat",repeatCaption,439,690,540,59,repeat,affordable);
        }

        internal void ShowChestLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close,
            string page,string title,string doneId,string returnTo)
        {
            core.HeroDetailsView.HeroBackdrop(page,title,profile,page=="WorkshopLoot" ? "Interface/WorkshopHall" : "Interface/SquadHall");
            var chest = UiWidgets.Box(core.screen,page == "BossRaidChest" ? "RaidChest" : "Chest",55,111,360,558,CampaignCanvas.Panel).rectTransform;
            UiWidgets.Picture(chest,"ChestIcon",62,42,236,236,core.DailyChestView.JournalChestIcon(chestId));
            if (chestId == 47) UiWidgets.Picture(chest,"SkinCoins",212,203,64,64,core.Art("Interface/ChestSkinCoins"));
            core.UiWidgets.Label(chest,"ChestName",DailyChestView.JournalChestName(chestId),
                18,278,324,104,32,CampaignCanvas.Gold,TextAnchor.MiddleCenter,true);
            core.UiWidgets.Label(chest,"GemBalance",(page=="WorkshopLoot" ? "Кристаллы · " : "Самоцветы в запасе · ")+gems.ToString("N0"),18,383,324,40,20,CampaignCanvas.Paper,TextAnchor.MiddleCenter);
            core.UiWidgets.ActionButton(chest,doneId,returnTo,28,448,304,67,close,true,true);
            var list=UiWidgets.Box(core.screen,"RaidLoot",439,111,946,558,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(list,"Heading","Получено",25,11,840,55,30,CampaignCanvas.Paper,bold:true);
            int rowCount=(rewards.Length+1)/2;
            var scroll=core.UiWidgets.Scroll(list,"RaidLootList",22,82,901,451,Math.Max(451,rowCount*90));
            for(int i=0;i<rewards.Length;i++)
            {
                var reward=rewards[i];
                var row=UiWidgets.Box(scroll.content,"Loot"+i,(i%2)*443,(i/2)*90,425,81,CampaignCanvas.PanelLight).rectTransform;
                int start=17;
                if (reward.Icon)
                {
                    UiWidgets.Picture(row,"Icon",9,10,61,61,reward.Icon,true);
                    start=78;
                }
                core.UiWidgets.Label(row,"Name",reward.Name,start,4,340-start,73,21,CampaignCanvas.Paper);
                core.UiWidgets.Label(row,"Amount","×"+reward.Amount,338,4,73,73,22,CampaignCanvas.Gold,TextAnchor.MiddleRight,true);
            }
        }
    }
}
