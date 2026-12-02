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

        readonly CampaignView core;
        internal BossRaidView(CampaignView core) => this.core = core;
        public  Action BossRaidRequested;
        public event Action<int> BossRaidStageSelected;

        public void ShowBossRaids(string profile, BossRaidCard[] cards, long goldChests, long royalChests,
            Action<int> openChest, Action lastReward)
        {
            core.Open("BossRaidHub");
            CampaignView.Picture(core.screen, "Hall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Fields/bg_ch_5_st_1"), true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(11,18,31,180));
            core.TopBar("Бои с боссами",profile,true);
            core.Label(core.screen,"RaidChests","Сундуки",68,116,164,61,30,CampaignView.Paper,bold:true);
            core.ActionButton(core.screen,"OpenRaidRoyal","Открыть королевский · "+royalChests,241,119,357,62,()=>openChest(5),royalChests>0);
            core.ActionButton(core.screen,"OpenRaidGold","Открыть золотой · "+goldChests,614,119,322,62,()=>openChest(4),goldChests>0);
            if (lastReward!=null)
                core.ActionButton(core.screen,"LastRaidLoot","Последняя награда",1021,119,349,62,lastReward);
            for (int i = 0; i < cards.Length; i++)
            {
                var card = cards[i];
                var raid = card.Raid;
                var field = raid.Battle;
                var panel = CampaignView.Box(core.screen,"BossRaidCard" + field.Id,68+i*660,204,642,513,CampaignView.Panel).rectTransform;
                CampaignView.Box(panel,"Edge",0,0,642,4,CampaignView.Brass);
                core.Label(panel,"Difficulty","Уровень " + raid.Level,27,21,581,51,30,CampaignView.Gold,bold:true);
                core.Portrait(panel,28,93,104,card.BossPortrait);
                core.Label(panel,"Name",field.Name,150,94,458,66,32,CampaignView.Paper,bold:true);
                core.Label(panel,"Enemies",$"Противников: {field.Waves[0].Enemies.Length}     Побед: {card.Wins}",152,162,455,46,21,CampaignView.Muted);
                CampaignView.Box(panel,"Divider",28,220,585,2,CampaignView.PanelLight);
                core.Label(panel,"Chest",raid.ChestName(card.Wins == 0),28,242,586,47,28,CampaignView.Gold,bold:true);
                core.Label(panel,"Rewards",$"Опыт для героев: {field.HeroExperienceReward} всего    Золото: {raid.BossMoney}",29,303,581,44,21,CampaignView.Paper);
                core.Label(panel,"Cost",$"Энергия для входа: {field.EnergyCost}    В наличии: {card.Energy}",29,361,581,46,21,CampaignView.Muted);
                var title = !card.Eligible ? "Требуется уровень " + raid.Level :
                    card.Energy < field.EnergyCost ? "Недостаточно энергии" : "Выбрать отряд";
                core.ActionButton(panel,"BossRaidSquad" + field.Id,title,28,429,586,59,() => BossRaidStageSelected?.Invoke(field.Id),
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
            core.ActionButton(core.screen,"WorkshopRepeat",repeatCaption,439,690,540,59,repeat,affordable);
        }

        internal void ShowChestLoot(string profile,int chestId,long gems,RaidLootRow[] rewards,Action close,
            string page,string title,string doneId,string returnTo)
        {
            core.HeroDetailsView.HeroBackdrop(page,title,profile,page=="WorkshopLoot" ? "Interface/WorkshopHall" : "Interface/SquadHall");
            var chest = CampaignView.Box(core.screen,page == "BossRaidChest" ? "RaidChest" : "Chest",55,111,360,558,CampaignView.Panel).rectTransform;
            CampaignView.Picture(chest,"ChestIcon",62,42,236,236,core.DailyChestView.JournalChestIcon(chestId));
            if (chestId == 47) CampaignView.Picture(chest,"SkinCoins",212,203,64,64,core.Art("Interface/ChestSkinCoins"));
            core.Label(chest,"ChestName",DailyChestView.JournalChestName(chestId),
                18,278,324,104,32,CampaignView.Gold,TextAnchor.MiddleCenter,true);
            core.Label(chest,"GemBalance",(page=="WorkshopLoot" ? "Кристаллы · " : "Самоцветы в запасе · ")+gems.ToString("N0"),18,383,324,40,20,CampaignView.Paper,TextAnchor.MiddleCenter);
            core.ActionButton(chest,doneId,returnTo,28,448,304,67,close,true,true);
            var list=CampaignView.Box(core.screen,"RaidLoot",439,111,946,558,CampaignView.Navy).rectTransform;
            core.Label(list,"Heading","Получено",25,11,840,55,30,CampaignView.Paper,bold:true);
            int rowCount=(rewards.Length+1)/2;
            var scroll=core.Scroll(list,"RaidLootList",22,82,901,451,Math.Max(451,rowCount*90));
            for(int i=0;i<rewards.Length;i++)
            {
                var reward=rewards[i];
                var row=CampaignView.Box(scroll.content,"Loot"+i,(i%2)*443,(i/2)*90,425,81,CampaignView.PanelLight).rectTransform;
                int start=17;
                if (reward.Icon)
                {
                    CampaignView.Picture(row,"Icon",9,10,61,61,reward.Icon,true);
                    start=78;
                }
                core.Label(row,"Name",reward.Name,start,4,340-start,73,21,CampaignView.Paper);
                core.Label(row,"Amount","×"+reward.Amount,338,4,73,73,22,CampaignView.Gold,TextAnchor.MiddleRight,true);
            }
        }
    }
}
