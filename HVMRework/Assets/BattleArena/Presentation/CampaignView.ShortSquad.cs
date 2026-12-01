using System;
using UnityEngine;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public void ConfirmShortCampaignSquad(Action enter)
        {
            if(!screen || screen.name!="Squad" || screen.Find("ShortSquadConfirmation")) return;
            var squad=screen.Find("EpisodeDialog");
            var controls=squad.GetComponent<CanvasGroup>()??squad.gameObject.AddComponent<CanvasGroup>();
            controls.interactable=controls.blocksRaycasts=false;
            var overlay=Area(screen,"ShortSquadConfirmation",0,0,Width,Height);
            bool showing=true;
            void Close(bool accepted)
            {
                if(!showing || !overlay || !overlay.gameObject.activeInHierarchy) return;
                showing=false;
                controls.interactable=controls.blocksRaycasts=true;
                Drop(overlay);
                if(accepted) enter();
            }
            float display=EpisodeViewportWidth;
            var shade=Box(overlay,"DismissShortSquad",(Width-display)/2,0,display,Height,new Color(0,0,0,.76f));
            ActionOn(shade,()=>Close(false),true);
            const float w=226,h=103;
            var p=Area(overlay,"Window",(Width-w*EpisodeScale)/2,(Height-h*EpisodeScale)/2,w,h);
            p.localScale=new Vector3(EpisodeScale,EpisodeScale,1);
            WindowArt(p,"ShortSquadMessage",0,0,w,h).raycastTarget=true;
            EpisodeModalText(p,"ShortSquadText","Вы можете добавить в отряд больше героев.\nХотите продолжить без изменений?",12,13,202,35,11);
            WindowButton(p,"CancelShortSquad","Отмена","ShortSquadCancel",23,62,89,28,()=>Close(false));
            WindowButton(p,"AcceptShortSquad","В бой","ShortSquadGo",114,62,89,28,()=>Close(true));
            WindowTransitions.Reveal(p.gameObject.AddComponent<CanvasGroup>(),shade);
        }
    }
}
