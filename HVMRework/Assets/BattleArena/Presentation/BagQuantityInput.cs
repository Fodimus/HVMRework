using System;
using BattleArena.Presentation.Core;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class BagQuantityInputComponent
    {

        readonly CampaignCanvas core;
        internal BagQuantityInputComponent(CampaignCanvas core) => this.core = core;
        internal void BagQuantityInput(RectTransform panel, string id, float top, long maximum, Action<long> changed)
        {
            var strip = core.GameWindowsPart.WindowArt(panel, "Price", 18, top, 208, 25);
            strip.name = id + "Quantity";
            strip.raycastTarget = true;
            var field = strip.gameObject.AddComponent<InputField>();
            field.targetGraphic = strip;
            field.textComponent = core.FirstEpisodePart.EpisodeModalText(strip.rectTransform, "Count", "", 5, 0, 96, 25, 12, TextAnchor.MiddleRight, FirstEpisodePart.EpisodeIce);
            field.textComponent.supportRichText = false;
            field.contentType = InputField.ContentType.IntegerNumber;
            field.characterLimit = 19;
            field.interactable = maximum > 0;
            core.FirstEpisodePart.EpisodeModalText(strip.rectTransform, "Maximum", "/ " + maximum, 105, 0, 99, 25, 12, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
            var slider = core.BagSaleView.QuantitySlider(panel, id + "Slider", top + 27);
            slider.interactable = maximum > 1;
            var selector = new QuantitySelector(maximum);
            var less = core.GameWindowsPart.WindowButton(panel, id + "Minus", "", "QuantityLess", 18, top + 25, 28, 28, selector.Decrease);
            var more = core.GameWindowsPart.WindowButton(panel, id + "Plus", "", "QuantityMore", 198, top + 25, 28, 28, selector.Increase);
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
