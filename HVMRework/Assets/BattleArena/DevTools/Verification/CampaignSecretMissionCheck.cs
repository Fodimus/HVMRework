#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Ports;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        int recordedBookClips;

        IEnumerator WaitForPrintedPages()
        {
            var opening=GameObject.Find("BookOpening")?.GetComponent<IllustrationMotionGraphic>();
            string clip=opening ? opening.ClipName : "settled";
            bool record=opening && Environment.GetCommandLineArgs().Contains("-episode-record-dialogue");
            string prefix=checkMode+"-"+recordedBookClips+"-"+clip;
            recordedBookClips++;
            float started=Time.realtimeSinceStartup, next=0;
            int frames=0;
            var timings=new System.Text.StringBuilder();
            while((GameObject.Find("BookOpening") || !GameObject.Find("BookPage2")) && Time.realtimeSinceStartup-started<6)
            {
                float age=Time.realtimeSinceStartup-started;
                if(record && age>=next)
                {
                    string name=prefix+"-"+frames.ToString("D3");
                    frames++;
                    ScreenCapture.CaptureScreenshot(Path.Combine(folder,name+".png"));
                    timings.AppendLine(name+"\t"+age.ToString("F4",System.Globalization.CultureInfo.InvariantCulture));
                    next=age+1f/15;
                }
                yield return null;
            }
            if(record) File.WriteAllText(Path.Combine(folder,prefix+".tsv"),timings.ToString());
            Require(!GameObject.Find("BookOpening") && GameObject.Find("BookPage2"),"Book animation did not settle on its printed spread.");
        }
        static readonly string[] ExpectedBookIntro = {
            "Книга на адском наречии, хм..", "Вам никогда не проникнуть в тайны этого фолианта!",
            "Да? А я, кажется, знаю, кто может нам помочь!"
        };

        void PrepareBookBoundary(int stars)
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) throw new InvalidOperationException("Use a fresh book boundary profile.");
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                for(int stage=1;stage<=stars/3;stage++){p.completedStages.Add(stage); p.RecordStageStars(stage,3);}
                if (stars%3!=0) { int stage=stars/3+1; p.completedStages.Add(stage); p.RecordStageStars(stage,stars%3); }
                p.AddItem(100022,1); p.forbiddenBookIntroduction=5;
                p.forbiddenBookOpenWindow=1; p.forbiddenBookStartedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.coins=3253; p.energy=27; p.landingMap=LandingMap.Chapter;
            });
        }

        IEnumerator RevealBookControl(string name)
        {
            yield return AwaitButton(name);
            var button=ButtonNamed(name);
            var scroll=button.GetComponentInParent<ScrollRect>();
            var rectangle=(RectTransform)button.transform;
            var center=scroll.content.InverseTransformPoint(rectangle.TransformPoint(rectangle.rect.center));
            float offset=scroll.content.rect.width-scroll.viewport.rect.width;
            scroll.StopMovement();
            scroll.horizontalNormalizedPosition=Mathf.Clamp01((center.x-scroll.content.rect.xMin-scroll.viewport.rect.width/2)/offset);
            Canvas.ForceUpdateCanvases();
            yield return null;
            var point=scroll.viewport.InverseTransformPoint(rectangle.TransformPoint(rectangle.rect.center));
            Require(scroll.viewport.rect.Contains(point),"The track could not scroll to "+name);
        }

        IEnumerator PartialBookScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            const string prefix="episode-first-map-book-partial";
            int stars=int.Parse(checkMode.Substring(prefix.Length));
            int[] thresholds={0,12,32,56,80,110,140,170,200,240};
            int[] art={6,2,3,4,5,1,7,8,9,10};
            int last=thresholds.Count(t=>t<=stars), arrows=1+thresholds.Skip(1).Count(t=>t<stars);
            var book=StoryBookCatalog.Load();
            yield return AwaitButton("MissionRead1");
            foreach(var chapter in book.chapters)
                Require(chapter.art==art[chapter.number-1] && ButtonNamed("MissionRead"+chapter.number)==(chapter.number<=last),
                    "Incorrect cover art or eligibility at "+stars+" stars, chapter "+chapter.number);
            string control="MissionRead"+last;
            yield return RevealBookControl(control);
            frame("visible-cover-"+last+"-at-"+stars);
            yield return null;
            yield return press(control,0,null);
            yield return WaitForPrintedPages();
            Require(GameObject.Find("BookPage1").GetComponent<RawImage>().texture.name=="Chapter"+last+"Page1" &&
                Saved().forbiddenBookChapter==last && !ButtonNamed("BookNext"),"Cover opened the wrong chapter.");
            if(last>1 && arrows>1)
            {
                yield return press("BookPrevious",0,null);
                yield return WaitForPrintedPages();
                Require((bool)ButtonNamed("BookNext")== (last<=arrows) && Saved().forbiddenBookChapter==last-1,
                    "Next arrow ignored the strict star threshold.");
            }
            yield return press("BookClose",0,null);
            yield return RevealBookControl(control);
            Require(Saved().forbiddenBookOpenWindow==1,"Reader did not return to the track.");
        }

        IEnumerator BookTrackScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            var catalog=StoryBookCatalog.Load();
            var granted=catalog.rewards.Where(r=>r.CanGrant).ToArray();
            var other=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            int initialPoints=SkillProgressionRules.Load().MaxSkillPoints;
            yield return AwaitButton("MissionRead1");
            if(!checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                foreach(var reward in granted)
                {
                    string name="MissionClaim"+reward.stars;
                    yield return RevealBookControl(name);
                    yield return press(name,0,null);
                    if (reward.kind=="chest")
                    {
                        yield return AwaitButton("BookChestDone");
                        Require(GameObject.Find("RaidLoot") && Saved().forbiddenBookChests.Find(r=>r.stars==reward.stars)?.count==reward.amount,
                            "The book chest did not open or persist the rolled prizes.");
                        yield return press("BookChestDone",0,null);
                    }
                    yield return AwaitButton("MissionRead1");
                    Require(!ButtonNamed(name) && Saved().HasBookReward(reward.stars),"Claim was not persisted at "+reward.stars);
                    other.ClaimBookReward(reward.stars);
                }
                frame("claimed-free-track");
                yield return new WaitForSecondsRealtime(.25f);
            }
            foreach(var reward in granted) other.ClaimBookReward(reward.stars);
            var profile=Saved();
            var receipts=profile.forbiddenBookChests;
            Require(receipts!=null && receipts.Count==granted.Count(r=>r.kind=="chest") &&
                receipts.All(r=>r.level==1 && r.rewards.Count>0),"Duplicate or incorrect book chest receipts.");
            int potionsFromChests=receipts.SelectMany(r=>r.rewards).Where(r=>r.type==1 && r.itemId==218).Sum(r=>r.amount);
            Require(profile.coins==3253+88000 && profile.energy==27+190 && profile.skillPoints==initialPoints+15 &&
                profile.GetItemCount(218)==17+potionsFromChests && profile.forbiddenBookClaimedMilestones.Distinct().Count()==granted.Length,
                "Wrong totals after collecting and retrying the free track.");
            foreach(var chest in catalog.rewards.Where(r=>!r.CanGrant))
                Require(!profile.HasBookReward(chest.stars) && !ButtonNamed("MissionClaim"+chest.stars),"Unknown chest marked as paid.");
        }

        IEnumerator BookBoundaryScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            bool twelve=checkMode.Contains("boundary12");
            int stars=twelve?12:15;
            IEnumerator VerifySpread(int chapter)
            {
                yield return AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                var left=GameObject.Find("BookPage1")?.GetComponent<RawImage>();
                var right=GameObject.Find("BookPage2")?.GetComponent<RawImage>();
                Require(left && right && left.texture.name=="Chapter"+chapter+"Page1" && right.texture.name=="Chapter"+chapter+"Page2" &&
                    Saved().forbiddenBookOpenWindow==2 && Saved().forbiddenBookChapter==chapter,
                    "Wrong printed pictures or saved spread "+chapter+" at "+stars+" stars.");
                if(chapter==2)
                {
                    var texts=left.GetComponentsInChildren<Text>().Concat(right.GetComponentsInChildren<Text>()).Select(t=>t.text).ToArray();
                    Require(texts.Length==5 && texts[0].TrimEnd()=="Уверен, мы найдем его здесь." && texts[4]=="Отправляемся в путь с рассветом.",
                        "The second chapter did not display its five published speech bubbles.");
                }
            }
            if(checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                yield return VerifySpread(2);
                Require(Saved().forbiddenBookGoldClaimed && Saved().coins==6253 && !Saved().forbiddenBookFirstRewardClaimed,
                    "Cold launch repeated the gold, lost the second spread or collected the other track.");
                frame("secret-book-"+stars+"-chapter2-cold"); yield return new WaitForSecondsRealtime(.25f);
                yield break;
            }
            yield return AwaitButton("MissionRead2");
            Require(ButtonNamed("MissionClaim3") && ButtonNamed("MissionClaim12") && !ButtonNamed("MissionRead3") &&
                GameObject.Find("MissionStars").GetComponent<Text>().text==stars.ToString(),"Boundary mission cover or reward is wrong.");
            var cover=ButtonNamed("MissionRead2").transform.parent.Find("OpenCover2").GetComponent<RawImage>();
            var firstPhase=cover.uvRect;
            yield return new WaitForSecondsRealtime(.3f);
            Require(cover.texture.name=="Cover2Loop" && Mathf.Approximately(cover.uvRect.width,1/16f) &&
                Mathf.Approximately(cover.uvRect.height,1/6f) && cover.uvRect!=firstPhase,"Second cover is missing its moving illustration.");
            int energy=Saved().energy;
            yield return press("MissionClaim12",0,null); yield return null;
            var after=Saved();
            Require(after.forbiddenBookGoldClaimed && after.coins==6253 && after.energy==energy && !after.forbiddenBookFirstRewardClaimed &&
                !ButtonNamed("MissionClaim12") && ButtonNamed("MissionClaim3"),"Gold payment changed the three-star reward or paid an incorrect amount.");
            var other=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            other.ClaimForbiddenBookGold();
            Require(other.Profile.coins==after.coins,"Second claim credited another 3000 gold.");
            yield return press("MissionRead1",0,null); yield return VerifySpread(1);
            if(twelve)
            {
                Require(!ButtonNamed("BookNext") && GameObject.Find("BookNextUnavailable"),
                    "At exactly twelve stars, the second cover opens from the mission while the first spread arrow remains locked.");
                frame("secret-book-12-end-first"); yield return new WaitForSecondsRealtime(.25f);
                yield return press("BookClose",0,null); yield return AwaitButton("MissionRead2");
                yield return press("MissionRead2",0,null); yield return VerifySpread(2);
                Require(!ButtonNamed("BookPrevious") && !ButtonNamed("BookNext"),"Page arrows at the exact boundary should remain locked.");
            }
            else
            {
                yield return AwaitButton("BookNext"); yield return press("BookNext",0,null); yield return VerifySpread(2);
                yield return AwaitButton("BookPrevious"); yield return press("BookPrevious",0,null); yield return VerifySpread(1);
                yield return AwaitButton("BookNext"); yield return press("BookNext",0,null); yield return VerifySpread(2);
            }
            frame("secret-book-"+stars+"-chapter2"); yield return new WaitForSecondsRealtime(.3f);
            Debug.Log("BOOK_BOUNDARY stars="+stars+" spread=2 gold="+Saved().coins);
        }

        void PrepareExpiredBook()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json")))
                throw new InvalidOperationException("Expiry check requires a new isolated verification profile.");
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.sideIntroductionLinesRead=2;
                p.introductoryBattleWon=true;
                p.completedStages.AddRange(new[]{1,2});
                p.RecordStageStars(1,3);
                p.RecordStageStars(2,3);
                p.AddItem(100022,1);
                p.forbiddenBookStartedAt=DateTimeOffset.UtcNow.AddDays(-4).ToUnixTimeSeconds();
                p.forbiddenBookIntroduction=4;
                p.landingMap=LandingMap.Chapter;
                p.energy=27;
            });
        }

        IEnumerator CompleteBookScenario(Func<string,int,Action,IEnumerator> press, Action<string> frame)
        {
            var catalog=StoryBookCatalog.Load();
            var thresholds=new[] {0,12,32,56,80,110,140,170,200,240};
            // The published layouts have 50 speech bubbles in all, distributed unevenly.
            var speechCounts=new[]{5,5,5,5,4,6,3,5,6,6};
            Require(catalog.chapters.Select(c=>c.stars).SequenceEqual(thresholds),"Wrong cover thresholds.");
            foreach (var chapter in catalog.chapters.Skip(1))
            {
                int n=chapter.number, k=chapter.stars;
                Require(!catalog.CanOpen(n,k-1) && catalog.CanOpen(n,k) && catalog.LastChapterForArrows(k)==n-1
                    && catalog.LastChapterForArrows(k+1)==n, "Wrong cover or arrow boundary "+k);
            }
            IEnumerator Read(int number)
            {
                yield return AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                var left=GameObject.Find("BookPage1")?.GetComponent<RawImage>();
                var right=GameObject.Find("BookPage2")?.GetComponent<RawImage>();
                Require(left && right && left.texture.name=="Chapter"+number+"Page1" && right.texture.name=="Chapter"+number+"Page2",
                    "Incorrect illustrations in chapter "+number);
                var speech=left.GetComponentsInChildren<Text>().Concat(right.GetComponentsInChildren<Text>()).ToArray();
                Require(speech.Length==speechCounts[number-1] && speech.All(line=>line.text.Any(c=>c>='А' && c<='я')) &&
                    Saved().forbiddenBookChapter==number,
                    $"Chapter {number} rendered {speech.Length}/{speechCounts[number-1]} speech bubbles, saved {Saved().forbiddenBookChapter}.");
                if (number==3 || number==10) { frame("secret-book-complete-chapter"+number); yield return null; }
            }
            if (checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                yield return Read(10);
                yield return press("BookPrevious",0,null);
                yield return Read(9);
                yield return press("BookClose",0,null);
                yield return AwaitButton("MissionRead10");
                yield return press("MissionClose",0,null);
                Require(Saved().forbiddenBookOpenWindow==0 && Saved().coins==3253 && !Saved().forbiddenBookGoldClaimed,
                    "Exiting after cold launch lost the map or changed the wallet.");
                yield break;
            }
            yield return AwaitButton("MissionRead1");
            Require(ButtonNamed("MissionRead10") && GameObject.Find("MissionStars").GetComponent<Text>().text=="240",
                "All ten covers should be open at the final milestone.");
            yield return press("MissionRead1",0,null);
            yield return Read(1);
            for(int chapter=2;chapter<=9;chapter++)
            {
                yield return press("BookNext",0,null);
                yield return Read(chapter);
            }
            Require(!ButtonNamed("BookNext") && GameObject.Find("BookNextUnavailable"),
                "The last arrow opened before the threshold was exceeded.");
            yield return press("BookClose",0,null);
            yield return AwaitButton("MissionRead10");
            var scroll=ButtonNamed("MissionRead10").GetComponentInParent<ScrollRect>();
            scroll.StopMovement(); scroll.horizontalNormalizedPosition=1;
            Canvas.ForceUpdateCanvases(); yield return null;
            yield return press("MissionRead10",0,null);
            yield return Read(10);
            Require(!ButtonNamed("BookNext") && ButtonNamed("BookPrevious") && Saved().forbiddenBookOpenWindow==2,
                "The final chapter has an incorrect exit or persistence state.");
        }

        IEnumerator SecretMissionScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            void Page(int number)
            {
                Require(Saved().forbiddenBookIntroduction==number,"Wrong saved book page "+number);
                VerifyStoryPresentation(number==2,ExpectedBookIntro[number-1]);
                Require(GameObject.Find("RegionPanel"),"The book conversation must keep the chapter list visible.");
            }
            void Mission()
            {
                Require(ButtonNamed("MissionRead1") && ButtonNamed("MissionClose") && GameObject.Find("RegionPanel"),
                    "The secret mission must open over the chapter map.");
            }
            if (checkMode.EndsWith("-expired",StringComparison.Ordinal))
            {
                yield return AwaitButton("Stage2");
                var state=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                int energy=state.Profile.energy;
                state.ClaimFirstForbiddenBookReward();
                Require(!state.HasBookIntroduction && state.SecretMissionSecondsLeft==0 && state.Profile.energy==energy
                    && !state.Profile.forbiddenBookFirstRewardClaimed && !ButtonNamed("OpenSecretMission")
                    && !ButtonNamed("MissionClaim3") && !ButtonNamed("EpisodeDialogNext"),"Expired book was visible or paid out.");
                frame("secret-book-expired"); yield return new WaitForSecondsRealtime(.3f);
                yield break;
            }

            if (checkMode.EndsWith("-win",StringComparison.Ordinal))
            {
                yield return null;
                var initial=Saved();
                Require(initial.attempt?.stageId==2 && initial.forbiddenBookStartedAt==0 && initial.GetItemCount(100022)==0,
                    "The check must resume the stage-two battle before the book has been awarded.");
                Time.timeScale=2;
                float end=Time.realtimeSinceStartup+100;
                while(!ButtonNamed("Next") && Time.realtimeSinceStartup<end)
                {
                    foreach (int hero in initial.team) if (ButtonNamed("Ultimate"+hero)) Click("Ultimate"+hero);
                    yield return null;
                }
                Time.timeScale=1;
                var result=Saved();
                Require(ButtonNamed("Next") && result.BestStageStars(2)>=1 && !CampaignProgress.Pending(result)
                    && result.GetItemCount(100022)==1 && result.forbiddenBookStartedAt>0,
                    "Stage two did not award the forbidden book.");
                var bookIcon=GameAssets.Load<Texture2D>("BattleArena/ItemIcons/100022");
                var resultWindow=ButtonNamed("Next").transform.parent;
                var trophy=resultWindow.GetComponentsInChildren<RawImage>().Single(image=>
                    image.name.StartsWith("LootIcon",StringComparison.Ordinal) && image.texture==bookIcon);
                int bookIndex=int.Parse(trophy.name.Substring("LootIcon".Length));
                File.WriteAllText(Path.Combine(folder,"secret-book-opened.txt"),result.forbiddenBookStartedAt.ToString());
                frame("secret-book-receipt"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("Loot"+bookIndex,0,null); yield return AwaitButton("DismissTooltip");
                Require(GameObject.Find("ItemName").GetComponent<Text>().text=="Запретная книга","Wrong book on the victory screen.");
                yield return press("DismissTooltip",0,null);
                yield return press("Next",0,null); yield return AwaitButton("EpisodeDialogNext");
                Page(1); frame("secret-book-dialogue-1"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("EpisodeDialogNext",0,()=>Page(2));
                frame("secret-book-dialogue-2"); yield return new WaitForSecondsRealtime(.3f);
                yield break;
            }

            if (checkMode.EndsWith("-read",StringComparison.Ordinal))
            {
                yield return AwaitButton("EpisodeDialogNext");
                Page(2);
                yield return press("EpisodeDialogNext",0,()=>Page(3));
                frame("secret-book-dialogue-3"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("EpisodeDialogNext",0,Mission);
                Mission();
                var earned=Saved();
                Require(earned.forbiddenBookIntroduction==4 && earned.BestStageStars(2)>=1 &&
                    GameObject.Find("MissionStars").GetComponent<Text>().text==(earned.BestStageStars(1)+earned.BestStageStars(2)).ToString(),
                    "The mission star counter must use the stars actually awarded for both fights.");
                frame("secret-mission-track"); yield return new WaitForSecondsRealtime(.3f);
                yield return VerifyMissionTrack(frame);
                yield return press("MissionRead1",0,null); yield return AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                Require(!GameObject.Find("BookOpening"),"The comic was still opening at capture time.");
                var page=GameObject.Find("FirstSpread");
                string[] expected={
                    "Страж ада со своей армией захватывает земли одну за другой. Скоро он доберется и до нас...",
                    "Его не берет простое оружие. Нам нужно Священное Пламя.",
                    "Священное Пламя?! Но где его искать, Архимаг?",
                    "Согласно легендам, Китти, оно в Храме Солнца на вершине горы.",
                    "Священное Пламя здесь! Нам точно нужна помощь кое-кого..."
                };
                Require(page && page.GetComponentsInChildren<Text>().Select(t=>t.text).SequenceEqual(expected)
                    && GameObject.Find("BookPage1").GetComponent<RawImage>().texture && GameObject.Find("BookPage2").GetComponent<RawImage>().texture
                    && !ButtonNamed("BookNextUnavailable"),"The images, five original captions or locked next spread changed.");
                frame("secret-book-reader"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("BookClose",0,null); yield return AwaitButton("MissionClaim3"); Mission();
                int energy=Saved().energy;
                yield return press("MissionClaim3",0,null); yield return null;
                Require(Saved().forbiddenBookFirstRewardClaimed && Saved().energy==energy+30 && Saved().energy>30 &&
                    !ButtonNamed("MissionClaim3"),"Claim must credit thirty energy above the cap exactly once.");
                frame("secret-book-claimed"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("MissionClose",0,null);
                yield return AwaitButton("OpenSecretMission");
            }
            else if (checkMode.EndsWith("-reader-resume",StringComparison.Ordinal))
            {
                yield return AwaitButton("BookClose");
                yield return new WaitForSecondsRealtime(1.9f);
                Require(Saved().forbiddenBookOpenWindow==2 && GameObject.Find("FirstSpread") && !GameObject.Find("BookOpening"),
                    "Cold launch did not restore the open comic.");
                frame("secret-book-reader-cold"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("BookClose",0,null); yield return AwaitButton("MissionRead1");
                yield return press("MissionClose",0,null); yield return AwaitButton("OpenSecretMission");
                Require(Saved().forbiddenBookOpenWindow==0,"Closed mission was still marked open.");
            }
            else
            {
                yield return AwaitButton("OpenSecretMission");
                Require(!ButtonNamed("EpisodeDialogNext") && !ButtonNamed("MissionClose"),"The dismissed mission reopened on cold launch.");
                yield return press("OpenSecretMission",0,null); yield return AwaitButton("MissionRead1");
                int balance=Saved().energy;
                var state=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                state.ClaimFirstForbiddenBookReward();
                Require(state.Profile.energy==balance && !ButtonNamed("MissionClaim3") && state.GetBagItems().All(i=>i.ItemId!=100022),
                    "A duplicate claim paid out or the quest book appeared in the regular bag.");
                yield return press("MissionRead1",0,null); yield return AwaitButton("BookClose");
                Require(Saved().forbiddenBookOpenWindow==2,"Open comic was not checkpointed.");
            }
            var saved=Saved();
            Require(saved.forbiddenBookIntroduction==5 && saved.GetItemCount(100022)==1 && saved.forbiddenBookFirstRewardClaimed &&
                saved.forbiddenBookStartedAt.ToString()==File.ReadAllText(Path.Combine(folder,"secret-book-opened.txt")),
                "Reading, claiming or restarting changed the original book timestamp or gave another book.");
            frame("secret-book-map-"+checkMode.Substring(checkMode.LastIndexOf('-')+1)); yield return new WaitForSecondsRealtime(.3f);
        }
    }
}
#endif
