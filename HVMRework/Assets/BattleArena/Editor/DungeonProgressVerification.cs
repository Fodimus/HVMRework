using System;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Dungeon;
using BattleArena.Progression;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class DungeonProgressVerification
    {
        public static string Run()
        {
            string directory=Path.Combine(Path.GetTempPath(),"battle-arena-dungeon-"+Guid.NewGuid().ToString("N"));
            var catalog=CampaignCatalog.Load();
            try
            {
                var store=ProfileStores.OpenJourney(directory,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                var game=ProfileStores.OpenProgress(catalog,directory);
                var dungeon=DungeonCatalog.Load();
                Check(game.Profile.DungeonFloorNumber==1 && game.Profile.dungeonCoins==0 && game.Profile.DungeonClearedThrough==0);
                Check(dungeon.RequiredTeamLevel==11 && dungeon.TryGetFloor(1,out var first) && first.EnergyCost==5);
                Reject(()=>game.EnterDungeon(1));
                store.Change(p=>{p.teamLevel=18; p.energy=4; p.gems=25; p.teamExperience=0;});
                Reject(()=>game.EnterDungeon(1));
                store.Change(p=>{p.energy=60;});
                Reject(()=>game.EnterDungeon(2));
                var initial=store.Load();
                int[] normalTeam=initial.team;
                long gold=initial.coins;
                int[] own={1,45};
                game.SelectDungeonTeam(own);
                var firstTicket=game.EnterDungeon(1);
                Check(firstTicket.Kind==StageAttemptKind.Dungeon && firstTicket.team.SequenceEqual(own) &&
                    game.Profile.team.SequenceEqual(normalTeam) && game.Profile.energy==55);
                var resumed=ProfileStores.OpenProgress(catalog,directory);
                Check(resumed.EnterDungeon(1).token==firstTicket.token && resumed.Profile.energy==55);
                Reject(()=>resumed.SelectDungeonTeam(new[]{2}));
                var full=new[]{396f,396f,396f,396f,396f};
                var dead=new float[5];
                var alliesMax=new[]{600f,800f};
                Reject(()=>resumed.FinishDungeon(1,"wrong",true,dead,full,alliesMax,alliesMax));
                Reject(()=>resumed.FinishDungeon(1,firstTicket.token,true,full,full,alliesMax,alliesMax));
                var win=resumed.FinishDungeon(1,firstTicket.token,true,dead,full,alliesMax,alliesMax,new[]{20f,90f});
                Check(win.damage==1980 && win.progress==1 && win.coins==10 && win.teamExperience==5 &&
                    resumed.Profile.dungeonCoins==10 && resumed.Profile.coins==gold && resumed.Profile.teamExperience==5);
                Check(resumed.FinishDungeon(1,firstTicket.token,true,dead,full,alliesMax,alliesMax).coins==10 && resumed.Profile.dungeonCoins==10);
                Reject(()=>resumed.EnterDungeon(1));
                Reject(()=>resumed.AdvanceDungeon(1));
                var rewards=resumed.Profile.dungeon.chestRewards;
                Check(rewards.Length==3);
                int money=Array.FindIndex(rewards,r=>r.Type==21 && r.Amount==40);
                Check(money>=0);
                var claimed=resumed.OpenDungeonChest(1,money,0);
                Check(claimed.Type==21 && resumed.Profile.dungeonCoins==50 && resumed.Profile.gems==25);
                resumed=ProfileStores.OpenProgress(catalog,directory);
                resumed.OpenDungeonChest(1,money,0);
                Check(resumed.Profile.dungeonCoins==50 && resumed.Profile.dungeon.OpenedChestCount==1);
                int paid=(money+1)%3;
                Reject(()=>resumed.OpenDungeonChest(1,paid,0));
                resumed.OpenDungeonChest(1,paid,1);
                Check(resumed.Profile.gems==15 && resumed.Profile.dungeon.OpenedChestCount==2);
                resumed.OpenDungeonChest(1,paid,1);
                Check(resumed.Profile.gems==15);
                long potion=resumed.Profile.GetItemCount(218);
                Check(resumed.AdvanceDungeon(1)==2);
                resumed.ClaimDungeonMilestone(1);
                Reject(()=>resumed.ClaimDungeonMilestone(1));
                Check(resumed.Profile.GetItemCount(218)==potion+1 && resumed.Profile.DungeonClearedThrough==1);
                var levelTwo=ProfileStores.OpenProgress(catalog,directory);
                levelTwo.SelectDungeonTeam(new[]{2});
                long coins=levelTwo.Profile.dungeonCoins;
                long experience=levelTwo.Profile.teamExperience;
                int energy=levelTwo.Profile.energy;
                var attempt=levelTwo.EnterDungeon(2);
                var caps=new[]{400f,400f,400f,400f,381f};
                var hp=new[]{217f,400f,400f,400f,381f};
                var loss=levelTwo.FinishDungeon(2,attempt.token,false,hp,caps,new[]{0f},new[]{500f},new[]{0f});
                Check(loss.damage==183 && loss.progress>.09f && loss.progress<.1f && loss.coins==0 && loss.returnedEnergy==2 &&
                    loss.teamExperience==0 && levelTwo.Profile.energy==energy-3 && levelTwo.Profile.teamExperience==experience &&
                    levelTwo.Profile.dungeonCoins==coins && levelTwo.Profile.DungeonSelectedTeam.Length==0 &&
                    levelTwo.Profile.DungeonHeroHealthFraction(2)==0 && levelTwo.Profile.dungeon.enemyHealth.SequenceEqual(hp));
                Reject(()=>levelTwo.SelectDungeonTeam(new[]{2}));
                Reject(()=>levelTwo.EnterDungeon(2));
                Reject(()=>levelTwo.ResetDungeonFloor(2,levelTwo.Profile.DungeonRevision));
                levelTwo=ProfileStores.OpenProgress(catalog,directory);
                Check(levelTwo.Profile.dungeon.enemyHealth.SequenceEqual(hp) && levelTwo.Profile.DungeonHeroHealthFraction(2)==0);
                string resetPath=Path.Combine(directory,"reset-fixture");
                Directory.CreateDirectory(resetPath);
                File.Copy(Path.Combine(directory,"campaign-v1.json"),Path.Combine(resetPath,"campaign-v1.json"));
                var resetStore=ProfileStores.OpenJourney(resetPath,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                resetStore.Change(p=>p.gems=150);
                var reset=ProfileStores.OpenProgress(catalog,resetPath);
                int revision=reset.Profile.DungeonRevision;
                Check(reset.DungeonResetCost==100);
                reset.ResetDungeonFloor(2,revision,100);
                Check(reset.Profile.gems==50 && reset.Profile.DungeonHeroHealthFraction(2)==1 &&
                    reset.Profile.DungeonHeroEnergy(1)==0 && (reset.Profile.dungeon.enemyHealth?.Length??0)==0);
                Reject(()=>reset.ResetDungeonFloor(2,revision,100));
                resetStore.Change(p=>{p.dungeon.lastResetDay--; p.gems=0;});
                reset=ProfileStores.OpenProgress(catalog,resetPath);
                Check(reset.DungeonResetCost==0);
                Reject(()=>reset.ResetDungeonFloor(2,reset.Profile.DungeonRevision,100));
                reset.ResetDungeonFloor(2,reset.Profile.DungeonRevision,0);
                Check(reset.Profile.gems==0 && reset.DungeonResetCost==100);
                levelTwo.SelectDungeonTeam(own);
                var retry=levelTwo.EnterDungeon(2);
                var clear=levelTwo.FinishDungeon(2,retry.token,true,dead,caps,new[]{300f,400f},alliesMax,new[]{200f,150f});
                Check(clear.damage==1798 && clear.coins==10 && clear.teamExperience==5 && levelTwo.Profile.teamExperience==experience+5 &&
                    levelTwo.Profile.DungeonHeroHealthFraction(1)==.5f && levelTwo.Profile.DungeonHeroEnergy(45)==150);
                levelTwo.OpenDungeonChest(2,0,0);
                Check(levelTwo.AdvanceDungeon(2)==3 && levelTwo.Profile.DungeonHeroHealthFraction(2)==0 &&
                    levelTwo.Profile.DungeonHeroHealthFraction(1)==1 && levelTwo.Profile.DungeonHeroHealthFraction(45)==1 &&
                    levelTwo.Profile.DungeonHeroEnergy(1)==0 && levelTwo.Profile.DungeonHeroEnergy(45)==0 &&
                    levelTwo.Profile.DungeonSelectedTeam.SequenceEqual(own));
                Check(levelTwo.Profile.team.SequenceEqual(normalTeam) && !levelTwo.Profile.completedStages.Contains(1));
                VerifySplitTenthFloor(catalog,store,directory);
                return "DungeonProgress OK";
            }
            finally { if (Directory.Exists(directory)) Directory.Delete(directory,true); }
        }

        static void VerifySplitTenthFloor(CampaignCatalog campaign,JourneyStore store,string directory)
        {
            store.Change(p=>p.dungeon=new DungeonLedger {floor=10});
            var game=ProfileStores.OpenProgress(campaign,directory);
            game.SelectDungeonTeam(new[]{1});
            var attempt=game.EnterDungeon(10);
            // Front to back, using the catalog's fitted distribution of the observed 2461 HP.
            // The original second attempt started with exactly 242 HP left on Archmage.
            var max=new[]{643f,575f,451f,395f,397f};
            var left=new[]{0f,0f,0f,0f,242f};
            long balance=game.Profile.dungeonCoins;
            var first=game.FinishDungeon(10,attempt.token,false,left,max,new[]{0f},new[]{900f});
            Check(first.damage==2219 && first.coins==9 && first.teamExperience==0 && first.returnedEnergy==2);
            var resumed=ProfileStores.OpenProgress(campaign,directory);
            resumed.SelectDungeonTeam(new[]{45});
            var retry=resumed.EnterDungeon(10);
            var defeated=new float[5];
            var health=new[]{450f};
            var last=resumed.FinishDungeon(10,retry.token,true,defeated,max,health,health);
            Check(last.damage==242 && last.coins==1 && last.teamExperience==5 && resumed.Profile.dungeonCoins==balance+10);
            resumed.FinishDungeon(10,retry.token,true,defeated,max,health,health);
            Check(resumed.Profile.dungeonCoins==balance+10);
        }

        static void Check(bool value)
        {
            if (!value) throw new InvalidOperationException("Нарушено состояние сценария Подземелья.");
        }

        static void Reject(Action action)
        {
            try { action(); }
            catch (InvalidOperationException) { return; }
            throw new Exception("Недопустимая операция Подземелья выполнилась.");
        }
    }
}
