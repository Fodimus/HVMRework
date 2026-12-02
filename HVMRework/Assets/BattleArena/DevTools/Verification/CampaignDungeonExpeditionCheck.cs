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
    internal sealed class CampaignDungeonExpeditionCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDungeonExpeditionCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareDungeonExpedition()
        {
            if (core.checkMode=="dungeon-expedition-restore") return;
            CampaignPlayerCheck.Require(core.checkMode=="dungeon-expedition" && !File.Exists(Path.Combine(core.folder,"campaign-v1.json")),
                "The expedition fixture requires a fresh verification profile.");
            var campaign=CampaignCatalog.Load();
            const int level=28;
            CampaignPlayerCheck.Require(campaign.TryGetTeamLevel(level,out var cap) && cap.MaxHeroLevel>=level,"Published team cap");
            var gear=ItemCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(campaign,120, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=level;
                p.teamExperience=0; p.energy=120; p.coins=30000;
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.completedStages.AddRange(new[]{1,2,3,4});
                p.AddItem(126,10); // Flame's ten summon stones are supplied to this isolated QA profile.
                foreach (int id in CampaignPlayerCheck.ExpeditionHeroes)
                    for (int rank=1;rank<=3;rank++)
                    {
                        if (!gear.TryGetEquipment(id,rank,out var row)) throw new InvalidOperationException("Missing rank "+id+"/"+rank);
                        foreach (int itemId in row.ItemIds) p.AddItem(itemId,1);
                    }
            });
            var game=ProfileStores.OpenProgress(campaign,core.folder);
            game.CampaignQuestProgress.ClaimCampaignQuest(40001); // Stage 4 supplied Raven's ten stones.
            foreach (int id in new[]{4,3})
            {
                CampaignPlayerCheck.Require(global::BattleArena.Progression.HeroRecruitment.TryGetHeroPurchase(game.Profile,id,out var price) &&
                    game.Profile.GetItemCount(price.SoulStoneId)>=price.StonesRequired,"Published summon terms "+id);
                game.HeroRecruitment.PurchaseHero(id,0);
            }
            store.Change(p=>{foreach(int id in CampaignPlayerCheck.ExpeditionHeroes) p.Hero(id).level=level;});
            game=ProfileStores.OpenProgress(campaign,core.folder);
            foreach (int id in CampaignPlayerCheck.ExpeditionHeroes)
            {
                for(int rank=1;rank<=3;rank++)
                {
                    var available=game.HeroEquipmentBatchComponent.GetAvailableEquipment(id);
                    if (available.Slots.Length>0) game.HeroEquipmentBatchComponent.EquipAll(id,available);
                    if (rank==3) break;
                    CampaignPlayerCheck.Require(game.HeroRankPromotionComponent.GetRankPromotion(id).CanPromote,"Rank gate "+id+"/"+rank);
                    game.HeroRankPromotionComponent.Promote(id,rank);
                }
                game.Train(id,0);
                game.Train(id,0);
            }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ExpeditionHeroes.All(id=>game.Profile.Hero(id).rank==3 && game.Profile.Hero(id).stars==1 &&
                game.Profile.Hero(id).level==level) && game.Profile.DungeonProgressComponent.DungeonFloorNumber==1,"Starting party");
            Debug.Log("DUNGEON_EXPEDITION_FIXTURE five heroes at level 28 / rank 3 / one star, starter trio plus recruited Raven and Flame. " +
                "Seeded team/hero levels, stamina, gold, gear materials, Flame stones and known completion of campaign stages 1–4. " +
                "Public rank, summon, equipment and skill transactions were used.");
        }

        internal 
        static string ExpeditionNumber(float value) => value.ToString("R",CultureInfo.InvariantCulture);
        internal         static string ExpeditionItems(PlayerJourney player) => string.Join(",",(player.items ?? new List<ItemQuantity>())
            .Where(x=>x.count>0).OrderBy(x=>x.id).Select(x=>x.id+"="+x.count));

        internal 
        static string ExpeditionBalances(PlayerJourney p) => string.Join("\t",new[]{
            p.DungeonProgressComponent.DungeonFloorNumber.ToString(),p.DungeonProgressComponent.DungeonClearedThrough.ToString(),p.energy.ToString(),p.dungeonCoins.ToString(),
            p.coins.ToString(),p.gems.ToString(),p.teamLevel.ToString(),p.teamExperience.ToString(),
            string.Join(",",p.dungeon.claimedMilestones.OrderBy(x=>x)),ExpeditionItems(p),p.dungeon.lastBattle.token
        });

        internal 
        static void CheckExpeditionAward(PlayerJourney before,PlayerJourney after,DungeonReward[] rewards)
        {
            CampaignPlayerCheck.Require(after.dungeonCoins-before.dungeonCoins==rewards.Where(r=>r.Type==21).Sum(r=>r.Amount) &&
                after.energy-before.energy==rewards.Where(r=>r.Type==9).Sum(r=>r.Amount) &&
                after.coins==before.coins && after.gems==before.gems,"Loot changed the wrong wallet");
            foreach(var set in rewards.Where(r=>r.Type==1).GroupBy(r=>r.ItemId))
                CampaignPlayerCheck.Require(after.GetItemCount(set.Key)-before.GetItemCount(set.Key)==set.Sum(r=>r.Amount),"Item reward "+set.Key);
        }

        internal 
        static string ExpeditionPrizes(IEnumerable<DungeonReward> rewards) =>
            string.Join(",",rewards.Select(r=>r.Type+"/"+r.ItemId+"/"+r.Amount));

        internal 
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

        internal IEnumerator DungeonExpeditionScenario()
        {
            yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding19");
            if (core.checkMode=="dungeon-expedition-restore")
            {
                var saved=core.Saved();
                CampaignPlayerCheck.Require(File.ReadAllText(Path.Combine(core.folder,CampaignPlayerCheck.ExpeditionWallet))==ExpeditionBalances(saved) &&
                    File.ReadAllLines(Path.Combine(core.folder,CampaignPlayerCheck.ExpeditionEvidence)).Length==11,"Balances or ten floor records changed after restart");
                CampaignPlayerCheck.Require(saved.DungeonProgressComponent.DungeonFloorNumber==11 && saved.DungeonProgressComponent.DungeonClearedThrough==10 && saved.GetItemCount(CampaignPlayerCheck.ExpeditionKittyStone)>=10 &&
                    !CampaignProgress.Pending(saved) && Enumerable.Range(1,10).All(saved.DungeonProgressComponent.DungeonMilestoneClaimed),"Restored floor, team or Kitty stones");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("DungeonGateOpen")==DungeonCatalog.Load().TryGetFloor(11,out _),"Floor 11 gate disagrees with the available battle data");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("DungeonMilestone10"),"The paid tenth milestone can be clicked");
                var service=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                bool rejected=false;
                try {service.DungeonProgress.ClaimDungeonMilestone(10);} catch(InvalidOperationException){rejected=true;}
                CampaignPlayerCheck.Require(rejected && ExpeditionBalances(core.Saved())==ExpeditionBalances(saved),"Repeated milestone changed the profile");
                yield return new WaitForEndOfFrame();
                core.Capture("dungeon-expedition-restored.png");
                Debug.Log("DUNGEON_EXPEDITION_RESTORED floor=11 milestones=10 kitty="+saved.GetItemCount(CampaignPlayerCheck.ExpeditionKittyStone));
                yield break;
            }
            CampaignPlayerCheck.Require(core.checkMode=="dungeon-expedition" && core.Saved().DungeonProgressComponent.DungeonFloorNumber==1,"Wrong expedition mode or profile");
            var catalog=DungeonCatalog.Load();
            var campaign=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetFloor(10,out _),"The published tenth battle is missing.");
            string log=Path.Combine(core.folder,CampaignPlayerCheck.ExpeditionEvidence);
            File.WriteAllText(log,"floor\treceipt\tparty\tenergy_before\tenergy_paid\tenergy_after_battle\tdamage\tenemy_remaining\tenemy_max\thero_id_hp_max_mp\tdungeon_coins_before\tbattle_coins\tbattle_xp\tteam_level\tremaining_team_xp\tchest_type_id_amount\tmilestone_type_id_amount\tdungeon_coins_end\tenergy_end\tkitty_stones_end\n");
            for(int floor=1;floor<=10;floor++)
            {
                CampaignPlayerCheck.Require(catalog.TryGetFloor(floor,out var definition) && catalog.TryGetMilestone(floor,out _),"Missing published floor "+floor);
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonGateOpen");
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonChooseSquad");
                var before=core.Saved();
                if(floor==1)
                    foreach (int id in CampaignPlayerCheck.ExpeditionHeroes)
                        if (!core.Saved().DungeonProgressComponent.DungeonSelectedTeam.Contains(id)) yield return core.CampaignDungeonCheck.DungeonPress("Hero"+id);
                var squad=core.Saved().DungeonProgressComponent.DungeonSelectedTeam;
                var eligible=CampaignPlayerCheck.ExpeditionHeroes.Where(id=>before.DungeonProgressComponent.DungeonHeroHealthFraction(id)>0).ToArray();
                CampaignPlayerCheck.Require(squad.Length>0 && squad.OrderBy(id=>id).SequenceEqual(eligible.OrderBy(id=>id)),"Living roster "+floor);
                yield return core.CampaignDungeonCheck.DungeonPress("StartBattle");
                var started=core.Saved();
                CampaignPlayerCheck.Require(started.attempt.Kind==StageAttemptKind.Dungeon && started.attempt.stageId==floor &&
                    started.attempt.team.SequenceEqual(squad) && started.attempt.energyPaid==definition.EnergyCost &&
                    started.energy==before.energy-definition.EnergyCost,"Entry/price "+floor);
                var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
                var fight=(BattleSession)typeof(CampaignScene).GetField("battle",BindingFlags.NonPublic|BindingFlags.Instance).GetValue(game);
                CampaignPlayerCheck.Require(fight!=null,"Missing real combat session "+floor);
                yield return core.CampaignDungeonCheck.DungeonPlayToResult();
                var end=core.Saved();
                var battle=end.dungeon.lastBattle;
                var participants=squad.Select(id=>fight.Heroes.Single(h=>!h.IsSummon && h.UnitId==id)).ToArray();
                string vitals=string.Join(",",participants.Select(h=>h.UnitId+":"+ExpeditionNumber(h.Health)+"/"+ExpeditionNumber(h.MaxHealth)+"/"+ExpeditionNumber(h.Energy)));
                var enemy=end.dungeon.enemyHealth;
                var max=end.dungeon.enemyMaxHealth;
                Debug.Log("DUNGEON_EXPEDITION_FIGHT floor="+floor+" win="+battle.victory+" damage="+ExpeditionNumber(battle.damage)+" hero_hp_max_mp="+vitals);
                if (floor==5 || floor==10) {yield return new WaitForEndOfFrame(); core.Capture("dungeon-expedition-floor"+floor+".png");}
                CampaignPlayerCheck.Require(battle.floor==floor && battle.token==started.attempt.token && battle.victory && !CampaignProgress.Pending(end) &&
                    battle.progress>=.99999f && enemy.All(h=>h==0) && Math.Abs(battle.damage-max.Sum())<.25f &&
                    battle.coins==definition.VictoryCoins && battle.teamExperience==definition.TeamExperience &&
                    end.energy==started.energy && end.dungeonCoins-before.dungeonCoins==battle.coins &&
                    ExpeditionExperience(campaign,before,end)==battle.teamExperience,"Victory, damage and payout floor "+floor);
                foreach(var h in participants)
                    CampaignPlayerCheck.Require(Math.Abs(end.DungeonProgressComponent.DungeonHeroHealthFraction(h.UnitId)-h.Health/h.MaxHealth)<.001f &&
                        Math.Abs(end.DungeonProgressComponent.DungeonHeroEnergy(h.UnitId)-(h.IsAlive?h.Energy:0))<.01f,"Recorded vitals "+floor+"/"+h.UnitId);
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonResultContinue");
                var chest=end.dungeon.chestRewards[0];
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonChest0");
                var treasure=core.Saved();
                CampaignPlayerCheck.Require(treasure.dungeon.OpenedChestCount==1 && !CampaignPlayerCheck.ButtonNamed("DungeonChest0"),"Free choice "+floor);
                CheckExpeditionAward(end,treasure,new[]{chest});
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonAdvance");
                var advanced=core.Saved();
                CampaignPlayerCheck.Require(advanced.DungeonProgressComponent.DungeonFloorNumber==floor+1 && !advanced.DungeonProgressComponent.DungeonMilestoneClaimed(floor),"Advance before milestone "+floor);
                yield return CampaignPlayerCheck.AwaitButton("DungeonMilestone"+floor);
                if(floor==10) {yield return new WaitForEndOfFrame();core.Capture("dungeon-expedition-kitty.png");}
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonMilestone"+floor);
                var paid=core.Saved();
                CampaignPlayerCheck.Require(catalog.TryGetMilestone(floor,out var milestone) && paid.DungeonProgressComponent.DungeonMilestoneClaimed(floor) &&
                    !CampaignPlayerCheck.ButtonNamed("DungeonMilestone"+floor),"Milestone "+floor);
                CheckExpeditionAward(advanced,paid,milestone);
                if(floor==10) CampaignPlayerCheck.Require(paid.GetItemCount(CampaignPlayerCheck.ExpeditionKittyStone)-advanced.GetItemCount(CampaignPlayerCheck.ExpeditionKittyStone)==10,"Kitty ×10");
                File.AppendAllText(log,string.Join("\t",new[]{floor.ToString(),battle.token,string.Join(",",squad),
                    before.energy.ToString(),started.attempt.energyPaid.ToString(),end.energy.ToString(),ExpeditionNumber(battle.damage),
                    ExpeditionNumber(enemy.Sum()),ExpeditionNumber(max.Sum()),vitals,before.dungeonCoins.ToString(),battle.coins.ToString(),
                    battle.teamExperience.ToString(),paid.teamLevel.ToString(),paid.teamExperience.ToString(),ExpeditionPrizes(new[]{chest}),
                    ExpeditionPrizes(milestone),paid.dungeonCoins.ToString(),paid.energy.ToString(),paid.GetItemCount(CampaignPlayerCheck.ExpeditionKittyStone).ToString()})+"\n");
            }
            File.WriteAllText(Path.Combine(core.folder,CampaignPlayerCheck.ExpeditionWallet),ExpeditionBalances(core.Saved()));
            Debug.Log("DUNGEON_EXPEDITION_COMPLETE floors=10 log="+log);
        }
    }
}
#endif
