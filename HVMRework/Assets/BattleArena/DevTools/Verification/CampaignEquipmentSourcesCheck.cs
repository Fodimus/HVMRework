#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignEquipmentSourcesCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignEquipmentSourcesCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareEquipmentSources()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=40;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=40;
                p.introductoryBattleWon=true;
                p.completedStages.Add(1); p.CampaignStageStars.RecordStageStars(1,3);
                p.completedStages.Add(2); p.CampaignStageStars.RecordStageStars(2,3);
                foreach (var hero in p.heroes) hero.level=40;
                p.Hero(1).rank=2;
                p.Hero(1).equipment=System.Array.Empty<int>();
                p.team=new[]{1,2,45};
                p.coins=1000;
                p.AddItem(102,1); p.AddItem(116,1);
            });
        }

        internal 
        static string SourceText(int stageId) =>
            GameObject.Find("SourceRow"+stageId).transform.Find("Drop").GetComponent<Text>().text;

        internal IEnumerator EquipmentSourcesScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Inventory"); CampaignPlayerCheck.Click("Inventory");
            if(core.checkMode=="equipment-sources-restore")
            {
                CampaignPlayerCheck.Require(core.Saved().Hero(1).equipment[4]==121 && core.Saved().autoBattleSequence==1 &&
                    core.Saved().completedStages.Contains(3) && core.Saved().equipmentCraftRevision==1,
                    "Missing crafted equipment, farm receipt or completed episode after restart.");
                var slot=GameObject.Find("ItemSlot4");
                CampaignPlayerCheck.Require(slot && slot.transform.Find("Worn"),"Restored gear is not marked worn.");
                yield return new WaitForEndOfFrame(); core.Capture("equipment-sources-04-restored.png");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("SlotSource1"); CampaignPlayerCheck.Click("SlotSource1");
            yield return CampaignPlayerCheck.AwaitButton("SourceStage3");
            CampaignPlayerCheck.Require(SourceText(3).Contains("100%") || SourceText(3).Contains("точно"),"Missing guaranteed first-clear roll.");
            CampaignPlayerCheck.Click("SourceStage3"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("SourceStage3"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("Recipe4"); CampaignPlayerCheck.Click("Recipe4");
            yield return CampaignPlayerCheck.AwaitButton("IngredientSource106"); CampaignPlayerCheck.Click("IngredientSource106");
            yield return CampaignPlayerCheck.AwaitButton("SourceStage3");
            CampaignPlayerCheck.Require(SourceText(3).Contains("35%") && SourceText(3).Contains("Первая победа"),
                "The stage must show its independent first-clear and repeat rewards.");
            yield return new WaitForEndOfFrame(); core.Capture("equipment-sources-01-chances.png");
            CampaignPlayerCheck.Click("SourceStage3"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            try
            {
                Time.timeScale=10;
                yield return CampaignArenaCheck.ArenaWait(()=>CampaignPlayerCheck.ButtonNamed("Campaign"),55);
            }
            finally { Time.timeScale=1; }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Campaign") && core.Saved().CampaignStageStars.BestStageStars(3)==3 && core.Saved().GetItemCount(106)>=1,
                "Native stage did not award the guaranteed component and three stars.");
            CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("SourceStage3");
            CampaignPlayerCheck.Require(!SourceText(3).Contains("Первая победа") && SourceText(3).Contains("35%"),
                "Claimed first-clear award still displayed as available.");
            CampaignPlayerCheck.Click("SourceStage3"); yield return CampaignPlayerCheck.AwaitButton("StageAutoBattle");
            var before=core.Saved(); CampaignPlayerCheck.Click("StageAutoBattle"); yield return CampaignPlayerCheck.AwaitButton("Campaign");
            var after=core.Saved();
            CampaignPlayerCheck.Require(after.autoBattleSequence==before.autoBattleSequence+1 && after.energy==before.energy-3 &&
                after.GetItemCount(106)>=before.GetItemCount(106),"Auto battle did not settle through the selected stage.");
            yield return new WaitForEndOfFrame(); core.Capture("equipment-sources-02-repeat.png");
            CampaignPlayerCheck.Click("Campaign"); yield return CampaignPlayerCheck.AwaitButton("SourceStage3"); CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CraftItem121");
            before=core.Saved(); CampaignPlayerCheck.Click("CraftItem121"); yield return CampaignPlayerCheck.AwaitButton("Equip4");
            after=core.Saved();
            CampaignPlayerCheck.Require(after.coins==before.coins-200 && after.GetItemCount(102)==before.GetItemCount(102)-1 &&
                after.GetItemCount(106)==before.GetItemCount(106)-1 && after.GetItemCount(116)==before.GetItemCount(116)-1 &&
                after.GetItemCount(121)==1,"Recipe consumed the wrong gold or ingredients.");
            CampaignPlayerCheck.Click("Equip4"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().Hero(1).equipment[4]==121 && core.Saved().GetItemCount(121)==0,"New gear did not enter the requested slot.");
            yield return new WaitForEndOfFrame(); core.Capture("equipment-sources-03-equipped.png");
        }
    }
}
#endif
