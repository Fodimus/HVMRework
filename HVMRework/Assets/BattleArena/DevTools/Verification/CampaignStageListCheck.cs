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
    internal sealed class CampaignStageListCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignStageListCheck(CampaignPlayerCheck core) => this.core = core;
        internal int StageListMode => core.checkMode.EndsWith("-expert") ? 3 : core.checkMode.EndsWith("-hard") ? 2 : 1;

        internal void PrepareCampaignStageList()
        {
            var catalog=CampaignCatalog.Load();
            bool levelGate=core.checkMode.EndsWith("-level");
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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
                    p.CampaignStageStars.RecordStageStars(stage.Id,3);
                }
                p.landingMap=LandingMap.Chapter; p.mapChapter=24; p.mapDifficulty=StageListMode;
                p.energy=100;
            });
        }

        internal 
        static void PressStageName(int id)
        {
            var button=CampaignPlayerCheck.ButtonNamed("StageRow"+id);
            CampaignPlayerCheck.Require(button,"Missing mission row "+id);
            var caption=button.transform.parent.Find("StageName"+id) as RectTransform;
            CampaignPlayerCheck.Require(caption,"Missing mission heading "+id);
            var pointer=new PointerEventData(EventSystem.current) {
                position=RectTransformUtility.WorldToScreenPoint(null,caption.TransformPoint(caption.rect.center)),
                button=PointerEventData.InputButton.Left };
            var hits=new List<RaycastResult>();
            EventSystem.current.RaycastAll(pointer,hits);
            var target=hits.Count>0 ? ExecuteEvents.GetEventHandler<IPointerClickHandler>(hits[0].gameObject) : null;
            CampaignPlayerCheck.Require(button && target==button.gameObject,"Episode heading does not receive row input "+id+" ("+target+")");
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerDownHandler);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerUpHandler);
            ExecuteEvents.Execute(target,pointer,ExecuteEvents.pointerClickHandler);
        }

        internal IEnumerator CampaignStageListScenario()
        {
            var rows=CampaignCatalog.Load().Stages.Where(s=>s.ChapterId==24 && s.Level==StageListMode)
                .OrderBy(s=>s.StageNumber).ToArray();
            yield return CampaignPlayerCheck.AwaitButton("StageRow"+rows[0].Id);
            yield return new WaitForSecondsRealtime(.25f);
            var scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
            var bar=scroll.verticalScrollbar;
            CampaignPlayerCheck.Require(rows.Length==9 && bar && bar.handleRect.GetComponent<RawImage>().texture &&
                Mathf.Abs(scroll.viewport.rect.height-277)<.01f,"Source list dimensions, rows or scrollbar missing");
            if(core.checkMode.EndsWith("-level"))
            {
                scroll.verticalNormalizedPosition=1;
                PressStageName(rows[0].Id); yield return null;
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RegionLockReason").Contains("204") && !CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad"),
                    "Final chapter did not explain its real team level before examining prerequisites");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RegionLockOK");
                yield break;
            }
            scroll.verticalNormalizedPosition=0;
            Canvas.ForceUpdateCanvases();
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("Stage"+rows[8].Id),"Closed sword still starts a battle");
            PressStageName(rows[8].Id); yield return null;
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RegionLockReason").Contains("предыдущий эпизод") &&
                !CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad") && !CampaignProgress.Pending(core.Saved()),"Wrong prerequisite for a locked episode");
            yield return new WaitForEndOfFrame(); core.Capture("stage-list-locked.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RegionLockOK");
            if(StageListMode<3)
            {
                int next=StageListMode+1;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Difficulty"+next);
                var first=CampaignCatalog.Load().Stages.First(s=>s.ChapterId==24 && s.Level==next && s.StageNumber==1);
                PressStageName(first.Id); yield return null;
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RegionLockReason").Contains("сложности") && core.Saved().mapDifficulty==next,
                    "First locked episode on next tab gave the wrong prerequisite");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RegionLockOK");
                CampaignPlayerCheck.Click("Difficulty"+StageListMode);
                scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
                CampaignPlayerCheck.Require(Mathf.Approximately(scroll.transform.parent.GetComponent<CanvasGroup>().alpha,1),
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
            CampaignPlayerCheck.Require(hits.Count>0 && ExecuteEvents.GetEventHandler<IDragHandler>(hits[0].gameObject)==bar.gameObject,
                "Scrollbar is covered");
            drag.pointerPressRaycast=drag.pointerCurrentRaycast=hits[0];
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerDownHandler);
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.beginDragHandler);
            drag.position+=travel;
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.dragHandler);
            ExecuteEvents.Execute(bar.gameObject,drag,ExecuteEvents.pointerUpHandler);
            yield return null;
            float position=scroll.verticalNormalizedPosition;
            CampaignPlayerCheck.Require(position>.38f && position<.62f,"Scrollbar did not drag to middle: "+position);
            var chosen=rows[4];
            var region=scroll.transform.parent.GetComponent<CanvasGroup>();
            yield return new WaitForSecondsRealtime(.25f);
            CampaignPlayerCheck.Require(region && Mathf.Approximately(region.alpha,1),"Chapter panel did not complete its reveal");
            yield return new WaitForEndOfFrame(); core.Capture("stage-list-map.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("StageTrophy"+chosen.Id+"_0");
            CampaignPlayerCheck.Require(GameObject.Find("LootDetails") && !CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad"),"Clicking a drop opened the underlying row");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("DismissTooltip");
            PressStageName(chosen.Id); yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            var opponents=chosen.Waves.SelectMany(w=>w.Enemies).Select(e=>"InspectEnemy"+e.UnitId).ToHashSet();
            var previews=Object.FindObjectsByType<Button>(FindObjectsSortMode.None)
                .Where(b=>b.name.StartsWith("InspectEnemy") && b.IsInteractable()).ToArray();
            string[] difficulties={"Норма","Трудный","Эксперт"};
            CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Heading").Contains(chosen.Name) && CampaignCollectionSkillCheck.SkillDetailText("Cost")==chosen.EnergyCost.ToString() &&
                CampaignCollectionSkillCheck.SkillDetailText("Difficulty")==difficulties[StageListMode-1] && previews.Length>0 && previews.All(b=>opponents.Contains(b.name)),
                "Wrong episode, difficulty price or absent enemies");
            yield return new WaitForEndOfFrame(); core.Capture("stage-list-card.png");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("EpisodeSelectSquad");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StartBattle") && CampaignCollectionSkillCheck.SkillDetailText("Heading").Contains("отряд"),"Episode did not lead to the actual squad");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Close");
            yield return CampaignPlayerCheck.AwaitButton("StageRow"+chosen.Id);
            scroll=GameObject.Find("Stages").GetComponent<ScrollRect>();
            CampaignPlayerCheck.Require(Mathf.Abs(position-scroll.verticalNormalizedPosition)<.001f && core.Saved().mapDifficulty==StageListMode,
                "Returning from the card lost the list position or difficulty");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Stage"+chosen.Id);
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("StageAutoBattle") && !CampaignProgress.Pending(core.Saved()),"Sword did not reopen the same cleared episode");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Close");
            CampaignPlayerCheck.Click("PreviousChapter");
            var otherRegion=GameObject.Find("Stages").transform.parent.GetComponent<CanvasGroup>();
            CampaignPlayerCheck.Require(core.Saved().mapChapter==23 && otherRegion.alpha<1,"Entering a different chapter lost the panel reveal");
            yield return new WaitForSecondsRealtime(.25f);
            CampaignPlayerCheck.Require(Mathf.Approximately(otherRegion.alpha,1),"Different chapter did not finish its reveal");
            CampaignPlayerCheck.Click("NextChapter");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CloseChapter");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter24");
            CampaignPlayerCheck.Require(core.Saved().landingMap==LandingMap.World,"Region close did not return to the archipelago");
        }
    }
}
#endif
