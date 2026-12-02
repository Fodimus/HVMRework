#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.EventSystems;
using BattleArena.Ports;

namespace BattleArena.Verification
{
    internal sealed class CampaignFirstEpisodeCaptureCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignFirstEpisodeCaptureCheck(CampaignPlayerCheck core) => this.core = core;

        internal string EpisodeWallet(PlayerJourney p)
        {
            return string.Join("\t",new[]{p.coins.ToString(),p.energy.ToString(),p.teamExperience.ToString(),
                p.introductoryBattleWon.ToString(),string.Join(",",CampaignPlayerCheck.EpisodeRewardItems.Select(p.GetItemCount)),
                string.Join(",",p.completedStages),string.Join(",",p.threeStarStages),
                string.Join(",",new[]{2,45,1}.Select(id=>p.Hero(id)?.level??0))});
        }

        internal 
        static string DialogueText(int page) => page==1
            ? "Вы зашли на нашу территорию. Прощайтесь с жизнью!"
            : "Используйте все способности! В атаку!";

        internal 
        static (RawImage thunder,RawImage lord) VerifyStoryPresentation(bool boss,string line)
        {
            var panel=GameObject.Find("EpisodeDialogue");
            CampaignPlayerCheck.Require(panel && CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"),"The dialogue panel or advance control is missing.");
            var labels=panel.GetComponentsInChildren<Text>();
            var speaker=labels.Single(t=>t.name=="Speaker");
            CampaignPlayerCheck.Require(speaker.text==(boss?"Черный лорд":"Гром") && labels.Single(t=>t.name=="Line").text==line &&
                labels.Single(t=>t.name=="ContinueHint").text=="Нажмите для продолжения...",
                "Wrong speaker, dialogue line, or continuation prompt. Expected: "+line);
            Color title=speaker.color;
            CampaignPlayerCheck.Require(boss ? title.r>title.g*2 && title.r>title.b*2 : title.r>title.g && title.g>title.b*1.6f,
                "Expected a red title for the Dark Lord and a gold title for Thunder.");

            var portraits=panel.GetComponentsInChildren<RawImage>();
            RawImage Portrait(int id)
            {
                var image=portraits.Single(p=>p.name=="Speaker"+id);
                var texture=GameAssets.Load<Texture2D>("BattleArena/Presentation/EpisodeBattle/Speaker"+id+"Loop");
                CampaignPlayerCheck.Require(image.isActiveAndEnabled && texture && image.texture==texture,"Missing original speaker portrait "+id);
                return image;
            }
            bool IsShaded(RawImage image) => image.material && image.material.HasProperty("_Strength") &&
                image.material.GetFloat("_Strength")>.8f;
            var thunder=Portrait(1);
            var lord=Portrait(19);
            CampaignPlayerCheck.Require(Mathf.Approximately(thunder.uvRect.width,.2f) && Mathf.Approximately(lord.uvRect.width,-.2f) &&
                Mathf.Approximately(thunder.uvRect.height,1f/9) && Mathf.Approximately(lord.uvRect.height,.1f) &&
                IsShaded(thunder)==boss && IsShaded(lord)!=boss,
                "The portraits must face each other, with only the speaking portrait in colour.");
            return (thunder,lord);
        }

        internal 
        static (RawImage thunder,RawImage lord) VerifyEpisodeDialogue(BattleSession battle,int page)
        {
            CampaignPlayerCheck.Require(battle.WaveNumber==3 && !GameObject.Find("Ultimates"),
                "Boss dialogue requires the third wave and hidden command portraits.");
            bool boss=page==1;
            var portraits=VerifyStoryPresentation(boss,DialogueText(page));
            var team=boss?battle.Enemies:battle.Heroes;
            int index=team.ToList().FindIndex(f=>f.UnitId==(boss?19:1));
            var bubble=GameObject.Find("SpeechBubble");
            var plate=GameObject.Find((boss?"EnemyStatus":"AllyStatus")+index);
            CampaignPlayerCheck.Require(index>=0 && bubble && plate && bubble.transform.IsChildOf(plate.transform),
                "Dialogue indicator must point to the speaking fighter on the field.");
            return portraits;
        }

        internal void VerifyMapIntroduction(int read)
        {
            bool boss=read==0;
            string expected=boss?"Никогда не видел, чтобы кто-нибудь так сражался! Пора выбирать, на чьей ты стороне!":"Приготовься узнать это!";
            VerifyStoryPresentation(boss,expected);
            Canvas.ForceUpdateCanvases();
            var panel=GameObject.Find("EpisodeDialogue");
            var labels=panel.GetComponentsInChildren<Text>();
            var line=labels.Single(t=>t.name=="Line");
            var hint=labels.Single(t=>t.name=="ContinueHint");
            var rendered=line.cachedTextGenerator;
            CampaignPlayerCheck.Require(rendered.characterCountVisible>=expected.Count(c=>!char.IsWhiteSpace(c)),
                "The map introduction only generated part of its caption.");
            // Unity can include quads for spaces and line breaks. Removing the final visible
            // character at the actual fitted font size must remove exactly one drawn glyph.
            int Glyphs(TextGenerator generator)
            {
                var vertices=generator.verts;
                int count=0;
                for(int i=0;i+3<vertices.Count;i+=4)
                    if((vertices[i].position-vertices[i+2].position).sqrMagnitude>.001f) count++;
                return count;
            }
            var settings=line.GetGenerationSettings(line.rectTransform.rect.size);
            if(settings.resizeTextForBestFit) settings.fontSize=rendered.fontSizeUsedForBestFit;
            settings.resizeTextForBestFit=false;
            using(var shortened=new TextGenerator())
            {
                shortened.Populate(expected.Substring(0,expected.Length-1),settings);
                CampaignPlayerCheck.Require(Glyphs(rendered)==Glyphs(shortened)+1,"The final punctuation is missing from the rendered caption.");
            }
            Rect GlyphBounds(Text label)
            {
                var vertices=label.cachedTextGenerator.verts;
                var min=new Vector2(float.MaxValue,float.MaxValue);
                var max=new Vector2(float.MinValue,float.MinValue);
                var canvas=label.canvas.rootCanvas;
                var camera=canvas.renderMode==RenderMode.ScreenSpaceOverlay?null:canvas.worldCamera;
                for(int i=0;i+3<vertices.Count;i+=4)
                {
                    if((vertices[i].position-vertices[i+2].position).sqrMagnitude<.001f) continue;
                    for(int j=i;j<i+4;j++)
                    {
                        var point=RectTransformUtility.WorldToScreenPoint(camera,
                            label.rectTransform.TransformPoint(vertices[j].position/label.pixelsPerUnit));
                        min=Vector2.Min(min,point); max=Vector2.Max(max,point);
                    }
                }
                return Rect.MinMaxRect(min.x,min.y,max.x,max.y);
            }
            var box=GlyphBounds(line);
            var hintBox=GlyphBounds(hint);
            CampaignPlayerCheck.Require(box.width>0 && hintBox.height>0 && box.xMin>=-1 && box.xMax<=Screen.width+1 &&
                box.yMin>=hintBox.yMax-1 && box.yMax<=Screen.height+1 && hintBox.yMin>=-1,
                "Dialogue overlaps the hint or viewport at "+Screen.width+"x"+Screen.height+" line="+box+" hint="+hintBox);
            CampaignPlayerCheck.Require(core.Saved().sideIntroductionLinesRead==read && !GameObject.Find("SpeechBubble"),
                "Wrong map dialogue checkpoint or an unexpected combat indicator.");
        }

        internal void VerifyMapIntroductionSettled()
        {
            var p=core.Saved();
            CampaignPlayerCheck.Require(p.sideIntroductionLinesRead==2 && p.landingMap==LandingMap.Chapter && p.mapChapter==1 &&
                p.mapDifficulty==1 && CampaignPlayerCheck.ButtonNamed("Stage2") && !GameObject.Find("EpisodeDialogue") &&
                !CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"),"The completed conversation must leave the first chapter open.");
            Canvas.ForceUpdateCanvases();
            var region=GameObject.Find("RegionPanel")?.GetComponent<RectTransform>();
            CampaignPlayerCheck.Require(region,"The chapter region list did not return after the conversation.");
            var row=(RectTransform)CampaignPlayerCheck.ButtonNamed("Stage2").transform;
            var scroll=row.GetComponentInParent<ScrollRect>();
            var canvas=region.GetComponentInParent<Canvas>().rootCanvas;
            var camera=canvas.renderMode==RenderMode.ScreenSpaceOverlay?null:canvas.worldCamera;
            var corners=new Vector3[4]; region.GetWorldCorners(corners);
            var screenRect=Rect.MinMaxRect(-1,-1,Screen.width+1,Screen.height+1);
            var rowCenter=RectTransformUtility.WorldToScreenPoint(camera,row.TransformPoint(row.rect.center));
            CampaignPlayerCheck.Require(corners.All(c=>screenRect.Contains(RectTransformUtility.WorldToScreenPoint(camera,c))) && scroll &&
                RectTransformUtility.RectangleContainsScreenPoint(scroll.viewport,rowCenter,camera),
                "The chapter region panel or stage-two row was clipped at "+Screen.width+"x"+Screen.height);
        }

        internal IEnumerator VerifyMissionTrack(Action<string> frame)
        {
            var mission=GameObject.Find("SecretMission");
            var track=GameObject.Find("MissionTrack").GetComponent<ScrollRect>();
            var cover=track.content.Find("ChapterCover1/OpenCover").GetComponent<RawImage>();
            var counter=mission.GetComponentsInChildren<Text>().Single(t=>t.name=="MissionStars");
            var saved=core.Saved();
            CampaignPlayerCheck.Require(counter.text==(saved.CampaignStageStars.BestStageStars(1)+saved.CampaignStageStars.BestStageStars(2)).ToString() &&
                track.horizontal && !track.vertical && track.content.rect.width>5*track.viewport.rect.width &&
                CampaignPlayerCheck.ButtonNamed("MissionClaim3") && !CampaignPlayerCheck.ButtonNamed("MissionClaim12") && cover.texture.name=="CoverLoop",
                "Wrong fresh-account star count, available claim, or animated story cover.");
            var phases=new HashSet<Rect>();
            float until=Time.realtimeSinceStartup+.6f;
            while(Time.realtimeSinceStartup<until){phases.Add(cover.uvRect); yield return null;}
            CampaignPlayerCheck.Require(phases.Count>1,"The live story cover did not animate while the event was open.");
            float initial=track.horizontalNormalizedPosition;
            var canvas=track.GetComponentInParent<Canvas>().rootCanvas;
            var camera=canvas.renderMode==RenderMode.ScreenSpaceOverlay?null:canvas.worldCamera;
            var pointer=new PointerEventData(EventSystem.current){
                position=RectTransformUtility.WorldToScreenPoint(camera,track.viewport.TransformPoint(track.viewport.rect.center)),
                scrollDelta=new Vector2(-90,0)
            };
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(pointer,hits);
            var handler=hits.Count==0?null:ExecuteEvents.GetEventHandler<IScrollHandler>(hits[0].gameObject);
            CampaignPlayerCheck.Require(handler==track.gameObject,"The event viewport did not receive the player's horizontal scroll.");
            ExecuteEvents.Execute(handler,pointer,ExecuteEvents.scrollHandler);
            yield return null;
            var end=track.content.Find("Milestone240/Counter") as RectTransform;
            CampaignPlayerCheck.Require(end && track.horizontalNormalizedPosition>.99f &&
                RectTransformUtility.RectangleContainsScreenPoint(track.viewport,
                    RectTransformUtility.WorldToScreenPoint(camera,end.TransformPoint(end.rect.center)),camera),
                "The last confirmed reward tier was unreachable by scrolling.");
            frame("secret-book-track-240"); yield return new WaitForSecondsRealtime(.2f);
            track.StopMovement(); track.horizontalNormalizedPosition=initial; yield return null;
        }

        internal IEnumerator MapIntroductionScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            string wallet=Path.Combine(core.folder,"map-story-wallet.tsv");
            if(core.checkMode=="episode-first-map-story")
            {
                yield return CampaignPlayerCheck.AwaitButton("EpisodeHeroes");
                var before=core.Saved();
                CampaignPlayerCheck.Require(before.introductoryBattleWon && before.GetItemCount(102)>0 && before.sideIntroductionLinesRead==0,
                    "The map check starts at the first victory equipment prompt.");
                yield return press("EpisodeHeroes",0,null); yield return CampaignPlayerCheck.AwaitButton("Equip0");
                yield return press("Equip0",0,null); yield return null;
                var equipped=core.Saved();
                CampaignPlayerCheck.Require(equipped.Hero(1).equipment.Contains(102) && equipped.GetItemCount(102)==before.GetItemCount(102)-1,
                    "Equipping Thunder did not consume his starter rune.");
                File.WriteAllText(wallet,EpisodeWallet(equipped));
                yield return press("Back",0,null); yield return CampaignPlayerCheck.AwaitButton("EpisodeDialogNext");
                VerifyMapIntroduction(0); frame("map-story-1"); yield return new WaitForSecondsRealtime(.25f);
                yield return press("EpisodeDialogNext",0,()=>VerifyMapIntroduction(1));
                frame("map-story-2");
            }
            else if(core.checkMode=="episode-first-map-resume")
            {
                yield return CampaignPlayerCheck.AwaitButton("EpisodeDialogNext");
                VerifyMapIntroduction(1); frame("map-story-cold-2"); yield return new WaitForSecondsRealtime(.25f);
                yield return press("EpisodeDialogNext",0,VerifyMapIntroductionSettled);
                frame("map-story-chapter");
            }
            else
            {
                yield return CampaignPlayerCheck.AwaitButton("Stage2");
                VerifyMapIntroductionSettled(); frame("map-story-cold-chapter");
            }
            yield return new WaitForSecondsRealtime(.4f);
            CampaignPlayerCheck.Require(File.ReadAllText(wallet)==EpisodeWallet(core.Saved()),"Reading the conversation changed the first victory award.");
            Debug.Log("MAP_INTRODUCTION "+core.checkMode+" read="+core.Saved().sideIntroductionLinesRead);
        }

        internal IEnumerator SecondStageEntryScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            yield return CampaignPlayerCheck.AwaitButton("Stage2");
            VerifyMapIntroductionSettled();
            var initial=core.Saved();
            CampaignPlayerCheck.Require(!CampaignProgress.Pending(initial) && !initial.completedStages.Contains(2),"Stage two was already played.");
            var heroes=new[]{2,45,1};
            void CheckCard()
            {
                var card=CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad").transform.parent;
                var region=GameObject.Find("RegionPanel");
                CampaignPlayerCheck.Require(region,"The chapter list disappeared beneath the second episode card.");
                var frame=region.transform.Find("RegionWindow").GetComponent<RawImage>();
                var controls=region.GetComponentsInChildren<Button>();
                var stageButton=controls.Single(b=>b.name=="Stage2");
                Canvas.ForceUpdateCanvases();
                CampaignPlayerCheck.Require(frame.isActiveAndEnabled && frame.texture && frame.canvasRenderer.GetInheritedAlpha()>.01f &&
                    controls.All(b=>!b.IsInteractable()),"The background chapter must be visible with all buttons blocked.");
                var rect=(RectTransform)stageButton.transform;
                var pointer=new PointerEventData(EventSystem.current) {
                    position=RectTransformUtility.WorldToScreenPoint(null,rect.TransformPoint(rect.rect.center)) };
                var hits=new List<RaycastResult>();
                EventSystem.current.RaycastAll(pointer,hits);
                CampaignPlayerCheck.Require(hits.Count>0 && hits.All(hit=>!hit.gameObject.transform.IsChildOf(region.transform)),
                    "Pointer input reached the chapter beneath the second episode card.");
                string Label(string name) => card.GetComponentsInChildren<Text>().Single(t=>t.name==name).text;
                var portraits=card.GetComponentsInChildren<RawImage>().Where(t=>t.name.StartsWith("Portrait",StringComparison.Ordinal))
                    .OrderBy(t=>t.rectTransform.position.x).ToArray();
                CampaignPlayerCheck.Require(Label("Heading")=="Эпизод 2: Вход в рощу" && Label("Chapter")=="Безмятежная долина" &&
                    Label("Difficulty")=="Норма" && Label("Cost")=="3" &&
                    portraits.Select(t=>t.name).SequenceEqual(new[]{"Portrait112","Portrait104","Portrait18"}) &&
                    portraits.All(t=>t.texture) && !CampaignPlayerCheck.ButtonNamed("StageAutoBattle") && !card.Find("TutorialHand"),
                    "The second stage needs its own name, entry price, three opponents, and locked autobattle.");
                var icons=card.GetComponentsInChildren<RawImage>().Where(t=>t.name.StartsWith("LootIcon",StringComparison.Ordinal)).ToArray();
                CampaignPlayerCheck.Require(icons.Length==2 && icons.All(t=>t.texture) && icons[0].texture!=icons[1].texture &&
                    CampaignPlayerCheck.ButtonNamed("Loot0") && CampaignPlayerCheck.ButtonNamed("Loot1"),"The two distinct stage-two trophies must be interactive.");
            }
            void CheckSquad()
            {
                var squad=CampaignPlayerCheck.ButtonNamed("StartBattle").transform.parent;
                CampaignPlayerCheck.Require(squad.Find("Heading").GetComponent<Text>().text=="Настройте отряд" && !squad.Find("TutorialHand") &&
                    CampaignShortSquadCheck.SquadPowerText()=="350 (31%)" &&
                    heroes.All(id=>CampaignPlayerCheck.ButtonNamed("Hero"+id) && CampaignPlayerCheck.ButtonNamed("RemoveHero"+id)) &&
                    heroes.All(id=>squad.GetComponentsInChildren<RawImage>().Any(p=>p.name=="Portrait"+id && p.texture)),
                    "The squad did not show the actual three selected heroes and their portraits.");
            }
            var changed=core.Saved();
            string ComputedGrovePower(PlayerJourney player)
            {
                var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
                CampaignCatalog.Load().TryGetTeamLevel(player.teamLevel,out var teamLevel);
                return CampaignSquadMemberRating.Caption(heroes.Select(id=>
                    game.CampaignFirstEpisode.CampaignHeroRating(player.Hero(id),player.teamLevel,teamLevel.MaxHeroLevel)));
            }
            string basePower=ComputedGrovePower(changed);
            CampaignPlayerCheck.Require(CampaignSquadObservations.Read(2,changed,heroes)=="350 (31%)","The measured grove fixture was not recognized");
            changed.Hero(1).trainedSkills.Add(new LearnedSkill{skillId=10,level=2});
            CampaignPlayerCheck.Require(CampaignSquadObservations.Read(2,changed,heroes)==null && ComputedGrovePower(changed)!=basePower,
                "A trained hero kept the untrained grove power caption.");
            changed=core.Saved(); changed.Hero(45).equipment=new[]{101};
            CampaignPlayerCheck.Require(CampaignSquadObservations.Read(2,changed,heroes)==null && ComputedGrovePower(changed)!=basePower,
                "Additional equipment kept the starter grove power caption.");
            changed=core.Saved(); changed.Hero(2).level++;
            CampaignPlayerCheck.Require(CampaignSquadObservations.Read(2,changed,heroes)==null && ComputedGrovePower(changed)!=basePower,
                "A level upgrade kept the starter grove power caption.");
            yield return press("Stage2",0,null); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            CheckCard(); frame("stage2-card"); yield return new WaitForSecondsRealtime(.2f);
            string[] loot={"Отравленный коготь","Книга жизни"};
            for(int i=0;i<loot.Length;i++)
            {
                yield return press("Loot"+i,0,null); yield return CampaignPlayerCheck.AwaitButton("DismissTooltip");
                CampaignPlayerCheck.Require(GameObject.Find("LootDetails").transform.Find("ItemName").GetComponent<Text>().text==loot[i],
                    "Wrong stage-two trophy tooltip at position "+i);
                yield return press("DismissTooltip",0,null); yield return null;
            }
            yield return press("EpisodeSelectSquad",0,null); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            CheckSquad(); frame("stage2-squad"); yield return new WaitForSecondsRealtime(.2f);
            yield return press("RemoveHero45",0,null); yield return null;
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RemoveHero45") && CampaignPlayerCheck.ButtonNamed("Hero45") &&
                CampaignShortSquadCheck.SquadPowerText()!="350 (31%)",
                "Removing the Priestess must recalculate the stage-two squad power.");
            yield return press("StartBattle",0,null); yield return CampaignPlayerCheck.AwaitButton("CancelShortSquad");
            yield return press("CancelShortSquad",0,null); yield return CampaignPlayerCheck.AwaitButton("Hero45");
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RemoveHero45") && core.Saved().energy==initial.energy && !CampaignProgress.Pending(core.Saved()),
                "Cancelling entry with two of the three heroes changed the team or spent energy.");
            yield return press("Hero45",0,null); yield return null; CheckSquad();
            yield return press("Back",0,null); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad"); CheckCard();
            yield return press("Close",0,null); yield return CampaignPlayerCheck.AwaitButton("Stage2");
            yield return press("Stage2",0,null); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            yield return press("EpisodeSelectSquad",0,null); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CheckSquad();
            CampaignPlayerCheck.Require(core.Saved().energy==initial.energy && !CampaignProgress.Pending(core.Saved()),"Preview consumed energy before battle start.");
            yield return press("StartBattle",0,null); yield return null;
            var attempt=core.Saved().attempt;
            CampaignPlayerCheck.Require(attempt!=null && attempt.stageId==2 && attempt.Kind==StageAttemptKind.Campaign && attempt.energyPaid==3 &&
                attempt.team.OrderBy(id=>id).SequenceEqual(heroes.OrderBy(id=>id)) && core.Saved().energy==initial.energy-3 &&
                GameObject.Find("Battlefield") && GameObject.Find("Ultimates") && !GameObject.Find("EpisodeDialogue"),
                "Starting the second stage did not open the normal battle with three heroes and a single three-energy charge.");
            frame("stage2-battle"); yield return new WaitForSecondsRealtime(.4f);
            Debug.Log("SECOND_STAGE_ENTRY heroes="+string.Join(",",attempt.team)+" energyPaid="+attempt.energyPaid);
        }

        internal 
        static void VerifyPauseEnergy(BattleSession battle)
        {
            var modal=GameObject.Find("EpisodePauseWindow");
            CampaignPlayerCheck.Require(modal,"The battle pause window did not open.");
            var parts=modal.GetComponentsInChildren<RectTransform>();
            var fills=parts.Where(t=>t.name=="Energy").OrderBy(t=>t.position.x).ToArray();
            var tracks=parts.Where(t=>t.name=="BarBack").OrderBy(t=>t.position.x).ToArray();
            var party=battle.Heroes.Where(h=>!h.IsSummon).OrderBy(h=>h.UnitId==2?0:h.UnitId==45?1:2).ToArray();
            CampaignPlayerCheck.Require(fills.Length==party.Length && tracks.Length==party.Length,"Missing energy meters on the pause portraits.");
            for(int i=0;i<party.Length;i++)
            {
                float displayed=fills[i].rect.width/tracks[i].rect.width;
                float actual=party[i].MaxEnergy>0?(float)(party[i].Energy/party[i].MaxEnergy):0;
                // The coloured strip is inset inside the frame on both ends.
                CampaignPlayerCheck.Require(Mathf.Abs(displayed-actual)<.07f,"Pause meter does not match MP for hero "+party[i].UnitId);
            }
        }

        internal IEnumerator FirstEpisodeCaptureScenario()
        {
            Directory.CreateDirectory(core.folder);
            UnityEngine.Rendering.Watermark.showDeveloperWatermark=false;
            if (core.checkMode=="episode-first-restore")
            {
                yield return CampaignPlayerCheck.AwaitButton("EpisodeHeroes");
                var again=core.Saved();
                CampaignPlayerCheck.Require(File.ReadAllText(Path.Combine(core.folder,"first-episode-wallet.tsv"))==EpisodeWallet(again) &&
                    !CampaignProgress.Pending(again) && again.introductoryBattleWon && again.completedStages.Contains(1) &&
                    CampaignPlayerCheck.ButtonNamed("EpisodeHeroes") && !CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext") && !CampaignPlayerCheck.ButtonNamed("Next"),
                    "Cold launch repeated the victory or lost the equipment prompt or changed its award.");
                ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,"episode-cold.png"));
                yield return new WaitForSecondsRealtime(.6f);
                Debug.Log("FIRST_EPISODE_COLD "+EpisodeWallet(again));
                yield break;
            }

            var args=Environment.GetCommandLineArgs();
            // An optional handshake lets a recorder attach to this precise standalone
            // window before the first action. A normal unattended check starts immediately.
            if (args.Contains("-episode-wait-for-video"))
            {
                File.WriteAllText(Path.Combine(core.folder,"episode-window-ready"),System.Diagnostics.Process.GetCurrentProcess().Id.ToString());
                float limit=Time.realtimeSinceStartup+60;
                while (!File.Exists(Path.Combine(core.folder,"episode-video-ready")) && Time.realtimeSinceStartup<limit) yield return null;
                CampaignPlayerCheck.Require(File.Exists(Path.Combine(core.folder,"episode-video-ready")),"Window recorder did not start.");
            }
            var watch=System.Diagnostics.Stopwatch.StartNew();
            var trace=new List<string>{"wall_seconds\tcombat_tick\twave\tevent\tdetail"};
            bool mapScenario=core.checkMode.StartsWith("episode-first-map-",StringComparison.Ordinal);
            string eventFile=mapScenario?core.checkMode+"-events.tsv":"first-episode-events.tsv";
            BattleSession battle=null;
            void Mark(string kind,string detail="")
            {
                trace.Add(string.Join("\t",watch.Elapsed.TotalSeconds.ToString("F3",CultureInfo.InvariantCulture),
                    battle?.ArenaBattle.CurrentTick.ToString()??"",battle?.WaveNumber.ToString()??"",kind,detail));
                File.WriteAllLines(Path.Combine(core.folder,eventFile),trace);
            }
            IEnumerator Press(string name,int dialoguePage=0,Action verifyMapDown=null)
            {
                var button=CampaignPlayerCheck.ButtonNamed(name);
                CampaignPlayerCheck.Require(button,"Missing first-episode button "+name);
                var rect=(RectTransform)button.transform;
                var canvas=button.GetComponentInParent<Canvas>().rootCanvas;
                var camera=canvas.renderMode==RenderMode.ScreenSpaceOverlay?null:canvas.worldCamera;
                var points=name=="EpisodeDialogNext" ? new[]{new Vector2(.46f,.11f),new Vector2(.59f,.12f),new Vector2(.5f,.075f)} :
                    new[]{new Vector2(.5f,.5f),new Vector2(.28f,.5f),new Vector2(.72f,.5f),new Vector2(.5f,.28f),
                    new Vector2(.5f,.72f),new Vector2(.23f,.28f),new Vector2(.77f,.72f)};
                var es=EventSystem.current;
                var blocked=new List<string>();
                var hits=new List<RaycastResult>();
                foreach(var point in points)
                {
                    var local=Rect.NormalizedToPoint(rect.rect,point);
                    var screen=RectTransformUtility.WorldToScreenPoint(camera,rect.TransformPoint(local));
                    if(screen.x<0 || screen.y<0 || screen.x>=Screen.width || screen.y>=Screen.height)continue;
                    var input=new PointerEventData(es){position=screen,pressPosition=screen,pointerId=-1,
                        button=PointerEventData.InputButton.Left,eligibleForClick=true,clickCount=1,clickTime=Time.unscaledTime};
                    hits.Clear();es.RaycastAll(input,hits);
                    var hit=hits.Count>0?hits[0].gameObject:null;
                    var resolved=hit?ExecuteEvents.GetEventHandler<IPointerClickHandler>(hit):null;
                    string coords=Mathf.RoundToInt(screen.x)+","+Mathf.RoundToInt(screen.y);
                    if(resolved!=button.gameObject){blocked.Add(coords+"="+(hit?hit.name:"empty"));continue;}
                    input.pointerCurrentRaycast=input.pointerPressRaycast=hits[0];
                    var originalPortraits=dialoguePage==1?VerifyEpisodeDialogue(battle,1):default;
                    Rect thunderBefore=dialoguePage==1?originalPortraits.thunder.uvRect:default;
                    Rect lordBefore=dialoguePage==1?originalPortraits.lord.uvRect:default;
                    var pressed=ExecuteEvents.ExecuteHierarchy(hit,input,ExecuteEvents.pointerDownHandler)??resolved;
                    input.pointerPress=pressed;input.rawPointerPress=hit;
                    Mark("pointer-down",name+" xy="+coords+" hit="+hit.name+" handler="+resolved.name);
                    if(dialoguePage>0 || verifyMapDown!=null)
                    {
                        long tick=battle?.ArenaBattle.CurrentTick??0;
                        void CheckAdvancedOnce()
                        {
                            if(verifyMapDown!=null) verifyMapDown();
                            else if(dialoguePage==1)
                            {
                                var next=VerifyEpisodeDialogue(battle,2);
                                CampaignPlayerCheck.Require(next.thunder==originalPortraits.thunder && next.lord==originalPortraits.lord,
                                    "Switching the speaker replaced the portraits and restarted their loops.");
                                CampaignPlayerCheck.Require(battle.ArenaBattle.CurrentTick==tick,"Combat resumed between the two dialogue lines.");
                            }
                            else CampaignPlayerCheck.Require(!GameObject.Find("EpisodeDialogue") && !CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext") &&
                                GameObject.Find("Ultimates") && !GameObject.Find("SpeechBubble"),
                                "The final line did not close or the combat HUD was not restored.");
                        }
                        Mark("button",name);
                        CheckAdvancedOnce();
                        if(dialoguePage==1)
                            CampaignPlayerCheck.Require(originalPortraits.thunder.uvRect==thunderBefore && originalPortraits.lord.uvRect==lordBefore,
                                "Dialogue animation jumped to a new phase in the frame of the speaker switch.");
                        yield return new WaitForSecondsRealtime(.36f);
                        CheckAdvancedOnce();
                        hits.Clear();es.RaycastAll(input,hits);
                        var underPointer=hits.Count>0?ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject):null;
                        if(pressed) ExecuteEvents.Execute(pressed,input,ExecuteEvents.pointerUpHandler);
                        // Like the input module, a release over a replacement widget never clicks it.
                        if(pressed && pressed==underPointer)
                            ExecuteEvents.Execute(pressed,input,ExecuteEvents.pointerClickHandler);
                        CheckAdvancedOnce();
                        Mark("dialogue-release","page="+dialoguePage+" xy="+coords+" single-transition");
                        yield break;
                    }
                    if(!mapScenario && (name=="EpisodeSelectSquad" || name=="Next"))
                    {
                        yield return null;Frame(name=="Next"?"episode-next-pressed":"episode-select-pressed");
                        yield return new WaitForSecondsRealtime(.13f);
                    }
                    hits.Clear();es.RaycastAll(input,hits);
                    var released=hits.Count>0?ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject):null;
                    ExecuteEvents.Execute(pressed,input,ExecuteEvents.pointerUpHandler);
                    CampaignPlayerCheck.Require(released==resolved && pressed==resolved,"First episode pointer released over another control: "+name);
                    Mark("button",name);
                    ExecuteEvents.Execute(resolved,input,ExecuteEvents.pointerClickHandler);
                    yield break;
                }
                throw new InvalidOperationException("First episode button blocked: "+name+" at "+string.Join(" | ",blocked));
            }
            void Frame(string filename){Mark("frame",filename);ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,filename+".png"));}
            if(mapScenario)
            {
                if(core.checkMode=="episode-first-map-stage2") yield return SecondStageEntryScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-cityevents",StringComparison.Ordinal)) yield return core.CityEventPlayerCheck.CityEventsScenario(Press,Frame);
                else if(core.CampaignQuestBattleDialogueCheck.QuestStoryCheck) yield return core.CampaignQuestBattleDialogueCheck.QuestBattleDialogueScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-book-complete",StringComparison.Ordinal)) yield return core.CampaignSecretMissionCheck.CompleteBookScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-book-track",StringComparison.Ordinal)) yield return core.CampaignSecretMissionCheck.BookTrackScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-book-partial",StringComparison.Ordinal)) yield return core.CampaignSecretMissionCheck.PartialBookScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-book-boundary",StringComparison.Ordinal)) yield return core.CampaignSecretMissionCheck.BookBoundaryScenario(Press,Frame);
                else if(core.checkMode.StartsWith("episode-first-map-book-",StringComparison.Ordinal)) yield return core.CampaignSecretMissionCheck.SecretMissionScenario(Press,Frame);
                else yield return MapIntroductionScenario(Press,Frame);
                yield break;
            }
            var fresh=core.Saved();
            CampaignPlayerCheck.Require(fresh.coins==100 && !fresh.introductoryBattleWon && !fresh.completedStages.Contains(1) && !CampaignProgress.Pending(fresh),"Requires a fresh isolated profile.");
            Mark("opened");Mark("initial-wallet",EpisodeWallet(fresh).Replace('\t','/') );yield return new WaitForSecondsRealtime(1.1f);
            if (CampaignPlayerCheck.ButtonNamed("CityBuilding1")) {yield return Press("CityBuilding1");yield return CampaignPlayerCheck.AwaitButton("WorldChapter1");}
            if (CampaignPlayerCheck.ButtonNamed("WorldChapter1")) {Frame("episode-world");yield return new WaitForSecondsRealtime(.65f);yield return Press("WorldChapter1");}
            yield return CampaignPlayerCheck.AwaitButton("Stage1");yield return new WaitForSecondsRealtime(.65f);Frame("episode-region");
            yield return new WaitForSecondsRealtime(.5f);yield return Press("Stage1");
            yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");yield return new WaitForSecondsRealtime(.6f);Frame("episode-details");
            yield return new WaitForSecondsRealtime(.5f);yield return Press("EpisodeSelectSquad");
            yield return CampaignPlayerCheck.AwaitButton("Hero2");yield return new WaitForSecondsRealtime(.65f);Frame("episode-squad");
            foreach(int hero in new[]{2,1,45})
            {
                yield return CampaignPlayerCheck.AwaitButton("Hero"+hero);yield return new WaitForSecondsRealtime(.65f);yield return Press("Hero"+hero);
            }
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");yield return new WaitForSecondsRealtime(.7f);Frame("episode-squad-ready");
            yield return new WaitForSecondsRealtime(.5f);yield return Press("StartBattle");
            var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            float until=Time.realtimeSinceStartup+20;
            while(game.battle==null && Time.realtimeSinceStartup<until)yield return null;
            battle=game.battle;
            CampaignPlayerCheck.Require(battle!=null,"First stage did not enter the combat engine.");
            core.StartCoroutine(core.CampaignFirstEpisodePoseTrace.TraceFirstEpisodePoses(battle));
            var waves=new HashSet<int>();var visibleWaves=new HashSet<int>();var sampledWaves=new HashSet<int>();var casts=new List<int>();
            var order=new[]{2,45,1};
            int dialogs=0;bool paused=false,resultSeen=false;
            var portraitReady=new Dictionary<int,bool>();
            void Meter(string reason)
            {
                Mark("energy",reason+" "+string.Join(" ",battle.Heroes.Select(h=>
                    FormattableString.Invariant($"{h.UnitId}={h.Energy:F1}/{h.MaxEnergy:F1}"))));
                Mark("health",reason+" "+string.Join(" ",battle.Heroes.Select(h=>
                    FormattableString.Invariant($"{h.UnitId}={h.Health:F1}/{h.MaxHealth:F1}"))));
            }
            long waveTick=battle.ArenaBattle.CurrentTick,lastPressTick=-1000,lastCastTick=-1000,bossDialogReleased=-1;
            battle.EventRaised+=e=>{
                if(e.Kind==BattleEventKind.WaveStarted){waveTick=battle.ArenaBattle.CurrentTick;Mark("wave",e.Amount.ToString(CultureInfo.InvariantCulture));Meter("engine-wave");}
                if(e.Kind==BattleEventKind.Ultimate && e.Actor!=null && !e.Actor.IsEnemy){casts.Add(e.Actor.UnitId);Mark("ultimate",e.SkillId.ToString());}
                if((e.Kind==BattleEventKind.Damage || e.Kind==BattleEventKind.Heal || e.Kind==BattleEventKind.Death) && e.Target!=null)
                    Mark(e.Kind.ToString().ToLowerInvariant(),FormattableString.Invariant(
                        $"{e.Actor?.UnitId ?? 0}->{e.Target.UnitId} slot={e.Target.Slot} skill={e.SkillId} amount={e.Amount:F1} hp={e.Target.Health:F1}"));
                if(e.Kind==BattleEventKind.Finished){Mark("finished",battle.Status.ToString());Meter("finished");}
            };
            until=Time.realtimeSinceStartup+230;
            while(!CampaignPlayerCheck.ButtonNamed("Next") && Time.realtimeSinceStartup<until)
            {
                if(!resultSeen && battle.Status==BattleStatus.Victory && GameObject.Find("ResultWindow"))
                {
                    resultSeen=true;Mark("result-open");
                    yield return new WaitForSecondsRealtime(.57f);
                    Frame("episode-victory-reveal");
                }
                int wave=battle.WaveNumber;
                waves.Add(wave);
                if(!visibleWaves.Contains(wave))
                {
                    var badge=GameObject.Find("Wave"+wave)?.GetComponent<RawImage>();
                    var fade=GameObject.Find("WaveFade")?.GetComponent<Graphic>();
                    if(badge && badge.texture && badge.texture.name=="WaveActive" &&
                        (!fade || !fade.isActiveAndEnabled || fade.color.a<.015f) &&
                        battle.Enemies.Any(enemy=>enemy.IsAlive) && GameObject.Find("Enemy0"))
                    {visibleWaves.Add(wave);Mark("wave-visible",wave.ToString());Meter("visible-wave");}
                }
                if(visibleWaves.Contains(wave) && !sampledWaves.Contains(wave) &&
                    battle.ArenaBattle.CurrentTick-waveTick>=40 && !CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"))
                {sampledWaves.Add(wave);Frame("episode-wave-"+wave);Meter("approach");}
                foreach(var actor in battle.Heroes)
                {
                    var button=CampaignPlayerCheck.ButtonNamed("Ultimate"+actor.UnitId);
                    bool glowing=button && button.transform.Find("ReadyGlow")?.GetComponent<RawImage>() is RawImage glow && glow.enabled;
                    if(!portraitReady.TryGetValue(actor.UnitId,out bool old) || old!=glowing)
                    {
                        portraitReady[actor.UnitId]=glowing;
                        Mark("portrait",FormattableString.Invariant($"{actor.UnitId}/{glowing}/{actor.Energy:F1}/{actor.MaxEnergy:F1}"));
                    }
                }
                if(!paused && battle.WaveNumber==1 && battle.ArenaBattle.CurrentTick>=70 && CampaignPlayerCheck.ButtonNamed("EpisodePause"))
                {
                    yield return Press("EpisodePause");yield return CampaignPlayerCheck.AwaitButton("EpisodeResume");
                    long tick=battle.ArenaBattle.CurrentTick;yield return new WaitForSecondsRealtime(.45f);
                    VerifyPauseEnergy(battle);
                    Frame("episode-pause");yield return new WaitForSecondsRealtime(.75f);
                    CampaignPlayerCheck.Require(battle.ArenaBattle.CurrentTick==tick,"Combat advanced while pause was visible.");
                    yield return Press("EpisodeResume");paused=true;
                }
                if(CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"))
                {
                    yield return new WaitForSecondsRealtime(.35f);
                    CampaignPlayerCheck.Require(dialogs<2,"The completed boss dialogue reopened.");
                    int page=dialogs+1;
                    var portraits=VerifyEpisodeDialogue(battle,page);
                    long tick=battle.ArenaBattle.CurrentTick;Mark("dialogue",DialogueText(page));Frame("episode-dialog-"+page);
                    var thunderFrames=new HashSet<Rect>();
                    var lordFrames=new HashSet<Rect>();
                    bool recordMotion=args.Contains("-episode-record-dialogue");
                    float readingStarted=Time.realtimeSinceStartup;
                    float readingUntil=readingStarted+(recordMotion?2.3f:.9f);
                    // Keep the full-size reference capture already queued on this frame.
                    float nextExposure=1f/14;
                    int exposure=0;
                    while(Time.realtimeSinceStartup<readingUntil)
                    {
                        thunderFrames.Add(portraits.thunder.uvRect);
                        lordFrames.Add(portraits.lord.uvRect);
                        float age=Time.realtimeSinceStartup-readingStarted;
                        if(recordMotion && age>=nextExposure)
                        {
                            string name=$"motion-{page}-{exposure++:D3}";
                            ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,name+".png"));
                            Mark("motion",name+" "+age.ToString("F4",CultureInfo.InvariantCulture));
                            nextExposure=age+1f/14;
                        }
                        yield return null;
                    }
                    VerifyEpisodeDialogue(battle,page);
                    CampaignPlayerCheck.Require(battle.ArenaBattle.CurrentTick==tick,"Combat advanced while the player was reading the boss dialogue.");
                    CampaignPlayerCheck.Require(thunderFrames.Count>1 && lordFrames.Count>1,"A dialogue portrait stopped during the reading pause.");
                    Mark("dialogue-poses","page="+page+" thunder="+thunderFrames.Count+" lord="+lordFrames.Count);
                    int castsBeforePress=casts.Count;
                    yield return Press("EpisodeDialogNext",page);
                    CampaignPlayerCheck.Require(casts.Count==castsBeforePress,"A dialogue click activated a fighter underneath the panel.");
                    dialogs++;
                    if(dialogs==2)
                    {
                        bossDialogReleased=tick;
                        CampaignPlayerCheck.Require(battle.ArenaBattle.CurrentTick>tick,"The battle stayed frozen after the second line.");
                    }
                    yield return null;continue;
                }
                if(casts.Count<order.Length && battle.ArenaBattle.CurrentTick-lastPressTick>=12 && battle.ArenaBattle.CurrentTick-lastCastTick>=18)
                {
                    int id=order[casts.Count];
                    bool window=id==1 ? wave==3 && bossDialogReleased>=0 && battle.ArenaBattle.CurrentTick-bossDialogReleased>=70 :
                        wave==2 && visibleWaves.Contains(2) && battle.ArenaBattle.CurrentTick-waveTick>=70;
                    if(window && CampaignPlayerCheck.ButtonNamed("Ultimate"+id) && battle.Heroes.First(h=>h.UnitId==id).CanUseUltimate)
                    {
                        int before=casts.Count;
                        lastPressTick=battle.ArenaBattle.CurrentTick;yield return Press("Ultimate"+id);
                        if(casts.Count>before)lastCastTick=battle.ArenaBattle.CurrentTick;
                    }
                }
                yield return null;
            }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Next") && paused && dialogs==2 && waves.SetEquals(new[]{1,2,3}) && sampledWaves.SetEquals(waves) && casts.SequenceEqual(order) &&
                battle.Status==BattleStatus.Victory,"Expected three waves, pause, two dialogues, manual casts Arrow/Priestess/Thunder in waves 2/2/3 and victory.");
            yield return new WaitForSecondsRealtime(1.05f);Frame("episode-victory");
            yield return new WaitForSecondsRealtime(1);yield return Press("Next");yield return new WaitForSecondsRealtime(1);
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("EpisodeHeroes"),"The first victory did not return to the equipment prompt on the map.");
            var settled=core.Saved();
            CampaignPlayerCheck.Require(settled.introductoryBattleWon && settled.energy==30 && settled.coins==fresh.coins+900 && settled.coins==1000 &&
                !CampaignProgress.Pending(settled) && settled.completedStages.Count(i=>i==1)==1 && settled.threeStarStages.Contains(1) &&
                CampaignPlayerCheck.EpisodeRewardItems.All(id=>settled.GetItemCount(id)==fresh.GetItemCount(id)+1),"Wrong first victory receipt.");
            Frame("episode-return");File.WriteAllText(Path.Combine(core.folder,"first-episode-wallet.tsv"),EpisodeWallet(settled));
            Mark("saved",EpisodeWallet(settled).Replace('\t','/'));
            yield return new WaitForSecondsRealtime(1);
            Debug.Log("FIRST_EPISODE_RECORDED "+string.Join(",",casts)+" "+EpisodeWallet(settled));
        }
    }
}
#endif
