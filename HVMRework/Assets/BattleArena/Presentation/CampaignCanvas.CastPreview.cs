using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class CastPreviewPart
    {

        readonly CampaignCanvas core;
        internal CastPreviewPart(CampaignCanvas core) => this.core = core;
        internal RectTransform castOverlay;
        internal FigureAnimation castPreview;

        internal void AddCastPreviewButton(RectTransform parent, float x, float y, float width,
            int unitId, int skillId, bool basic, string fighterName, string actionName)
        {
            core.BattleFigureAnimation.EnsureFigureCatalog();
            if (!core.BattleFigureAnimation.figureClips.TryGetValue((unitId,0),out var actor)) return;
            SkillFigureClip cast = null;
            if (!basic && (!core.BattleFigureAnimation.skillFigureClips.TryGetValue(unitId,out var actions) ||
                           !actions.TryGetValue(skillId,out cast))) return;
            core.UiWidgets.ActionButton(parent,"PreviewAction","Анимация",x,y,width,48,
                ()=>ShowCastPreview(unitId,skillId,fighterName,actionName,actor,cast,true));
        }

        internal void ShowCastPreview(int unitId, int skillId, string fighterName, string actionName,
            FigureClip actor, SkillFigureClip cast, bool closeUp)
        {
            CloseCastPreview();
            var backdrop = UiWidgets.Box(core.screen,"CastPreview",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(4,9,16,222));
            backdrop.raycastTarget = true;
            castOverlay = backdrop.rectTransform;
            var panel = UiWidgets.Box(castOverlay,"PreviewPanel",180,85,1080,640,CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Label(panel,"PreviewFighter",fighterName,32,16,780,32,21,CampaignCanvas.Muted);
            core.UiWidgets.Label(panel,"PreviewActionName",actionName,32,47,810,55,33,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.ActionButton(panel,"CloseCastPreview","Закрыть",875,28,174,56,CloseCastPreview);
            const float width=1016, height=423;
            var stage=UiWidgets.Box(panel,"PreviewStage",32,111,width,height,CampaignCanvas.Panel).rectTransform;
            stage.gameObject.AddComponent<RectMask2D>();
            UiWidgets.Picture(stage,"Backdrop",0,0,width,height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(stage,"Shade",0,0,width,height,new Color32(8,15,24,85));
            float ratio=cast?.sideToHeight ?? actor.sideToHeight;
            closeUp &= ratio*170f>height-16;
            float body=closeUp ? 170f : Mathf.Min(170f,(height-16)/ratio);
            float side=body*ratio;
            float x=closeUp ? width*.36f : width*.5f+((cast?.footX ?? actor.footX)-.5f)*side;
            float foot=closeUp ? height*.8f : height*.5f+((cast?.footY ?? actor.footY)-.5f)*side;
            castPreview=core.BattleFigureAnimation.Figure(stage,unitId,0,false,x,foot,body,0);
            if (castPreview==null) { CloseCastPreview(); return; }
            void Play() => castPreview.StartAction(skillId,cast?.duration ?? actor.attack);
            core.UiWidgets.ActionButton(panel,"ReplayCast","Повторить",32,550,256,61,Play,true,true);
            if (ratio*170f>height-16)
                core.UiWidgets.ActionButton(panel,"ScaleCast",closeUp ? "Весь эффект" : "Крупнее",311,550,233,61,
                    ()=>ShowCastPreview(unitId,skillId,fighterName,actionName,actor,cast,!closeUp));
            Play();
        }

        internal void CloseCastPreview()
        {
            if (!castOverlay) return;
            castOverlay.gameObject.SetActive(false);
            global::UnityEngine.Object.Destroy(castOverlay.gameObject);
            castOverlay = null;
            if (castPreview != null) core.BattleFigureAnimation.ReleaseSkillSheets(castPreview.UnitId);
            castPreview = null;
            core.BattleFigureAnimation.ReleaseUnusedFigureSheets(true);
        }
    }
}
