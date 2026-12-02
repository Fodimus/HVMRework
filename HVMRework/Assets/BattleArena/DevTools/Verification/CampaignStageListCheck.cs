#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        int StageListMode => checkMode.EndsWith("-expert") ? 3 : checkMode.EndsWith("-hard") ? 2 : 1;

        void PrepareCampaignStageList()
        {
            var catalog=CampaignCatalog.Load();
            bool levelGate=checkMode.EndsWith("-level");
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=levelGate ? 203 : 205;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                if(!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.chapterAnnouncementsThrough=levelGate ? 23 : 24;
                foreach(var stage in catalog.Stages.Where(s=>s.ChapterId<24 || s.Level<StageListMode ||
                    (s.Level==StageListMode && s.StageNumber<=6)))
                {
                    if(!p.completedStages.Contains(stage.Id)) p.completedStages.Add(stage.Id);
                    p.RecordStageStars(stage.Id,3);
                }
                p.landingMap=LandingMap.Chapter; p.mapChapter=24; p.mapDifficulty=StageListMode;
                p.energy=100;
            });
        }

        static void PressStageName(int id)
        {
            var button=ButtonNamed("StageRow"+id);
            Require(button,"Missing mission row "+id);
            var caption=button.transform.parent.Find("StageName"+id) as RectTransform;
            Require(caption,"Missing mission heading "+id);
            var pointer=new PointerEventData(EventSystem.current) {
                position=RectTransformUtility.WorldToScreenPoint(null,caption.TransformPoint(caption.rect.center)),
                button=PointerEventData.InputButton.Left };
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(pointer,hits);
            var target=hits.Count>0 ? ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject) : null;
            Require(button && target==button.gameObject,"Episode heading does not receive row input "+id+" ("+target+")");
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerDownHandler);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerUpHandler);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerClickHandler);
        }

        IEnumerator CampaignStageListScenario()
        {
            var rows=CampaignCatalog.Load().Stages.Where(s=>s.ChapterId==24 && s.Level==StageListMode)
                .OrderBy(s=>s.StageNumber).ToArray();
            yield return AwaitButton("StageRow"+rows[0].Id);
            yield return new WaitForSecondsRealtime(.25f);
            var scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
            var bar=scroll.verticalScrollbar;
            Require(rows.Length==9 && bar && bar.handleRect.GetComponent<RawImage>().texture &&
                Mathf.Abs(scroll.viewport.rect.height-277)<.01f,"Source list dimensions, rows or scrollbar missing");
            if(checkMode.EndsWith("-level"))
            {
                scroll.verticalNormalizedPosition=1;
                PressStageName(rows[0].Id); yield return null;
                Require(SkillDetailText("RegionLockReason").Contains("204") && !ButtonNamed("EpisodeSelectSquad"),
                    "Final chapter did not explain its real team level before examining prerequisites");
                yield return PressVisibleWindowButton("RegionLockOK");
                yield break;
            }
            scroll.verticalNormalizedPosition=0;
            Canvas.ForceUpdateCanvases();
            Require(!ButtonNamed("Stage"+rows[8].Id),"Closed sword still starts a battle");
            PressStageName(rows[8].Id); yield return null;
            Require(SkillDetailText("RegionLockReason").Contains("предыдущий эпизод") &&
                !ButtonNamed("EpisodeSelectSquad") && !CampaignProgress.Pending(Saved()),"Wrong prerequisite for a locked episode");
            yield return new WaitForEndOfFrame(); Capture("stage-list-locked.png");
            yield return PressVisibleWindowButton("RegionLockOK");
            if(StageListMode<3)
            {
                int next=StageListMode+1;
                yield return PressVisibleWindowButton("Difficulty"+next);
                var first=CampaignCatalog.Load().Stages.First(s=>s.ChapterId==24 && s.Level==next && s.StageNumber==1);
                PressStageName(first.Id); yield return null;
                Require(SkillDetailText("RegionLockReason").Contains("сложности") && Saved().mapDifficulty==next,
                    "First locked episode on next tab gave the wrong prerequisite");
                yield return PressVisibleWindowButton("RegionLockOK");
                Click("Difficulty"+StageListMode);
                scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
                Require(Mathf.Approximately(scroll.transform.parent.GetComponent<CanvasGroup>().alpha,1),
                    "Switching difficulty restarted the chapter panel reveal");
                bar=scroll.verticalScrollbar;
            }
            scroll.verticalNormalizedPosition=1;
            yield return null;
            Canvas.ForceUpdateCanvases();
            var handle=bar.handleRect;
            var start=RectTransformUtility.WorldToScreenPoint(null,handle.TransformPoint(handle.rect.center));
            var track=(RectTransform)bar.transform;
            var travel=RectTransformUtility.WorldToScreenPoint(null,track.TransformPoint(0,-track.rect.height*(1-bar.size)*.5f,0))
                - RectTransformUtility.WorldToScreenPoint(null,track.TransformPoint(Vector3.zero));
            var drag=new PointerEventData(EventSystem.current){position=start,pressPosition=start,button=PointerEventData.InputButton.Left};
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(drag,hits);
            Require(hits.Count>0 && ExecuteEvents.GetEventHandler<IDragHandler>(hits[0].gameObject)==bar.gameObject,
                "Scrollbar is covered");
            drag.pointerPressRaycast=drag.pointerCurrentRaycast=hits[0];
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerDownHandler);
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.beginDragHandler);
            drag.position+=travel;
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.dragHandler);
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerUpHandler);
            yield return null;
            float position=scroll.verticalNormalizedPosition;
            Require(position>.38f && position<.62f,"Scrollbar did not drag to middle: "+position);
            var chosen=rows[4];
            var region=scroll.transform.parent.GetComponent<CanvasGroup>();
            yield return new WaitForSecondsRealtime(.25f);
            Require(region && Mathf.Approximately(region.alpha,1),"Chapter panel did not complete its reveal");
            yield return new WaitForEndOfFrame(); Capture("stage-list-map.png");
            yield return PressVisibleWindowButton("StageTrophy"+chosen.Id+"_0");
            Require(GameObject.Find("LootDetails") && !ButtonNamed("EpisodeSelectSquad"),"Clicking a drop opened the underlying row");
            yield return PressVisibleWindowButton("DismissTooltip");
            PressStageName(chosen.Id); yield return AwaitButton("EpisodeSelectSquad");
            var opponents=chosen.Waves.SelectMany(w=>w.Enemies).Select(e=>"InspectEnemy"+e.UnitId).ToHashSet();
            var previews=Object.FindObjectsByType<Button>(FindObjectsSortMode.None)
                .Where(b=>b.name.StartsWith("InspectEnemy") && b.IsInteractable()).ToArray();
            string[] difficulties={"Норма","Трудный","Эксперт"};
            Require(SkillDetailText("Heading").Contains(chosen.Name) && SkillDetailText("Cost")==chosen.EnergyCost.ToString() &&
                SkillDetailText("Difficulty")==difficulties[StageListMode-1] && previews.Length>0 && previews.All(b=>opponents.Contains(b.name)),
                "Wrong episode, difficulty price or absent enemies");
            yield return new WaitForEndOfFrame(); Capture("stage-list-card.png");
            yield return PressVisibleWindowButton("EpisodeSelectSquad");
            Require(ButtonNamed("StartBattle") && SkillDetailText("Heading").Contains("отряд"),"Episode did not lead to the actual squad");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("Close");
            yield return AwaitButton("StageRow"+chosen.Id);
            scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
            Require(Mathf.Abs(position-scroll.verticalNormalizedPosition)<.001f && Saved().mapDifficulty==StageListMode,
                "Returning from the card lost the list position or difficulty");
            yield return PressVisibleWindowButton("Stage"+chosen.Id);
            Require(ButtonNamed("StageAutoBattle") && !CampaignProgress.Pending(Saved()),"Sword did not reopen the same cleared episode");
            yield return PressVisibleWindowButton("Close");
            Click("PreviousChapter");
            var otherRegion=GameObject.Find("Stages").transform.parent.GetComponent<CanvasGroup>();
            Require(Saved().mapChapter==23 && otherRegion.alpha<1,"Entering a different chapter lost the panel reveal");
            yield return new WaitForSecondsRealtime(.25f);
            Require(Mathf.Approximately(otherRegion.alpha,1),"Different chapter did not finish its reveal");
            Click("NextChapter");
            yield return PressVisibleWindowButton("CloseChapter");
            yield return AwaitButton("WorldChapter24");
            Require(Saved().landingMap==LandingMap.World,"Region close did not return to the archipelago");
        }
    }
}
#endif
