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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareEquipmentSources()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=40;
                p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=40;
                p.introductoryBattleWon=true;
                p.completedStages.Add(1); p.RecordStageStars(1,3);
                p.completedStages.Add(2); p.RecordStageStars(2,3);
                foreach (var hero in p.heroes) hero.level=40;
                p.Hero(1).rank=2;
                p.Hero(1).equipment=System.Array.Empty<int>();
                p.team=new[]{1,2,45};
                p.coins=1000;
                p.AddItem(102,1); p.AddItem(116,1);
            });
        }

        static string SourceText(int stageId) =>
            GameObject.Find("SourceRow"+stageId).transform.Find("Drop").GetComponent<Text>().text;

        IEnumerator EquipmentSourcesScenario()
        {
            yield return AwaitButton("Inventory"); Click("Inventory");
            if(checkMode=="equipment-sources-restore")
            {
                Require(Saved().Hero(1).equipment[4]==121 && Saved().autoBattleSequence==1 &&
                    Saved().completedStages.Contains(3) && Saved().equipmentCraftRevision==1,
                    "Missing crafted equipment, farm receipt or completed episode after restart.");
                var slot=GameObject.Find("ItemSlot4");
                Require(slot && slot.transform.Find("Worn"),"Restored gear is not marked worn.");
                yield return new WaitForEndOfFrame(); Capture("equipment-sources-04-restored.png");
                yield break;
            }
            yield return AwaitButton("SlotSource1"); Click("SlotSource1");
            yield return AwaitButton("SourceStage3");
            Require(SourceText(3).Contains("100%") || SourceText(3).Contains("точно"),"Missing guaranteed first-clear roll.");
            Click("SourceStage3"); yield return AwaitButton("StartBattle"); Click("Back");
            yield return AwaitButton("SourceStage3"); Click("Back");
            yield return AwaitButton("Recipe4"); Click("Recipe4");
            yield return AwaitButton("IngredientSource106"); Click("IngredientSource106");
            yield return AwaitButton("SourceStage3");
            Require(SourceText(3).Contains("35%") && SourceText(3).Contains("Первая победа"),
                "The stage must show its independent first-clear and repeat rewards.");
            yield return new WaitForEndOfFrame(); Capture("equipment-sources-01-chances.png");
            Click("SourceStage3"); yield return AwaitButton("StartBattle"); Click("StartBattle");
            try
            {
                Time.timeScale=10;
                yield return ArenaWait(()=>ButtonNamed("Campaign"),55);
            }
            finally { Time.timeScale=1; }
            Require(ButtonNamed("Campaign") && Saved().BestStageStars(3)==3 && Saved().GetItemCount(106)>=1,
                "Native stage did not award the guaranteed component and three stars.");
            Click("Campaign"); yield return AwaitButton("SourceStage3");
            Require(!SourceText(3).Contains("Первая победа") && SourceText(3).Contains("35%"),
                "Claimed first-clear award still displayed as available.");
            Click("SourceStage3"); yield return AwaitButton("StageAutoBattle");
            var before=Saved(); Click("StageAutoBattle"); yield return AwaitButton("Campaign");
            var after=Saved();
            Require(after.autoBattleSequence==before.autoBattleSequence+1 && after.energy==before.energy-3 &&
                after.GetItemCount(106)>=before.GetItemCount(106),"Auto battle did not settle through the selected stage.");
            yield return new WaitForEndOfFrame(); Capture("equipment-sources-02-repeat.png");
            Click("Campaign"); yield return AwaitButton("SourceStage3"); Click("Back");
            yield return AwaitButton("CraftItem121");
            before=Saved(); Click("CraftItem121"); yield return AwaitButton("Equip4");
            after=Saved();
            Require(after.coins==before.coins-200 && after.GetItemCount(102)==before.GetItemCount(102)-1 &&
                after.GetItemCount(106)==before.GetItemCount(106)-1 && after.GetItemCount(116)==before.GetItemCount(116)-1 &&
                after.GetItemCount(121)==1,"Recipe consumed the wrong gold or ingredients.");
            Click("Equip4"); yield return null;
            Require(Saved().Hero(1).equipment[4]==121 && Saved().GetItemCount(121)==0,"New gear did not enter the requested slot.");
            yield return new WaitForEndOfFrame(); Capture("equipment-sources-03-equipped.png");
        }
    }
}
#endif
