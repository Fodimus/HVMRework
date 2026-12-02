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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareEnchantPlayerCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,70, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=21;
                p.Hero(1).level=21; p.Hero(1).rank=2;
                p.coins=11200; p.introductoryBattleWon=true; p.completedStages.Add(1);
                Require(Items.ItemCatalog.Load().TryGetEquipment(1,2,out var rank),"Missing Thunder's second rank.");
                foreach(int itemId in rank.ItemIds) p.AddItem(itemId,1);
                p.items.Add(new ItemQuantity{id=368,count=1});p.items.Add(new ItemQuantity{id=368,count=1});
            });
            ProfileStores.OpenProgress(catalog,folder).Equip(1,3);
        }

        IEnumerator EnchantPlayerScenario()
        {
            bool opening=checkMode=="enchant-equipment";
            string proof=Path.Combine(folder,"enchant-hero-1.txt");
            string State()=>Saved().Hero(1).EnchantmentPoints(3)+"|"+Saved().coins+"|"+Saved().GetItemCount(368)+"|"+
                Saved().dailyQuests.claimed.Contains(15);
            if(opening)
            {
                yield return AwaitButton("CityBuilding5");
                Click("CityBuilding5"); yield return AwaitButton("EnchantMaterial368");
                Click("EnchantMaterial368"); yield return null;
                Require(GameObject.Find("EnchantCost").GetComponent<Text>().text.Contains("5") &&
                    ButtonNamed("ApplyEnchant"), "The City Hall of Magic has no payable quote.");
                Click("ApplyEnchant"); yield return null;
                Require(Saved().coins==5600 && Saved().GetItemCount(368)==1 && Saved().Hero(1).EnchantmentPoints(3)==4 &&
                    (Saved().dailyQuests?.Progress(15)??0)==0,"Partial investment erroneously earned a daily mark.");
                yield return new WaitForEndOfFrame(); Capture("enchantment-half.png");
                Click("Back"); yield return AwaitButton("CityBuilding1");
                Click("CityBuilding1"); yield return AwaitButton("WorldChapter1"); Click("WorldChapter1");
                yield return AwaitButton("Quests"); Click("Quests"); yield return AwaitButton("DailyQuestTab");
                Click("DailyQuestTab"); yield return AwaitButton("GoToDailyQuest15");
                Click("GoToDailyQuest15"); yield return AwaitButton("EnchantMaterial368"); Click("EnchantMaterial368");
                yield return new WaitForEndOfFrame(); Capture("enchantment-preview.png");
                Click("ApplyEnchant"); yield return null;
                Require(Saved().coins==0 && Saved().GetItemCount(368)==0 && Saved().Hero(1).GetEnchantmentLevels()[3]==1 &&
                    Saved().dailyQuests.Progress(15)==1 && !ButtonNamed("ApplyEnchant"),
                    "One paid star, both material stacks or completed daily credit did not persist.");
                yield return new WaitForEndOfFrame(); Capture("enchantment-paid.png");
                Click("Back"); yield return AwaitButton("ClaimQuest15"); Click("ClaimQuest15"); yield return null;
                while(ButtonNamed("AcceptTeamReward")) {AcceptEarnedTeamReward();yield return null;}
                Require(Saved().coins==4000 && Saved().dailyQuests.claimed.Contains(15) && !ButtonNamed("ClaimQuest15"),
                    "Quest 15 payout, return route or single-claim state.");
                Click("Back"); yield return AwaitButton("Stage1");
                var catalog=CampaignCatalog.Load();
                catalog.TryGetStage(1,out var stage);
                var initial=Saved();
                var baseFight=new BattleSession(FighterCatalog.Load(),catalog,stage,initial.team,id=>initial.Hero(id).level,
                    id=>initial.Hero(id).equipment,id=>initial.Hero(id).rank,(id,skill)=>initial.Hero(id).SkillLevelOverride(skill),
                    id=>initial.Hero(id).stars);
                var baseHero=baseFight.Heroes.Single(h=>h.UnitId==1);
                Click("Stage1");yield return AwaitButton("StartBattle");Click("StartBattle");
                yield return ArenaWait(()=>FindFirstObjectByType<CampaignGame>()?.battle!=null,12);
                var fight=FindFirstObjectByType<CampaignGame>().battle;
                var hero=fight.Heroes.Single(h=>h.UnitId==1);
                Require(Math.Abs(hero.GetAttribute("PHYSICAL_ARMOR")-baseHero.GetAttribute("PHYSICAL_ARMOR")-3)<0.0001f &&
                    hero.GetAttribute("HP_RECOVERY")==baseHero.GetAttribute("HP_RECOVERY")+60,"Paid helmet absent from actual battle.");
                File.WriteAllLines(Path.Combine(folder,"enchantment-fight.tsv"),new[]{
                    "stage\thero\tslot\titem\tstars\tattribute\twithout_star\tworn",
                    "1\t1\t4\t181\t1\tPHYSICAL_ARMOR\t"+baseHero.GetAttribute("PHYSICAL_ARMOR").ToString("R",System.Globalization.CultureInfo.InvariantCulture)+
                        "\t"+hero.GetAttribute("PHYSICAL_ARMOR").ToString("R",System.Globalization.CultureInfo.InvariantCulture),
                    "1\t1\t4\t181\t1\tHP_RECOVERY\t"+baseHero.GetAttribute("HP_RECOVERY").ToString("R",System.Globalization.CultureInfo.InvariantCulture)+
                        "\t"+hero.GetAttribute("HP_RECOVERY").ToString("R",System.Globalization.CultureInfo.InvariantCulture)});
                yield return new WaitForEndOfFrame();Capture("enchantment-fight.png");
                Time.timeScale=6;
                float deadline=Time.realtimeSinceStartup+60;
                while(!ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int id in initial.team) if(ButtonNamed("Ultimate"+id)) Click("Ultimate"+id);
                    yield return null;
                }
                Time.timeScale=1;
                Require(ButtonNamed("Campaign") && !CampaignProgress.Pending(Saved()),"The playing party did not finish the ordinary stage.");
                Click("Campaign");yield return null;
                while(ButtonNamed("AcceptTeamReward")) {AcceptEarnedTeamReward();yield return null;}
                File.WriteAllText(proof,State());
            }
            Require(State()==File.ReadAllText(proof),"Wallet, helmet, material or daily payout changed across restart.");
            yield return AwaitButton("Inventory");Click("Inventory");yield return AwaitButton("EnchantSlot3");
            Click("EnchantSlot3");yield return null;
            Require(GameObject.Find("EnchantStars").GetComponent<Text>().text.StartsWith("1★") && !ButtonNamed("ApplyEnchant") &&
                GameObject.Find("EnchantStatPHYSICAL_ARMOR").GetComponent<Text>().text.EndsWith("8"),
                "Reopened equipped slot lost its enchantment.");
            yield return new WaitForEndOfFrame();Capture(checkMode+"-helmet.png");
            Click("Back");yield return AwaitButton("OpenBag");
            Require(ButtonNamed("EnchantSlot3"),"The worn-slot entry did not return to its equipment screen.");
            if(!opening)
            {
                long before=Saved().GetItemCount(368);
                Click("EquipAll"); yield return AwaitButton("ConfirmEquipAll");Click("ConfirmEquipAll");
                yield return AwaitButton("Promote");Click("Promote");yield return AwaitButton("RankContinue");
                Require(Saved().Hero(1).rank==3 && Saved().Hero(1).GetEnchantmentLevels().Length==0 &&
                    Saved().GetItemCount(368)==before+2,"The rank-up did not exchange the paid helmet for two dusts.");
                Click("RankContinue");yield return AwaitButton("OpenBag");Click("OpenBag");
                yield return AwaitButton("BagStack368");Click("BagStack368");yield return new WaitForEndOfFrame();
                Capture("enchantment-rank-dust.png");
                File.WriteAllText(Path.Combine(folder,"enchantment-rank.txt"),$"2\t3\t368\t{before}\t{Saved().GetItemCount(368)}");
            }
        }
    }
}
#endif
