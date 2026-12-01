using System;
using BattleArena.Presentation.Core;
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
            var selector = new QuantitySelector(maximum);
            var less = WindowButton(panel, id + "Minus", "", "QuantityLess", 18, top + 25, 28, 28, selector.Decrease);
            var more = WindowButton(panel, id + "Plus", "", "QuantityMore", 198, top + 25, 28, 28, selector.Increase);
            selector.Changed += quantity =>
            {
                field.SetTextWithoutNotify(selector.Text);
                less.interactable = selector.CanDecrease;
                more.interactable = selector.CanIncrease;
                slider.SetValueWithoutNotify(selector.SliderValue);
                changed(quantity);
            };
            field.onEndEdit.AddListener(selector.Type);
            slider.onValueChanged.AddListener(selector.Slide);
            selector.Select(1);
        }
    }
}
