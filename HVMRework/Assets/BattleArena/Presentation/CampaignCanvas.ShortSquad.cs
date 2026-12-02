using System;
using UnityEngine;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ShortSquadPart
    {

        readonly CampaignCanvas core;
        internal ShortSquadPart(CampaignCanvas core) => this.core = core;
        public void ConfirmShortCampaignSquad(Action enter)
        {
            if(!core.screen || core.screen.name!="Squad" || core.screen.Find("ShortSquadConfirmation")) return;
            var squad=core.screen.Find("EpisodeDialog");
            var controls=squad.GetComponent<CanvasGroup>()??squad.gameObject.AddComponent<CanvasGroup>();
            controls.interactable=controls.blocksRaycasts=false;
            var overlay=UiWidgets.Area(core.screen,"ShortSquadConfirmation",0,0,CampaignCanvas.Width,CampaignCanvas.Height);
            bool showing=true;
            void Close(bool accepted)
            {
                if(!showing || !overlay || !overlay.gameObject.activeInHierarchy) return;
                showing=false;
                controls.interactable=controls.blocksRaycasts=true;
                CampaignBattleView.Drop(overlay);
                if(accepted) enter();
            }
            float display=core.FirstEpisodePart.EpisodeViewportWidth;
            var shade=UiWidgets.Box(overlay,"DismissShortSquad",(CampaignCanvas.Width-display)/2,0,display,CampaignCanvas.Height,new Color(0,0,0,.76f));
            UiWidgets.ActionOn(shade,()=>Close(false),true);
            const float w=226,h=103;
            var p=UiWidgets.Area(overlay,"Window",(CampaignCanvas.Width-w*FirstEpisodePart.EpisodeScale)/2,(CampaignCanvas.Height-h*FirstEpisodePart.EpisodeScale)/2,w,h);
            p.localScale=new Vector3(FirstEpisodePart.EpisodeScale,FirstEpisodePart.EpisodeScale,1);
            core.GameWindowsPart.WindowArt(p,"ShortSquadMessage",0,0,w,h).raycastTarget=true;
            core.FirstEpisodePart.EpisodeModalText(p,"ShortSquadText","Вы можете добавить в отряд больше героев.\nХотите продолжить без изменений?",12,13,202,35,11);
            core.GameWindowsPart.WindowButton(p,"CancelShortSquad","Отмена","ShortSquadCancel",23,62,89,28,()=>Close(false));
            core.GameWindowsPart.WindowButton(p,"AcceptShortSquad","В бой","ShortSquadGo",114,62,89,28,()=>Close(true));
            WindowTransitions.Reveal(p.gameObject.AddComponent<CanvasGroup>(),shade);
        }
    }
}
