using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    // Battle Arena advances speech on press. The release of that same press must
    // not advance the next line or activate a portrait exposed by closing the panel.
    public sealed class EpisodeDialogueButton : Button
    {
        public override void OnPointerDown(PointerEventData eventData)
        {
            if(eventData.button != PointerEventData.InputButton.Left || !IsActive() || !IsInteractable()) return;
            base.OnPointerDown(eventData);
            onClick.Invoke();
        }

        public override void OnPointerClick(PointerEventData eventData) { }
    }
}
