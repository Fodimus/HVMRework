using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Quests.Editor
{
    public static class IntroQuestVerification
    {
        [MenuItem("Tools/Battle Arena/Verify introductory quests")]
        public static void Run()
        {
            var catalog=CampaignCatalog.Load();
            var quests=IntroQuestCatalog.Load();
            Check(quests.All.Count==25 && quests.All.Count(q=>q.Supported)==10 && quests.All.Sum(q=>q.Points)==600,
                "All five source groups and point values");
            var folder=Path.Combine(Path.GetTempPath(),"ba-intro-quests-"+Guid.NewGuid().ToString("N"));
            try
            {
                var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,200, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>
                {
                    p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=25;
                    p.introductoryBattleWon=true; p.completedStages.AddRange(new[]{1,2,3,4,4,9999999});
                    p.threeStarStages.Add(3); p.items.Add(new ItemQuantity {id=127,count=7});
                    p.questSkillPurchasesInitialized=true; p.questSkillPurchases=9; p.coins=80000;
                });
                var game=ProfileStores.OpenProgress(catalog,folder);
                Check(game.Profile.IntroQuestProgressComponent.IntroTaskProgress(quests.Get(1))==4 && game.Profile.IntroQuestProgressComponent.IntroTaskProgress(quests.Get(3))==7,
                    "Conservative old save");
                Reject(()=>game.IntroQuestProgress.ClaimIntroQuest(1)); Reject(()=>game.IntroQuestProgress.ClaimIntroQuest(7)); Reject(()=>game.IntroQuestProgress.ClaimIntroQuest(5));
                game.StageAutoBattle.RunStageAutoBattle(3,0);
                long gold=game.Profile.coins, xp=game.Profile.teamExperience;
                Check(game.Profile.IntroQuestProgressComponent.IntroTaskProgress(quests.Get(1))==5 && game.IntroQuestProgress.ClaimIntroQuest(1) &&
                    game.Profile.coins==gold+5000 && game.Profile.teamExperience==xp+5 && game.Profile.introQuests.points==20 &&
                    game.Profile.IntroQuestProgressComponent.OpenIntroGroup()==2 && game.Profile.introQuests.energySpent==0,"First group payment and unlock");
                store.Change(p=>p.AddItem(127,3));
                Check(game.IntroQuestProgress.ClaimIntroQuest(3) && game.Profile.introQuests.points==40 &&
                    game.Profile.IntroQuestProgressComponent.OpenIntroGroup()==2,"Personal stones and retained previous task");
                game.Train(1,0);
                Check(game.IntroQuestProgress.ClaimIntroQuest(4) && game.Profile.introQuests.points==60,"Tenth skill purchase");
                for(int i=1;i<=40;i++) game.StageAutoBattle.RunStageAutoBattle(3,i);
                Check(game.Profile.introQuests.energySpent==120 && game.IntroQuestProgress.ClaimIntroQuest(7) &&
                    game.Profile.IntroQuestProgressComponent.OpenIntroGroup()==3,"120 energy after group unlocked");
                store.Change(p=>{p.completedStages.Add(18); p.introQuests.goldSpent=59999; p.Hero(1).level=5;});
                game.Train(1,0);
                Check(game.IntroQuestProgress.ClaimIntroQuest(14) && game.Profile.introQuests.goldSpent==60000 &&
                    game.IntroQuestProgress.ClaimIntroQuest(12) && game.Profile.IntroQuestProgressComponent.OpenIntroGroup()==4,"Gold expenditure and chapter completion");
                Check(game.IntroQuestProgress.ClaimIntroQuest(16) && game.Profile.IntroQuestProgressComponent.OpenIntroGroup()==5,"Team level and fifth group");
                store.Change(p=>{p.introQuests.gemsSpent=240;p.gems=60;});
                game=ProfileStores.OpenProgress(catalog,folder);
                Check(game.EnergyPurchase.PurchaseEnergy(game.EnergyPurchase.GetEnergyPurchase().UtcDay) && game.Profile.introQuests.gemsSpent==300,
                    "Crystals actually spent");
                store.Change(p=>p.attempt=new StageAttempt {stageId=3,token="open"});
                Reject(()=>game.IntroQuestProgress.ClaimIntroQuest(22));
                store.Change(p=>{p.attempt=null;p.coins=long.MaxValue;});
                bool failed=false;
                try{game.IntroQuestProgress.ClaimIntroQuest(22);}catch(OverflowException){failed=true;}
                Check(failed && !store.Load().introQuests.claimed.Contains(22),"Overflow rollback");
                store.Change(p=>p.coins=65);
                Check(game.IntroQuestProgress.ClaimIntroQuest(22) && game.Profile.coins==5065,"Actual gem purchase reward");
                var again=ProfileStores.OpenProgress(catalog,folder);
                Check(!again.IntroQuestProgress.ClaimIntroQuest(1) && !again.IntroQuestProgress.ClaimIntroQuest(22) && again.Profile.introQuests.claimed.Count==8 &&
                    again.Profile.introQuests.points==170 && again.Profile.coins==5065,"Restored profile and idempotence");
                var guest=Guid.NewGuid().ToString("N");
                var claims=Enumerable.Range(0,5).Select(_=>
                {
                    string chest=Guid.NewGuid().ToString("N");
                    return new NetworkArenaChestClaim {guestId=guest,chestId=chest,id="arena-chest/"+chest+"/"+guest,
                        rewards=new[]{new NetworkArenaChestReward {type=6,amount=30}}};
                }).ToArray();
                again.ArenaChestProgress.ApplyArenaChestClaims(claims,guest);
                again.ArenaChestProgress.ApplyArenaChestClaims(claims,guest);
                Check(again.Profile.arenaCoins==150 && again.Profile.IntroQuestProgressComponent.IntroTaskProgress(quests.Get(11))==5 &&
                    again.IntroQuestProgress.ClaimIntroQuest(11) && !again.IntroQuestProgress.ClaimIntroQuest(11),"Five different arena chests complete task 11 once.");
                Debug.Log("Introductory quests verified: 25 rows, nine playable conditions, old profile, payout and retry.");
            }
            finally { if(Directory.Exists(folder)) Directory.Delete(folder,true); }
        }

        static void Reject(Action action)
        {
            try{action();}catch(InvalidOperationException){return;}
            throw new Exception("Unexpected introductory quest payment");
        }
        static void Check(bool value,string message) {if(!value) throw new Exception(message);}
    }
}
