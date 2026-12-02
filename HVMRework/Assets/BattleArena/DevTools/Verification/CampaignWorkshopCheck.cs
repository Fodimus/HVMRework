#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.IO;
using System.Linq;
using System.Text;
using BattleArena.Campaign;
using BattleArena.Progression;
using BattleArena.Quests;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareWorkshop()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.introductoryBattleWon=true;
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=25;
                p.landingMap=LandingMap.City;
                p.workshopCreatedAt=DateTimeOffset.UtcNow.AddDays(-3).ToUnixTimeSeconds();
                p.coins=500000; p.gems=100;
            });
        }

        IEnumerator WorkshopScenario()
        {
            yield return AwaitButton("CityBuilding4");
            long opened=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
            Click("CityBuilding4"); yield return AwaitButton("WorkshopOpen1");
            string proof=Path.Combine(folder,"workshop-inventory.tsv");
            if (checkMode=="workshop-open")
            {
                Require(ButtonNamed("WorkshopOpen1") && !GameObject.Find("WorkshopPack1") &&
                    FindObjectsByType<UnityEngine.UI.Text>(FindObjectsSortMode.None).Any(t=>t.name=="FreeTimer" && t.text=="Бесплатно · 5/5"),
                    "The free iron offer must display 5/5 and only its free opening button");
                yield return new WaitForEndOfFrame(); Capture("workshop-offers.png");
                var view=FindFirstObjectByType<Presentation.CampaignView>();
                var cards=WorkshopCatalog.Offers.Select(o=>Saved().WorkshopCard(o,opened)).ToArray();
                var ids=cards.Single(c=>c.Offer.ChestId==45).FeaturedHeroes;
                int boundary=ids.Length/3;
                for (int step=boundary;step<=boundary+1;step++)
                {
                    view.WorkshopView.PaintWorkshopPortraits(global::BattleArena.Presentation.WorkshopView.WorkshopPortraitSeconds*step+2);
                    for (int i=0;i<3;i++)
                    {
                        int id=ids[(step*3+i)%ids.Length];
                        var text=GameObject.Find("LegendName"+i).GetComponent<UnityEngine.UI.Text>();
                        Require(Collection.HeroCollectionRules.Load().TryGetHero(id,out var hero) && text.text==hero.Name,
                            "Workshop portrait disappeared or repeated after wrapping, expected "+id);
                    }
                    if (step==boundary) Capture("workshop-carousel-wrap.png");
                }
                view.WorkshopView.PaintWorkshopPortraits(global::BattleArena.Presentation.WorkshopView.WorkshopPortraitSeconds-.7);
                var overlays=FindObjectsByType<UnityEngine.UI.RawImage>(FindObjectsSortMode.None)
                    .Where(image=>image.name=="NextPortrait").ToArray();
                Require(overlays.Length==3 && overlays.All(image=>image.enabled && image.texture && Mathf.Abs(image.color.a-.5f)<.01f),
                    "Workshop crossfade must display three incoming hero portraits");
                Click("Back"); yield return AwaitButton("CityQuests"); Click("CityQuests");
                yield return AwaitButton("DailyQuestTab"); Click("DailyQuestTab");
                yield return AwaitButton("GoToDailyQuest17"); Click("GoToDailyQuest17");
                yield return AwaitButton("WorkshopOpen1");
                var table=new StringBuilder("chest\tcount\tprice\tcurrency\ttype\titem\tamount\tbefore\tafter\n");
                foreach (var (id,count,free,price) in new[]{(1,1,true,0),(2,1,true,0),(45,1,true,0),(45,1,false,80),(1,10,false,135000)})
                {
                    var before=Saved();
                    if (id==45 && !free) Click("WorkshopRepeat");
                    else Click((count==1 ? "WorkshopOpen" : "WorkshopPack")+id);
                    yield return AwaitButton("WorkshopDone");
                    var after=Saved();
                    var receipt=after.workshopReceipts.Last();
                    Require(receipt.chestId==id && receipt.count==count && receipt.free==free && receipt.price==price &&
                        before.coins-after.coins==(receipt.currency==1 ? price : 0) &&
                        before.gems-after.gems==(receipt.currency==2 ? price : 0),"Workshop fee or free charge");
                    foreach (var row in receipt.rewards)
                    {
                        long old=before.GetItemCount(row.itemId), balance=after.GetItemCount(row.itemId);
                        Require(row.type==1 && balance-old==row.amount && row.amount>0,"Workshop bag did not receive a displayed item");
                        table.AppendLine($"{id}\t{count}\t{price}\t{receipt.currency}\t{row.type}\t{row.itemId}\t{row.amount}\t{old}\t{balance}");
                    }
                    if (id==45 && !free) { yield return new WaitForEndOfFrame(); Capture("workshop-legend-loot.png"); }
                    if (id==45 && free) continue;
                    Click("WorkshopDone"); yield return AwaitButton("LastWorkshopLoot");
                }
                Require(Saved().coins==365000 && Saved().gems==20 &&
                    Saved().dailyQuests.Progress(DailyQuestCatalog.WorkshopChests)==5,"Workshop wallet and daily quest");
                File.WriteAllText(proof,table.ToString());
                Click("Back");
                yield return AwaitButton("ClaimQuest17"); Click("ClaimQuest17"); yield return null;
                if (ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
                Require(Saved().dailyQuests.claimed.Contains(17),"Five workshop openings were not redeemable in the journal");
                yield return new WaitForEndOfFrame(); Capture("workshop-daily-quest.png");
            }
            else
            {
                Require(File.Exists(proof) && Saved().workshopReceipts.Count==5 && Saved().dailyQuests.claimed.Contains(17),
                    "Workshop or daily receipt did not survive restart");
                var saved=Saved();
                Click("LastWorkshopLoot"); yield return AwaitButton("WorkshopDone");
                Require(saved.coins==Saved().coins && saved.gems==Saved().gems &&
                    saved.workshopReceipts.Last().rewards.All(r=>Saved().GetItemCount(r.itemId)==saved.GetItemCount(r.itemId)),
                    "Viewing a workshop receipt changed the wallet or bag");
                yield return new WaitForEndOfFrame(); Capture("workshop-restored.png");
            }
        }
    }
}
#endif
