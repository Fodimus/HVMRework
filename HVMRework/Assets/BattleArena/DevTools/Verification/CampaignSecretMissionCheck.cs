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
    internal sealed class CampaignSecretMissionCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignSecretMissionCheck(CampaignPlayerCheck core) => this.core = core;

        internal IEnumerator WaitForPrintedPages()
        {
            var opening=GameObject.Find("BookOpening")?.GetComponent<IllustrationMotionGraphic>();
            string clip=opening ? opening.ClipName : "settled";
            bool record=opening && Environment.GetCommandLineArgs().Contains("-episode-record-dialogue");
            string prefix=core.checkMode+"-"+core.recordedBookClips+"-"+clip;
            core.recordedBookClips++;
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
                    ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,name+".png"));
                    timings.AppendLine(name+"\t"+age.ToString("F4",System.Globalization.CultureInfo.InvariantCulture));
                    next=age+1f/15;
                }
                yield return null;
            }
            if(record) File.WriteAllText(Path.Combine(core.folder,prefix+".tsv"),timings.ToString());
            CampaignPlayerCheck.Require(!GameObject.Find("BookOpening") && GameObject.Find("BookPage2"),"Book animation did not settle on its printed spread.");
        }

        internal void PrepareBookBoundary(int stars)
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) throw new InvalidOperationException("Use a fresh book boundary profile.");
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                for(int stage=1;stage<=stars/3;stage++){p.completedStages.Add(stage); p.CampaignStageStars.RecordStageStars(stage,3);}
                if (stars%3!=0) { int stage=stars/3+1; p.completedStages.Add(stage); p.CampaignStageStars.RecordStageStars(stage,stars%3); }
                p.AddItem(100022,1); p.forbiddenBookIntroduction=5;
                p.forbiddenBookOpenWindow=1; p.forbiddenBookStartedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.coins=3253; p.energy=27; p.landingMap=LandingMap.Chapter;
            });
        }

        internal IEnumerator RevealBookControl(string name)
        {
            yield return CampaignPlayerCheck.AwaitButton(name);
            var button=CampaignPlayerCheck.ButtonNamed(name);
            var scroll=button.GetComponentInParent<ScrollRect>();
            var rectangle=(RectTransform)button.transform;
            var center=scroll.content.InverseTransformPoint(rectangle.TransformPoint(rectangle.rect.center));
            float offset=scroll.content.rect.width-scroll.viewport.rect.width;
            scroll.StopMovement();
            scroll.horizontalNormalizedPosition=Mathf.Clamp01((center.x-scroll.content.rect.xMin-scroll.viewport.rect.width/2)/offset);
            Canvas.ForceUpdateCanvases();
            yield return null;
            var point=scroll.viewport.InverseTransformPoint(rectangle.TransformPoint(rectangle.rect.center));
            CampaignPlayerCheck.Require(scroll.viewport.rect.Contains(point),"The track could not scroll to "+name);
        }

        internal IEnumerator PartialBookScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            const string prefix="episode-first-map-book-partial";
            int stars=int.Parse(core.checkMode.Substring(prefix.Length));
            int[] thresholds={0,12,32,56,80,110,140,170,200,240};
            int[] art={6,2,3,4,5,1,7,8,9,10};
            int last=thresholds.Count(t=>t<=stars), arrows=1+thresholds.Skip(1).Count(t=>t<stars);
            var book=StoryBookCatalog.Load();
            yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
            foreach(var chapter in book.chapters)
                CampaignPlayerCheck.Require(chapter.art==art[chapter.number-1] && CampaignPlayerCheck.ButtonNamed("MissionRead"+chapter.number)==(chapter.number<=last),
                    "Incorrect cover art or eligibility at "+stars+" stars, chapter "+chapter.number);
            string control="MissionRead"+last;
            yield return RevealBookControl(control);
            frame("visible-cover-"+last+"-at-"+stars);
            yield return null;
            yield return press(control,0,null);
            yield return WaitForPrintedPages();
            CampaignPlayerCheck.Require(GameObject.Find("BookPage1").GetComponent<RawImage>().texture.name=="Chapter"+last+"Page1" &&
                core.Saved().forbiddenBookChapter==last && !CampaignPlayerCheck.ButtonNamed("BookNext"),"Cover opened the wrong chapter.");
            if(last>1 && arrows>1)
            {
                yield return press("BookPrevious",0,null);
                yield return WaitForPrintedPages();
                CampaignPlayerCheck.Require((bool)CampaignPlayerCheck.ButtonNamed("BookNext")== (last<=arrows) && core.Saved().forbiddenBookChapter==last-1,
                    "Next arrow ignored the strict star threshold.");
            }
            yield return press("BookClose",0,null);
            yield return RevealBookControl(control);
            CampaignPlayerCheck.Require(core.Saved().forbiddenBookOpenWindow==1,"Reader did not return to the track.");
        }

        internal IEnumerator BookTrackScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            var catalog=StoryBookCatalog.Load();
            var granted=catalog.rewards.Where(r=>r.CanGrant).ToArray();
            var other=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            int initialPoints=SkillProgressionRules.Load().MaxSkillPoints;
            yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
            if(!core.checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                foreach(var reward in granted)
                {
                    string name="MissionClaim"+reward.stars;
                    yield return RevealBookControl(name);
                    yield return press(name,0,null);
                    if (reward.kind=="chest")
                    {
                        yield return CampaignPlayerCheck.AwaitButton("BookChestDone");
                        CampaignPlayerCheck.Require(GameObject.Find("RaidLoot") && core.Saved().forbiddenBookChests.Find(r=>r.stars==reward.stars)?.count==reward.amount,
                            "The book chest did not open or persist the rolled prizes.");
                        yield return press("BookChestDone",0,null);
                    }
                    yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
                    CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed(name) && core.Saved().PlayerJourneyCampaignMapStory.HasBookReward(reward.stars),"Claim was not persisted at "+reward.stars);
                    other.CampaignMapStoryComponent.ClaimBookReward(reward.stars);
                }
                frame("claimed-free-track");
                yield return new WaitForSecondsRealtime(.25f);
            }
            foreach(var reward in granted) other.CampaignMapStoryComponent.ClaimBookReward(reward.stars);
            var profile=core.Saved();
            var receipts=profile.forbiddenBookChests;
            CampaignPlayerCheck.Require(receipts!=null && receipts.Count==granted.Count(r=>r.kind=="chest") &&
                receipts.All(r=>r.level==1 && r.rewards.Count>0),"Duplicate or incorrect book chest receipts.");
            int potionsFromChests=receipts.SelectMany(r=>r.rewards).Where(r=>r.type==1 && r.itemId==218).Sum(r=>r.amount);
            CampaignPlayerCheck.Require(profile.coins==3253+88000 && profile.energy==27+190 && profile.skillPoints==initialPoints+15 &&
                profile.GetItemCount(218)==17+potionsFromChests && profile.forbiddenBookClaimedMilestones.Distinct().Count()==granted.Length,
                "Wrong totals after collecting and retrying the free track.");
            foreach(var chest in catalog.rewards.Where(r=>!r.CanGrant))
                CampaignPlayerCheck.Require(!profile.PlayerJourneyCampaignMapStory.HasBookReward(chest.stars) && !CampaignPlayerCheck.ButtonNamed("MissionClaim"+chest.stars),"Unknown chest marked as paid.");
        }

        internal IEnumerator BookBoundaryScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            bool twelve=core.checkMode.Contains("boundary12");
            int stars=twelve?12:15;
            IEnumerator VerifySpread(int chapter)
            {
                yield return CampaignPlayerCheck.AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                var left=GameObject.Find("BookPage1")?.GetComponent<RawImage>();
                var right=GameObject.Find("BookPage2")?.GetComponent<RawImage>();
                CampaignPlayerCheck.Require(left && right && left.texture.name=="Chapter"+chapter+"Page1" && right.texture.name=="Chapter"+chapter+"Page2" &&
                    core.Saved().forbiddenBookOpenWindow==2 && core.Saved().forbiddenBookChapter==chapter,
                    "Wrong printed pictures or saved spread "+chapter+" at "+stars+" stars.");
                if(chapter==2)
                {
                    var texts=left.GetComponentsInChildren<Text>().Concat(right.GetComponentsInChildren<Text>()).Select(t=>t.text).ToArray();
                    CampaignPlayerCheck.Require(texts.Length==5 && texts[0].TrimEnd()=="Уверен, мы найдем его здесь." && texts[4]=="Отправляемся в путь с рассветом.",
                        "The second chapter did not display its five published speech bubbles.");
                }
            }
            if(core.checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                yield return VerifySpread(2);
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookGoldClaimed && core.Saved().coins==6253 && !core.Saved().forbiddenBookFirstRewardClaimed,
                    "Cold launch repeated the gold, lost the second spread or collected the other track.");
                frame("secret-book-"+stars+"-chapter2-cold"); yield return new WaitForSecondsRealtime(.25f);
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("MissionRead2");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("MissionClaim3") && CampaignPlayerCheck.ButtonNamed("MissionClaim12") && !CampaignPlayerCheck.ButtonNamed("MissionRead3") &&
                GameObject.Find("MissionStars").GetComponent<Text>().text==stars.ToString(),"Boundary mission cover or reward is wrong.");
            var cover=CampaignPlayerCheck.ButtonNamed("MissionRead2").transform.parent.Find("OpenCover2").GetComponent<RawImage>();
            var firstPhase=cover.uvRect;
            yield return new WaitForSecondsRealtime(.3f);
            CampaignPlayerCheck.Require(cover.texture.name=="Cover2Loop" && Mathf.Approximately(cover.uvRect.width,1/16f) &&
                Mathf.Approximately(cover.uvRect.height,1/6f) && cover.uvRect!=firstPhase,"Second cover is missing its moving illustration.");
            int energy=core.Saved().energy;
            yield return press("MissionClaim12",0,null); yield return null;
            var after=core.Saved();
            CampaignPlayerCheck.Require(after.forbiddenBookGoldClaimed && after.coins==6253 && after.energy==energy && !after.forbiddenBookFirstRewardClaimed &&
                !CampaignPlayerCheck.ButtonNamed("MissionClaim12") && CampaignPlayerCheck.ButtonNamed("MissionClaim3"),"Gold payment changed the three-star reward or paid an incorrect amount.");
            var other=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            other.CampaignMapStoryComponent.ClaimForbiddenBookGold();
            CampaignPlayerCheck.Require(other.Profile.coins==after.coins,"Second claim credited another 3000 gold.");
            yield return press("MissionRead1",0,null); yield return VerifySpread(1);
            if(twelve)
            {
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BookNext") && GameObject.Find("BookNextUnavailable"),
                    "At exactly twelve stars, the second cover opens from the mission while the first spread arrow remains locked.");
                frame("secret-book-12-end-first"); yield return new WaitForSecondsRealtime(.25f);
                yield return press("BookClose",0,null); yield return CampaignPlayerCheck.AwaitButton("MissionRead2");
                yield return press("MissionRead2",0,null); yield return VerifySpread(2);
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BookPrevious") && !CampaignPlayerCheck.ButtonNamed("BookNext"),"Page arrows at the exact boundary should remain locked.");
            }
            else
            {
                yield return CampaignPlayerCheck.AwaitButton("BookNext"); yield return press("BookNext",0,null); yield return VerifySpread(2);
                yield return CampaignPlayerCheck.AwaitButton("BookPrevious"); yield return press("BookPrevious",0,null); yield return VerifySpread(1);
                yield return CampaignPlayerCheck.AwaitButton("BookNext"); yield return press("BookNext",0,null); yield return VerifySpread(2);
            }
            frame("secret-book-"+stars+"-chapter2"); yield return new WaitForSecondsRealtime(.3f);
            Debug.Log("BOOK_BOUNDARY stars="+stars+" spread=2 gold="+core.Saved().coins);
        }

        internal void PrepareExpiredBook()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json")))
                throw new InvalidOperationException("Expiry check requires a new isolated verification profile.");
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.sideIntroductionLinesRead=2;
                p.introductoryBattleWon=true;
                p.completedStages.AddRange(new[]{1,2});
                p.CampaignStageStars.RecordStageStars(1,3);
                p.CampaignStageStars.RecordStageStars(2,3);
                p.AddItem(100022,1);
                p.forbiddenBookStartedAt=DateTimeOffset.UtcNow.AddDays(-4).ToUnixTimeSeconds();
                p.forbiddenBookIntroduction=4;
                p.landingMap=LandingMap.Chapter;
                p.energy=27;
            });
        }

        internal IEnumerator CompleteBookScenario(Func<string,int,Action,IEnumerator> press, Action<string> frame)
        {
            var catalog=StoryBookCatalog.Load();
            var thresholds=new[] {0,12,32,56,80,110,140,170,200,240};
            // The published layouts have 50 speech bubbles in all, distributed unevenly.
            var speechCounts=new[]{5,5,5,5,4,6,3,5,6,6};
            CampaignPlayerCheck.Require(catalog.chapters.Select(c=>c.stars).SequenceEqual(thresholds),"Wrong cover thresholds.");
            foreach (var chapter in catalog.chapters.Skip(1))
            {
                int n=chapter.number, k=chapter.stars;
                CampaignPlayerCheck.Require(!catalog.CanOpen(n,k-1) && catalog.CanOpen(n,k) && catalog.LastChapterForArrows(k)==n-1
                    && catalog.LastChapterForArrows(k+1)==n, "Wrong cover or arrow boundary "+k);
            }
            IEnumerator Read(int number)
            {
                yield return CampaignPlayerCheck.AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                var left=GameObject.Find("BookPage1")?.GetComponent<RawImage>();
                var right=GameObject.Find("BookPage2")?.GetComponent<RawImage>();
                CampaignPlayerCheck.Require(left && right && left.texture.name=="Chapter"+number+"Page1" && right.texture.name=="Chapter"+number+"Page2",
                    "Incorrect illustrations in chapter "+number);
                var speech=left.GetComponentsInChildren<Text>().Concat(right.GetComponentsInChildren<Text>()).ToArray();
                CampaignPlayerCheck.Require(speech.Length==speechCounts[number-1] && speech.All(line=>line.text.Any(c=>c>='А' && c<='я')) &&
                    core.Saved().forbiddenBookChapter==number,
                    $"Chapter {number} rendered {speech.Length}/{speechCounts[number-1]} speech bubbles, saved {core.Saved().forbiddenBookChapter}.");
                if (number==3 || number==10) { frame("secret-book-complete-chapter"+number); yield return null; }
            }
            if (core.checkMode.EndsWith("-cold",StringComparison.Ordinal))
            {
                yield return Read(10);
                yield return press("BookPrevious",0,null);
                yield return Read(9);
                yield return press("BookClose",0,null);
                yield return CampaignPlayerCheck.AwaitButton("MissionRead10");
                yield return press("MissionClose",0,null);
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookOpenWindow==0 && core.Saved().coins==3253 && !core.Saved().forbiddenBookGoldClaimed,
                    "Exiting after cold launch lost the map or changed the wallet.");
                yield break;
            }
            yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("MissionRead10") && GameObject.Find("MissionStars").GetComponent<Text>().text=="240",
                "All ten covers should be open at the final milestone.");
            yield return press("MissionRead1",0,null);
            yield return Read(1);
            for(int chapter=2;chapter<=9;chapter++)
            {
                yield return press("BookNext",0,null);
                yield return Read(chapter);
            }
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BookNext") && GameObject.Find("BookNextUnavailable"),
                "The last arrow opened before the threshold was exceeded.");
            yield return press("BookClose",0,null);
            yield return CampaignPlayerCheck.AwaitButton("MissionRead10");
            var scroll=CampaignPlayerCheck.ButtonNamed("MissionRead10").GetComponentInParent<ScrollRect>();
            scroll.StopMovement(); scroll.horizontalNormalizedPosition=1;
            Canvas.ForceUpdateCanvases(); yield return null;
            yield return press("MissionRead10",0,null);
            yield return Read(10);
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BookNext") && CampaignPlayerCheck.ButtonNamed("BookPrevious") && core.Saved().forbiddenBookOpenWindow==2,
                "The final chapter has an incorrect exit or persistence state.");
        }

        internal IEnumerator SecretMissionScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            void Page(int number)
            {
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookIntroduction==number,"Wrong saved book page "+number);
                CampaignFirstEpisodeCaptureCheck.VerifyStoryPresentation(number==2,CampaignPlayerCheck.ExpectedBookIntro[number-1]);
                CampaignPlayerCheck.Require(GameObject.Find("RegionPanel"),"The book conversation must keep the chapter list visible.");
            }
            void Mission()
            {
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("MissionRead1") && CampaignPlayerCheck.ButtonNamed("MissionClose") && GameObject.Find("RegionPanel"),
                    "The secret mission must open over the chapter map.");
            }
            if (core.checkMode.EndsWith("-expired",StringComparison.Ordinal))
            {
                yield return CampaignPlayerCheck.AwaitButton("Stage2");
                var state=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                int energy=state.Profile.energy;
                state.CampaignMapStoryComponent.ClaimFirstForbiddenBookReward();
                CampaignPlayerCheck.Require(!state.CampaignMapStoryComponent.HasBookIntroduction && state.CampaignMapStoryComponent.SecretMissionSecondsLeft==0 && state.Profile.energy==energy
                    && !state.Profile.forbiddenBookFirstRewardClaimed && !CampaignPlayerCheck.ButtonNamed("OpenSecretMission")
                    && !CampaignPlayerCheck.ButtonNamed("MissionClaim3") && !CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"),"Expired book was visible or paid out.");
                frame("secret-book-expired"); yield return new WaitForSecondsRealtime(.3f);
                yield break;
            }

            if (core.checkMode.EndsWith("-win",StringComparison.Ordinal))
            {
                yield return null;
                var initial=core.Saved();
                CampaignPlayerCheck.Require(initial.attempt?.stageId==2 && initial.forbiddenBookStartedAt==0 && initial.GetItemCount(100022)==0,
                    "The check must resume the stage-two battle before the book has been awarded.");
                Time.timeScale=2;
                float end=Time.realtimeSinceStartup+100;
                while(!CampaignPlayerCheck.ButtonNamed("Next") && Time.realtimeSinceStartup<end)
                {
                    foreach (int hero in initial.team) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+hero)) CampaignPlayerCheck.Click("Ultimate"+hero);
                    yield return null;
                }
                Time.timeScale=1;
                var result=core.Saved();
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Next") && result.CampaignStageStars.BestStageStars(2)>=1 && !CampaignProgress.Pending(result)
                    && result.GetItemCount(100022)==1 && result.forbiddenBookStartedAt>0,
                    "Stage two did not award the forbidden book.");
                var bookIcon=GameAssets.Load<Texture2D>("BattleArena/ItemIcons/100022");
                var resultWindow=CampaignPlayerCheck.ButtonNamed("Next").transform.parent;
                var trophy=resultWindow.GetComponentsInChildren<RawImage>().Single(image=>
                    image.name.StartsWith("LootIcon",StringComparison.Ordinal) && image.texture==bookIcon);
                int bookIndex=int.Parse(trophy.name.Substring("LootIcon".Length));
                File.WriteAllText(Path.Combine(core.folder,"secret-book-opened.txt"),result.forbiddenBookStartedAt.ToString());
                frame("secret-book-receipt"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("Loot"+bookIndex,0,null); yield return CampaignPlayerCheck.AwaitButton("DismissTooltip");
                CampaignPlayerCheck.Require(GameObject.Find("ItemName").GetComponent<Text>().text=="Запретная книга","Wrong book on the victory screen.");
                yield return press("DismissTooltip",0,null);
                yield return press("Next",0,null); yield return CampaignPlayerCheck.AwaitButton("EpisodeDialogNext");
                Page(1); frame("secret-book-dialogue-1"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("EpisodeDialogNext",0,()=>Page(2));
                frame("secret-book-dialogue-2"); yield return new WaitForSecondsRealtime(.3f);
                yield break;
            }

            if (core.checkMode.EndsWith("-read",StringComparison.Ordinal))
            {
                yield return CampaignPlayerCheck.AwaitButton("EpisodeDialogNext");
                Page(2);
                yield return press("EpisodeDialogNext",0,()=>Page(3));
                frame("secret-book-dialogue-3"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("EpisodeDialogNext",0,Mission);
                Mission();
                var earned=core.Saved();
                CampaignPlayerCheck.Require(earned.forbiddenBookIntroduction==4 && earned.CampaignStageStars.BestStageStars(2)>=1 &&
                    GameObject.Find("MissionStars").GetComponent<Text>().text==(earned.CampaignStageStars.BestStageStars(1)+earned.CampaignStageStars.BestStageStars(2)).ToString(),
                    "The mission star counter must use the stars actually awarded for both fights.");
                frame("secret-mission-track"); yield return new WaitForSecondsRealtime(.3f);
                yield return core.CampaignFirstEpisodeCaptureCheck.VerifyMissionTrack(frame);
                yield return press("MissionRead1",0,null); yield return CampaignPlayerCheck.AwaitButton("BookClose");
                yield return WaitForPrintedPages();
                CampaignPlayerCheck.Require(!GameObject.Find("BookOpening"),"The comic was still opening at capture time.");
                var page=GameObject.Find("FirstSpread");
                string[] expected={
                    "Страж ада со своей армией захватывает земли одну за другой. Скоро он доберется и до нас...",
                    "Его не берет простое оружие. Нам нужно Священное Пламя.",
                    "Священное Пламя?! Но где его искать, Архимаг?",
                    "Согласно легендам, Китти, оно в Храме Солнца на вершине горы.",
                    "Священное Пламя здесь! Нам точно нужна помощь кое-кого..."
                };
                CampaignPlayerCheck.Require(page && page.GetComponentsInChildren<Text>().Select(t=>t.text).SequenceEqual(expected)
                    && GameObject.Find("BookPage1").GetComponent<RawImage>().texture && GameObject.Find("BookPage2").GetComponent<RawImage>().texture
                    && !CampaignPlayerCheck.ButtonNamed("BookNextUnavailable"),"The images, five original captions or locked next spread changed.");
                frame("secret-book-reader"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("BookClose",0,null); yield return CampaignPlayerCheck.AwaitButton("MissionClaim3"); Mission();
                int energy=core.Saved().energy;
                yield return press("MissionClaim3",0,null); yield return null;
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookFirstRewardClaimed && core.Saved().energy==energy+30 && core.Saved().energy>30 &&
                    !CampaignPlayerCheck.ButtonNamed("MissionClaim3"),"Claim must credit thirty energy above the cap exactly once.");
                frame("secret-book-claimed"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("MissionClose",0,null);
                yield return CampaignPlayerCheck.AwaitButton("OpenSecretMission");
            }
            else if (core.checkMode.EndsWith("-reader-resume",StringComparison.Ordinal))
            {
                yield return CampaignPlayerCheck.AwaitButton("BookClose");
                yield return new WaitForSecondsRealtime(1.9f);
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookOpenWindow==2 && GameObject.Find("FirstSpread") && !GameObject.Find("BookOpening"),
                    "Cold launch did not restore the open comic.");
                frame("secret-book-reader-cold"); yield return new WaitForSecondsRealtime(.3f);
                yield return press("BookClose",0,null); yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
                yield return press("MissionClose",0,null); yield return CampaignPlayerCheck.AwaitButton("OpenSecretMission");
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookOpenWindow==0,"Closed mission was still marked open.");
            }
            else
            {
                yield return CampaignPlayerCheck.AwaitButton("OpenSecretMission");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext") && !CampaignPlayerCheck.ButtonNamed("MissionClose"),"The dismissed mission reopened on cold launch.");
                yield return press("OpenSecretMission",0,null); yield return CampaignPlayerCheck.AwaitButton("MissionRead1");
                int balance=core.Saved().energy;
                var state=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                state.CampaignMapStoryComponent.ClaimFirstForbiddenBookReward();
                CampaignPlayerCheck.Require(state.Profile.energy==balance && !CampaignPlayerCheck.ButtonNamed("MissionClaim3") && state.BagSales.GetBagItems().All(i=>i.ItemId!=100022),
                    "A duplicate claim paid out or the quest book appeared in the regular bag.");
                yield return press("MissionRead1",0,null); yield return CampaignPlayerCheck.AwaitButton("BookClose");
                CampaignPlayerCheck.Require(core.Saved().forbiddenBookOpenWindow==2,"Open comic was not checkpointed.");
            }
            var saved=core.Saved();
            CampaignPlayerCheck.Require(saved.forbiddenBookIntroduction==5 && saved.GetItemCount(100022)==1 && saved.forbiddenBookFirstRewardClaimed &&
                saved.forbiddenBookStartedAt.ToString()==File.ReadAllText(Path.Combine(core.folder,"secret-book-opened.txt")),
                "Reading, claiming or restarting changed the original book timestamp or gave another book.");
            frame("secret-book-map-"+core.checkMode.Substring(core.checkMode.LastIndexOf('-')+1)); yield return new WaitForSecondsRealtime(.3f);
        }
    }
}
#endif
