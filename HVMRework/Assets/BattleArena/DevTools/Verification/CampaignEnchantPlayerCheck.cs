#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignEnchantPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignEnchantPlayerCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareEnchantPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,70, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=21;
                p.Hero(1).level=21; p.Hero(1).rank=2;
                p.coins=11200; p.introductoryBattleWon=true; p.completedStages.Add(1);
                CampaignPlayerCheck.Require(Items.ItemCatalog.Load().TryGetEquipment(1,2,out var rank),"Missing Thunder's second rank.");
                foreach(int itemId in rank.ItemIds) p.AddItem(itemId,1);
                p.items.Add(new ItemQuantity{id=368,count=1});p.items.Add(new ItemQuantity{id=368,count=1});
            });
            ProfileStores.OpenProgress(catalog,core.folder).Equip(1,3);
        }

        internal IEnumerator EnchantPlayerScenario()
        {
            bool opening=core.checkMode=="enchant-equipment";
            string proof=Path.Combine(core.folder,"enchant-hero-1.txt");
            string State()=>core.Saved().Hero(1).EquipmentEnchantingComponent.EnchantmentPoints(3)+"|"+core.Saved().coins+"|"+core.Saved().GetItemCount(368)+"|"+
                core.Saved().dailyQuests.claimed.Contains(15);
            if(opening)
            {
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding5");
                CampaignPlayerCheck.Click("CityBuilding5"); yield return CampaignPlayerCheck.AwaitButton("EnchantMaterial368");
                CampaignPlayerCheck.Click("EnchantMaterial368"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("EnchantCost").GetComponent<Text>().text.Contains("5") &&
                    CampaignPlayerCheck.ButtonNamed("ApplyEnchant"), "The City Hall of Magic has no payable quote.");
                CampaignPlayerCheck.Click("ApplyEnchant"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins==5600 && core.Saved().GetItemCount(368)==1 && core.Saved().Hero(1).EquipmentEnchantingComponent.EnchantmentPoints(3)==4 &&
                    (core.Saved().dailyQuests?.Progress(15)??0)==0,"Partial investment erroneously earned a daily mark.");
                yield return new WaitForEndOfFrame(); core.Capture("enchantment-half.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
                CampaignPlayerCheck.Click("CityBuilding1"); yield return CampaignPlayerCheck.AwaitButton("WorldChapter1"); CampaignPlayerCheck.Click("WorldChapter1");
                yield return CampaignPlayerCheck.AwaitButton("Quests"); CampaignPlayerCheck.Click("Quests"); yield return CampaignPlayerCheck.AwaitButton("DailyQuestTab");
                CampaignPlayerCheck.Click("DailyQuestTab"); yield return CampaignPlayerCheck.AwaitButton("GoToDailyQuest15");
                CampaignPlayerCheck.Click("GoToDailyQuest15"); yield return CampaignPlayerCheck.AwaitButton("EnchantMaterial368"); CampaignPlayerCheck.Click("EnchantMaterial368");
                yield return new WaitForEndOfFrame(); core.Capture("enchantment-preview.png");
                CampaignPlayerCheck.Click("ApplyEnchant"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().coins==0 && core.Saved().GetItemCount(368)==0 && core.Saved().Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels()[3]==1 &&
                    core.Saved().dailyQuests.Progress(15)==1 && !CampaignPlayerCheck.ButtonNamed("ApplyEnchant"),
                    "One paid star, both material stacks or completed daily credit did not persist.");
                yield return new WaitForEndOfFrame(); core.Capture("enchantment-paid.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("ClaimQuest15"); CampaignPlayerCheck.Click("ClaimQuest15"); yield return null;
                while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) {core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward();yield return null;}
                CampaignPlayerCheck.Require(core.Saved().coins==4000 && core.Saved().dailyQuests.claimed.Contains(15) && !CampaignPlayerCheck.ButtonNamed("ClaimQuest15"),
                    "Quest 15 payout, return route or single-claim state.");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("Stage1");
                var catalog=CampaignCatalog.Load();
                catalog.TryGetStage(1,out var stage);
                var initial=core.Saved();
                var baseFight=new BattleSession(FighterCatalog.Load(),catalog,stage,initial.team,id=>initial.Hero(id).level,
                    id=>initial.Hero(id).equipment,id=>initial.Hero(id).rank,(id,skill)=>initial.Hero(id).SkillLevelOverride(skill),
                    id=>initial.Hero(id).stars);
                var baseHero=baseFight.Heroes.Single(h=>h.UnitId==1);
                CampaignPlayerCheck.Click("Stage1");yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
                yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
                var fight=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
                var hero=fight.Heroes.Single(h=>h.UnitId==1);
                CampaignPlayerCheck.Require(Math.Abs(hero.GetAttribute("PHYSICAL_ARMOR")-baseHero.GetAttribute("PHYSICAL_ARMOR")-3)<0.0001f &&
                    hero.GetAttribute("HP_RECOVERY")==baseHero.GetAttribute("HP_RECOVERY")+60,"Paid helmet absent from actual battle.");
                File.WriteAllLines(Path.Combine(core.folder,"enchantment-fight.tsv"),new[]{
                    "stage\thero\tslot\titem\tstars\tattribute\twithout_star\tworn",
                    "1\t1\t4\t181\t1\tPHYSICAL_ARMOR\t"+baseHero.GetAttribute("PHYSICAL_ARMOR").ToString("R",System.Globalization.CultureInfo.InvariantCulture)+
                        "\t"+hero.GetAttribute("PHYSICAL_ARMOR").ToString("R",System.Globalization.CultureInfo.InvariantCulture),
                    "1\t1\t4\t181\t1\tHP_RECOVERY\t"+baseHero.GetAttribute("HP_RECOVERY").ToString("R",System.Globalization.CultureInfo.InvariantCulture)+
                        "\t"+hero.GetAttribute("HP_RECOVERY").ToString("R",System.Globalization.CultureInfo.InvariantCulture)});
                yield return new WaitForEndOfFrame();core.Capture("enchantment-fight.png");
                Time.timeScale=6;
                float deadline=Time.realtimeSinceStartup+60;
                while(!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int id in initial.team) if(CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    yield return null;
                }
                Time.timeScale=1;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && !CampaignProgress.Pending(core.Saved()),"The playing party did not finish the ordinary stage.");
                CampaignPlayerCheck.Click("Campaign");yield return null;
                while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) {core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward();yield return null;}
                File.WriteAllText(proof,State());
            }
            CampaignPlayerCheck.Require(State()==File.ReadAllText(proof),"Wallet, helmet, material or daily payout changed across restart.");
            yield return CampaignPlayerCheck.AwaitButton("Inventory");CampaignPlayerCheck.Click("Inventory");yield return CampaignPlayerCheck.AwaitButton("EnchantSlot3");
            CampaignPlayerCheck.Click("EnchantSlot3");yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("EnchantStars").GetComponent<Text>().text.StartsWith("1★") && !CampaignPlayerCheck.ButtonNamed("ApplyEnchant") &&
                GameObject.Find("EnchantStatPHYSICAL_ARMOR").GetComponent<Text>().text.EndsWith("8"),
                "Reopened equipped slot lost its enchantment.");
            yield return new WaitForEndOfFrame();core.Capture(core.checkMode+"-helmet.png");
            CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("OpenBag");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("EnchantSlot3"),"The worn-slot entry did not return to its equipment screen.");
            if(!opening)
            {
                long before=core.Saved().GetItemCount(368);
                CampaignPlayerCheck.Click("EquipAll"); yield return CampaignPlayerCheck.AwaitButton("ConfirmEquipAll");CampaignPlayerCheck.Click("ConfirmEquipAll");
                yield return CampaignPlayerCheck.AwaitButton("Promote");CampaignPlayerCheck.Click("Promote");yield return CampaignPlayerCheck.AwaitButton("RankContinue");
                CampaignPlayerCheck.Require(core.Saved().Hero(1).rank==3 && core.Saved().Hero(1).EquipmentEnchantingComponent.GetEnchantmentLevels().Length==0 &&
                    core.Saved().GetItemCount(368)==before+2,"The rank-up did not exchange the paid helmet for two dusts.");
                CampaignPlayerCheck.Click("RankContinue");yield return CampaignPlayerCheck.AwaitButton("OpenBag");CampaignPlayerCheck.Click("OpenBag");
                yield return CampaignPlayerCheck.AwaitButton("BagStack368");CampaignPlayerCheck.Click("BagStack368");yield return new WaitForEndOfFrame();
                core.Capture("enchantment-rank-dust.png");
                File.WriteAllText(Path.Combine(core.folder,"enchantment-rank.txt"),$"2\t3\t368\t{before}\t{core.Saved().GetItemCount(368)}");
            }
        }
    }
}
#endif
