using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Items.Editor
{
    public static class EquipmentEnchantVerification
    {
        [MenuItem("Tools/Battle Arena/Verify worn enchantments")]
        public static void Run()
        {
            string dir=Path.Combine(Path.GetTempPath(),"battle-arena-enchant-"+Guid.NewGuid().ToString("N"));
            try
            {
                var catalog=CampaignCatalog.Load();
                var items=ItemCatalog.Load();
                var rules=EquipmentEnchantmentCatalog.Load();
                Verify(rules.OpenLevel==20 && rules.Grade(1).Capacity==0 && rules.Grade(2).Points.SequenceEqual(new[]{8}) &&
                    rules.Grade(3).Points.SequenceEqual(new[]{12,18,28}) && rules.Grade(6).Capacity==660 &&
                    rules.MaterialPoints(368)==4 && rules.MaterialPoints(369)==24 && rules.MaterialPoints(370)==80 &&
                    rules.MaterialPoints(124)==0 && rules.MaterialPoints(162)==0,"Source grades, dust and protected material IDs.");
                var store=ProfileStores.OpenJourney(dir,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
                store.Change(p=>
                {
                    p.coins=500000;p.teamLevel=19;p.Hero(1).level=21;p.Hero(1).rank=2;
                    p.AddItem(181,1);p.AddItem(101,1);
                    p.items.Add(new ItemQuantity{id=368,count=1});p.items.Add(new ItemQuantity{id=368,count=2});
                });
                var a=ProfileStores.OpenProgress(catalog,dir);
                var b=ProfileStores.OpenProgress(catalog,dir);
                a.Equip(1,3);a.Equip(1,0);
                Verify(a.Profile.Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels().Length==0 && !a.EquipmentEnchanting.GetEquipmentEnchantment(1,3,368).CanApply,"Legacy equipment and level gate.");
                store.Change(p=>p.teamLevel=20);
                Verify(!a.EquipmentEnchanting.GetEquipmentEnchantment(1,0,368).CanApply && !a.EquipmentEnchanting.GetEquipmentEnchantment(1,1,368).CanApply &&
                    !a.EquipmentEnchanting.GetEquipmentEnchantment(999,3,368).CanApply && !a.EquipmentEnchanting.GetEquipmentEnchantment(1,3,124).CanApply,"White, empty, missing hero and restricted material.");
                var first=a.EquipmentEnchanting.GetEquipmentEnchantment(1,3,368);
                Verify(first.CanApply && first.Gold==5600 && first.Gain==4 && first.NewStars==0,"Half a green star.");
                float[] Stats()
                {
                    var hero=a.Profile.Hero(1);
                    catalog.TryGetStage(1,out var stage);
                    var battle=new BattleSession(FighterCatalog.Load(),catalog,stage,new[]{1},_=>hero.level,_=>hero.equipment,_=>hero.rank,
                        enchantmentLevels:_=>hero.EquipmentEnchantingComponent.GetEnchantmentLevels());
                    return new[]{battle.Heroes[0].GetAttribute("PHYSICAL_ARMOR"),battle.Heroes[0].GetAttribute("HP_RECOVERY")};
                }
                var unenchanted=Stats();
                long initial=store.Load().coins;
                a.EquipmentEnchanting.EnchantEquipment(first);
                Reject(()=>b.EquipmentEnchanting.EnchantEquipment(first));
                Verify(store.Load().coins==initial-5600 && store.Load().GetItemCount(368)==2 && Stats().SequenceEqual(unenchanted) &&
                    (store.Load().dailyQuests?.Progress(15)??0)==0,"Partial deposit, stale price and premature skill or daily credit.");
                store.Change(p=>p.teamLevel=21);
                var second=b.EquipmentEnchanting.GetEquipmentEnchantment(1,3,368);
                Verify(second.Points==4 && second.NewStars==1,"Partial fill on second client.");
                catalog.TryGetStage(1,out var episode);
                var pending=b.Enter(episode);
                Reject(()=>a.EquipmentEnchanting.EnchantEquipment(second));
                b.Finish(episode,pending.token,false);
                store.Change(p=>p.coins=second.Gold-1);
                Reject(()=>a.EquipmentEnchanting.EnchantEquipment(second));
                Verify(store.Load().GetItemCount(368)==2 && store.Load().Hero(1).EquipmentEnchantingComponent.EnchantmentPoints(3)==4,"Rejections consumed dust.");
                store.Change(p=>p.coins=second.Gold);
                a.EquipmentEnchanting.EnchantEquipment(second);
                var stats=Stats();
                Verify(a.Profile.coins==0 && a.Profile.GetItemCount(368)==1 && a.Profile.dailyQuests.Progress(15)==1 &&
                    a.Profile.Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels().SequenceEqual(new[]{0,0,0,1,0,0}) &&
                    Math.Abs(stats[0]-unenchanted[0]-3)<0.0001f && stats[1]==unenchanted[1]+60,
                    $"Helmet: coins={a.Profile.coins}, dust={a.Profile.GetItemCount(368)}, daily={a.Profile.dailyQuests.Progress(15)}, " +
                    $"slots=[{string.Join(",",a.Profile.Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels())}], " +
                    $"armor {unenchanted[0]:R}→{stats[0]:R}, recovery {unenchanted[1]:R}→{stats[1]:R}.");
                Reject(()=>b.EquipmentEnchanting.EnchantEquipment(second));
                Verify(!b.EquipmentEnchanting.GetEquipmentEnchantment(1,3,368).CanApply,"Fully enchanted gear allowed another purchase.");
                var restored=ProfileStores.OpenProgress(catalog,dir);
                var claim=restored.DailyQuestProgress.ClaimDailyQuest(15,BattleArena.Portals.IslandRules.DayAt(BattleArena.Infrastructure.ProfileStores.Now));
                Verify(claim.Claimed && restored.Profile.coins==4000 && claim.Award.TeamExperience==5,"Daily objective reached and claimed.");
                items.TryGetEquipment(1,2,out var rank);
                for(int i=0;i<rank.ItemIds.Length;i++)
                {
                    if(i==0 || i==3) continue;
                    int slot=i;store.Change(p=>p.AddItem(rank.ItemIds[slot],1));restored.Equip(1,slot);
                }
                restored.HeroRankPromotionComponent.Promote(1,2);
                Verify(restored.Profile.Hero(1).rank==3 && restored.Profile.Hero(1).equipment.Length==0 &&
                    restored.Profile.Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels().Length==0 && restored.Profile.GetItemCount(368)==3,
                    "Promotion retained equipped stars or missed its two 4-point dusts.");
                Reject(()=>b.EquipmentEnchanting.EnchantEquipment(second));
                Debug.Log("Enchantment passed: 19/20/21 gates, partial payment, correct worn slot, +3 armor/+60 recovery, quest, promotion, atomic stale quote and restart.");
            }
            finally { if(Directory.Exists(dir)) Directory.Delete(dir,true); }
        }
        static void Verify(bool ok,string message) { if(!ok) throw new InvalidOperationException(message); }
        static void Reject(Action action)
        {
            try { action(); } catch(InvalidOperationException) { return; }
            throw new InvalidOperationException("Operation should have failed.");
        }
    }
}
