#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Reflection;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Dungeon;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static readonly int[] ExpeditionHeroes={1,2,45,4,3};
        const int ExpeditionKittyStone=135;
        const string ExpeditionEvidence="dungeon-expedition.tsv";
        const string ExpeditionWallet="dungeon-expedition-balances.txt";

        void PrepareDungeonExpedition()
        {
            if (checkMode=="dungeon-expedition-restore") return;
            Require(checkMode=="dungeon-expedition" && !File.Exists(Path.Combine(folder,"campaign-v1.json")),
                "The expedition fixture requires a fresh verification profile.");
            var campaign=CampaignCatalog.Load();
            const int level=28;
            Require(campaign.TryGetTeamLevel(level,out var cap) && cap.MaxHeroLevel>=level,"Published team cap");
            var gear=ItemCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(campaign,120, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=level;
                p.teamExperience=0; p.energy=120; p.coins=30000;
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.completedStages.AddRange(new[]{1,2,3,4});
                p.AddItem(126,10); // Flame's ten summon stones are supplied to this isolated QA profile.
                foreach (int id in ExpeditionHeroes)
                    for (int rank=1;rank<=3;rank++)
                    {
                        if (!gear.TryGetEquipment(id,rank,out var row)) throw new InvalidOperationException("Missing rank "+id+"/"+rank);
                        foreach (int itemId in row.ItemIds) p.AddItem(itemId,1);
                    }
            });
            var game=ProfileStores.OpenProgress(campaign,folder);
            game.ClaimCampaignQuest(40001); // Stage 4 supplied Raven's ten stones.
            foreach (int id in new[]{4,3})
            {
                Require(CampaignProgress.TryGetHeroPurchase(game.Profile,id,out var price) &&
                    game.Profile.GetItemCount(price.SoulStoneId)>=price.StonesRequired,"Published summon terms "+id);
                game.PurchaseHero(id,0);
            }
            store.Change(p=>{foreach(int id in ExpeditionHeroes) p.Hero(id).level=level;});
            game=ProfileStores.OpenProgress(campaign,folder);
            foreach (int id in ExpeditionHeroes)
            {
                for(int rank=1;rank<=3;rank++)
                {
                    var available=game.GetAvailableEquipment(id);
                    if (available.Slots.Length>0) game.EquipAll(id,available);
                    if (rank==3) break;
                    Require(game.GetRankPromotion(id).CanPromote,"Rank gate "+id+"/"+rank);
                    game.Promote(id,rank);
                }
                game.Train(id,0);
                game.Train(id,0);
            }
            Require(ExpeditionHeroes.All(id=>game.Profile.Hero(id).rank==3 && game.Profile.Hero(id).stars==1 &&
                game.Profile.Hero(id).level==level) && game.Profile.DungeonFloorNumber==1,"Starting party");
            Debug.Log("DUNGEON_EXPEDITION_FIXTURE five heroes at level 28 / rank 3 / one star, starter trio plus recruited Raven and Flame. " +
                "Seeded team/hero levels, stamina, gold, gear materials, Flame stones and known completion of campaign stages 1–4. " +
                "Public rank, summon, equipment and skill transactions were used.");
        }

        static string ExpeditionNumber(float value) => value.ToString("R",CultureInfo.InvariantCulture);
        static string ExpeditionItems(PlayerJourney player) => string.Join(",",(player.items ?? new List<ItemQuantity>())
            .Where(x=>x.count>0).OrderBy(x=>x.id).Select(x=>x.id+"="+x.count));

        static string ExpeditionBalances(PlayerJourney p) => string.Join("\t",new[]{
            p.DungeonFloorNumber.ToString(),p.DungeonClearedThrough.ToString(),p.energy.ToString(),p.dungeonCoins.ToString(),
            p.coins.ToString(),p.gems.ToString(),p.teamLevel.ToString(),p.teamExperience.ToString(),
            string.Join(",",p.dungeon.claimedMilestones.OrderBy(x=>x)),ExpeditionItems(p),p.dungeon.lastBattle.token
        });

        static void CheckExpeditionAward(PlayerJourney before,PlayerJourney after,DungeonReward[] rewards)
        {
            Require(after.dungeonCoins-before.dungeonCoins==rewards.Where(r=>r.Type==21).Sum(r=>r.Amount) &&
                after.energy-before.energy==rewards.Where(r=>r.Type==9).Sum(r=>r.Amount) &&
                after.coins==before.coins && after.gems==before.gems,"Loot changed the wrong wallet");
            foreach(var set in rewards.Where(r=>r.Type==1).GroupBy(r=>r.ItemId))
                Require(after.GetItemCount(set.Key)-before.GetItemCount(set.Key)==set.Sum(r=>r.Amount),"Item reward "+set.Key);
        }

        static string ExpeditionPrizes(IEnumerable<DungeonReward> rewards) =>
            string.Join(",",rewards.Select(r=>r.Type+"/"+r.ItemId+"/"+r.Amount));

        static long ExpeditionExperience(CampaignCatalog catalog,PlayerJourney before,PlayerJourney after)
        {
            long gain=after.teamExperience-before.teamExperience;
            for (int n=before.teamLevel;n<after.teamLevel;n++)
            {
                if (!catalog.TryGetTeamLevel(n,out var row)) throw new InvalidOperationException("Unknown level "+n);
                gain+=row.ExperienceRequired;
            }
            return gain;
        }

        IEnumerator DungeonExpeditionScenario()
        {
            yield return DungeonPress("CityBuilding19");
            if (checkMode=="dungeon-expedition-restore")
            {
                var saved=Saved();
                Require(File.ReadAllText(Path.Combine(folder,ExpeditionWallet))==ExpeditionBalances(saved) &&
                    File.ReadAllLines(Path.Combine(folder,ExpeditionEvidence)).Length==11,"Balances or ten floor records changed after restart");
                Require(saved.DungeonFloorNumber==11 && saved.DungeonClearedThrough==10 && saved.GetItemCount(ExpeditionKittyStone)>=10 &&
                    !CampaignProgress.Pending(saved) && Enumerable.Range(1,10).All(saved.DungeonMilestoneClaimed),"Restored floor, team or Kitty stones");
                Require(ButtonNamed("DungeonGateOpen")==DungeonCatalog.Load().TryGetFloor(11,out _),"Floor 11 gate disagrees with the available battle data");
                Require(!ButtonNamed("DungeonMilestone10"),"The paid tenth milestone can be clicked");
                var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                bool rejected=false;
                try {service.ClaimDungeonMilestone(10);} catch(InvalidOperationException){rejected=true;}
                Require(rejected && ExpeditionBalances(Saved())==ExpeditionBalances(saved),"Repeated milestone changed the profile");
                yield return new WaitForEndOfFrame();
                Capture("dungeon-expedition-restored.png");
                Debug.Log("DUNGEON_EXPEDITION_RESTORED floor=11 milestones=10 kitty="+saved.GetItemCount(ExpeditionKittyStone));
                yield break;
            }
            Require(checkMode=="dungeon-expedition" && Saved().DungeonFloorNumber==1,"Wrong expedition mode or profile");
            var catalog=DungeonCatalog.Load();
            var campaign=CampaignCatalog.Load();
            Require(catalog.TryGetFloor(10,out _),"The published tenth battle is missing.");
            string log=Path.Combine(folder,ExpeditionEvidence);
            File.WriteAllText(log,"floor\treceipt\tparty\tenergy_before\tenergy_paid\tenergy_after_battle\tdamage\tenemy_remaining\tenemy_max\thero_id_hp_max_mp\tdungeon_coins_before\tbattle_coins\tbattle_xp\tteam_level\tremaining_team_xp\tchest_type_id_amount\tmilestone_type_id_amount\tdungeon_coins_end\tenergy_end\tkitty_stones_end\n");
            for(int floor=1;floor<=10;floor++)
            {
                Require(catalog.TryGetFloor(floor,out var definition) && catalog.TryGetMilestone(floor,out _),"Missing published floor "+floor);
                yield return DungeonPress("DungeonGateOpen");
                yield return DungeonPress("DungeonChooseSquad");
                var before=Saved();
                if(floor==1)
                    foreach (int id in ExpeditionHeroes)
                        if (!Saved().DungeonSelectedTeam.Contains(id)) yield return DungeonPress("Hero"+id);
                var squad=Saved().DungeonSelectedTeam;
                var eligible=ExpeditionHeroes.Where(id=>before.DungeonHeroHealthFraction(id)>0).ToArray();
                Require(squad.Length>0 && squad.OrderBy(id=>id).SequenceEqual(eligible.OrderBy(id=>id)),"Living roster "+floor);
                yield return DungeonPress("StartBattle");
                var started=Saved();
                Require(started.attempt.Kind==StageAttemptKind.Dungeon && started.attempt.stageId==floor &&
                    started.attempt.team.SequenceEqual(squad) && started.attempt.energyPaid==definition.EnergyCost &&
                    started.energy==before.energy-definition.EnergyCost,"Entry/price "+floor);
                var game=FindFirstObjectByType<CampaignGame>();
                var fight=(BattleSession)typeof(CampaignGame).GetField("battle",BindingFlags.NonPublic|BindingFlags.Instance).GetValue(game);
                Require(fight!=null,"Missing real combat session "+floor);
                yield return DungeonPlayToResult();
                var end=Saved();
                var battle=end.dungeon.lastBattle;
                var participants=squad.Select(id=>fight.Heroes.Single(h=>!h.IsSummon && h.UnitId==id)).ToArray();
                string vitals=string.Join(",",participants.Select(h=>h.UnitId+":"+ExpeditionNumber(h.Health)+"/"+ExpeditionNumber(h.MaxHealth)+"/"+ExpeditionNumber(h.Energy)));
                var enemy=end.dungeon.enemyHealth;
                var max=end.dungeon.enemyMaxHealth;
                Debug.Log("DUNGEON_EXPEDITION_FIGHT floor="+floor+" win="+battle.victory+" damage="+ExpeditionNumber(battle.damage)+" hero_hp_max_mp="+vitals);
                if (floor==5 || floor==10) {yield return new WaitForEndOfFrame(); Capture("dungeon-expedition-floor"+floor+".png");}
                Require(battle.floor==floor && battle.token==started.attempt.token && battle.victory && !CampaignProgress.Pending(end) &&
                    battle.progress>=.99999f && enemy.All(h=>h==0) && Math.Abs(battle.damage-max.Sum())<.25f &&
                    battle.coins==definition.VictoryCoins && battle.teamExperience==definition.TeamExperience &&
                    end.energy==started.energy && end.dungeonCoins-before.dungeonCoins==battle.coins &&
                    ExpeditionExperience(campaign,before,end)==battle.teamExperience,"Victory, damage and payout floor "+floor);
                foreach(var h in participants)
                    Require(Math.Abs(end.DungeonHeroHealthFraction(h.UnitId)-h.Health/h.MaxHealth)<.001f &&
                        Math.Abs(end.DungeonHeroEnergy(h.UnitId)-(h.IsAlive?h.Energy:0))<.01f,"Recorded vitals "+floor+"/"+h.UnitId);
                yield return DungeonPress("DungeonResultContinue");
                var chest=end.dungeon.chestRewards[0];
                yield return DungeonPress("DungeonChest0");
                var treasure=Saved();
                Require(treasure.dungeon.OpenedChestCount==1 && !ButtonNamed("DungeonChest0"),"Free choice "+floor);
                CheckExpeditionAward(end,treasure,new[]{chest});
                yield return DungeonPress("DungeonAdvance");
                var advanced=Saved();
                Require(advanced.DungeonFloorNumber==floor+1 && !advanced.DungeonMilestoneClaimed(floor),"Advance before milestone "+floor);
                yield return AwaitButton("DungeonMilestone"+floor);
                if(floor==10) {yield return new WaitForEndOfFrame();Capture("dungeon-expedition-kitty.png");}
                yield return DungeonPress("DungeonMilestone"+floor);
                var paid=Saved();
                Require(catalog.TryGetMilestone(floor,out var milestone) && paid.DungeonMilestoneClaimed(floor) &&
                    !ButtonNamed("DungeonMilestone"+floor),"Milestone "+floor);
                CheckExpeditionAward(advanced,paid,milestone);
                if(floor==10) Require(paid.GetItemCount(ExpeditionKittyStone)-advanced.GetItemCount(ExpeditionKittyStone)==10,"Kitty ×10");
                File.AppendAllText(log,string.Join("\t",new[]{floor.ToString(),battle.token,string.Join(",",squad),
                    before.energy.ToString(),started.attempt.energyPaid.ToString(),end.energy.ToString(),ExpeditionNumber(battle.damage),
                    ExpeditionNumber(enemy.Sum()),ExpeditionNumber(max.Sum()),vitals,before.dungeonCoins.ToString(),battle.coins.ToString(),
                    battle.teamExperience.ToString(),paid.teamLevel.ToString(),paid.teamExperience.ToString(),ExpeditionPrizes(new[]{chest}),
                    ExpeditionPrizes(milestone),paid.dungeonCoins.ToString(),paid.energy.ToString(),paid.GetItemCount(ExpeditionKittyStone).ToString()})+"\n");
            }
            File.WriteAllText(Path.Combine(folder,ExpeditionWallet),ExpeditionBalances(Saved()));
            Debug.Log("DUNGEON_EXPEDITION_COMPLETE floors=10 log="+log);
        }
    }
}
#endif
