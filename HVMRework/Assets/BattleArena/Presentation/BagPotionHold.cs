using System;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed class BagPotionHold : MonoBehaviour,IPointerDownHandler,IPointerUpHandler,IPointerExitHandler
    {
        Button button;
        Action apply;
        float next;
        bool pressed,repeated;

        public static void Bind(Button target,Action dose)
        {
            var handler=target.gameObject.AddComponent<BagPotionHold>();
            handler.button=target;
            handler.apply=dose;
            target.onClick.AddListener(handler.Click);
        }

        void Click()
        {
            if (!repeated) apply();
            repeated=false;
        }

        public void OnPointerDown(PointerEventData e)
        {
            if (e.button!=PointerEventData.InputButton.Left) return;
            pressed=button.IsInteractable();
            repeated=false;
            next=Time.unscaledTime+.45f;
        }
        public void OnPointerUp(PointerEventData e) => pressed=false;
        public void OnPointerExit(PointerEventData e) => pressed=false;
        void OnApplicationFocus(bool focused) { if (!focused) pressed=false; }
        void OnDisable() { pressed=false; repeated=false; }
        void Update()
        {
            if (!pressed || !button.IsInteractable() || Time.unscaledTime<next) return;
            repeated=true;
            next=Time.unscaledTime+.17f;
            apply();
        }
    }
}
