using System;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        void BagQuantityInput(RectTransform panel, string id, float top, long maximum, Action<long> changed)
        {
            var strip = WindowArt(panel, "Price", 18, top, 208, 25);
            strip.name = id + "Quantity";
            strip.raycastTarget = true;
            var field = strip.gameObject.AddComponent<InputField>();
            field.targetGraphic = strip;
            field.textComponent = EpisodeModalText(strip.rectTransform, "Count", "", 5, 0, 96, 25, 12, TextAnchor.MiddleRight, EpisodeIce);
            field.textComponent.supportRichText = false;
            field.contentType = InputField.ContentType.IntegerNumber;
            field.characterLimit = 19;
            field.interactable = maximum > 0;
            EpisodeModalText(strip.rectTransform, "Maximum", "/ " + maximum, 105, 0, 99, 25, 12, TextAnchor.MiddleLeft, EpisodeIce);
            var slider = QuantitySlider(panel, id + "Slider", top + 27);
            slider.interactable = maximum > 1;
            long quantity = 0;
            Button less = null, more = null;
            less = WindowButton(panel, id + "Minus", "", "QuantityLess", 18, top + 25, 28, 28,
                () => { if (quantity > 1) Select(quantity - 1); });
            more = WindowButton(panel, id + "Plus", "", "QuantityMore", 198, top + 25, 28, 28,
                () => { if (quantity < maximum) Select(quantity + 1); });
            void Select(long value)
            {
                quantity = Math.Min(maximum, Math.Max(1L, value));
                field.SetTextWithoutNotify(quantity.ToString());
                less.interactable = quantity > 1;
                more.interactable = quantity < maximum;
                slider.SetValueWithoutNotify(maximum > 1 ? (float)((decimal)(quantity - 1) / (maximum - 1)) : 0);
                changed(quantity);
            }
            field.onEndEdit.AddListener(text => Select(long.TryParse(text, out var entered) ? entered : quantity));
            slider.onValueChanged.AddListener(value => Select(1 + (long)Math.Round((decimal)value * (maximum - 1))));
            Select(1);
        }
    }
}
