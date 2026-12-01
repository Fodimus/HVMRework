using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        private RectTransform castOverlay;
        private FigureAnimation castPreview;

        void AddCastPreviewButton(RectTransform parent, float x, float y, float width,
            int unitId, int skillId, bool basic, string fighterName, string actionName)
        {
            EnsureFigureCatalog();
            if (!figureClips.TryGetValue((unitId,0),out var actor)) return;
            SkillFigureClip cast = null;
            if (!basic && (!skillFigureClips.TryGetValue(unitId,out var actions) ||
                           !actions.TryGetValue(skillId,out cast))) return;
            ActionButton(parent,"PreviewAction","Анимация",x,y,width,48,
                ()=>ShowCastPreview(unitId,skillId,fighterName,actionName,actor,cast,true));
        }

        void ShowCastPreview(int unitId, int skillId, string fighterName, string actionName,
            FigureClip actor, SkillFigureClip cast, bool closeUp)
        {
            CloseCastPreview();
            var backdrop = Box(screen,"CastPreview",0,0,Width,Height,new Color32(4,9,16,222));
            backdrop.raycastTarget = true;
            castOverlay = backdrop.rectTransform;
            var panel = Box(castOverlay,"PreviewPanel",180,85,1080,640,Navy).rectTransform;
            Label(panel,"PreviewFighter",fighterName,32,16,780,32,21,Muted);
            Label(panel,"PreviewActionName",actionName,32,47,810,55,33,Paper,bold:true);
            ActionButton(panel,"CloseCastPreview","Закрыть",875,28,174,56,CloseCastPreview);
            const float width=1016, height=423;
            var stage=Box(panel,"PreviewStage",32,111,width,height,Panel).rectTransform;
            stage.gameObject.AddComponent<RectMask2D>();
            Picture(stage,"Backdrop",0,0,width,height,Art("Interface/SquadHall"),true);
            Box(stage,"Shade",0,0,width,height,new Color32(8,15,24,85));
            float ratio=cast?.sideToHeight ?? actor.sideToHeight;
            closeUp &= ratio*170f>height-16;
            float body=closeUp ? 170f : Mathf.Min(170f,(height-16)/ratio);
            float side=body*ratio;
            float x=closeUp ? width*.36f : width*.5f+((cast?.footX ?? actor.footX)-.5f)*side;
            float foot=closeUp ? height*.8f : height*.5f+((cast?.footY ?? actor.footY)-.5f)*side;
            castPreview=Figure(stage,unitId,0,false,x,foot,body,0);
            if (castPreview==null) { CloseCastPreview(); return; }
            void Play() => castPreview.StartAction(skillId,cast?.duration ?? actor.attack);
            ActionButton(panel,"ReplayCast","Повторить",32,550,256,61,Play,true,true);
            if (ratio*170f>height-16)
                ActionButton(panel,"ScaleCast",closeUp ? "Весь эффект" : "Крупнее",311,550,233,61,
                    ()=>ShowCastPreview(unitId,skillId,fighterName,actionName,actor,cast,!closeUp));
            Play();
        }

        void CloseCastPreview()
        {
            if (!castOverlay) return;
            castOverlay.gameObject.SetActive(false);
            Destroy(castOverlay.gameObject);
            castOverlay = null;
            if (castPreview != null) ReleaseSkillSheets(castPreview.UnitId);
            castPreview = null;
            ReleaseUnusedFigureSheets(true);
        }
    }
}
