using System;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class BagFragmentsView
    {

        readonly CampaignCanvas core;
        internal BagFragmentsView(CampaignCanvas core) => this.core = core;
        public void ShowBagFragments(ItemDefinition fragment, ItemDefinition product, Func<ItemDefinition, Texture2D> icon,
            EquipmentCraftingQuote quote, Action<int> confirm)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("BagFragments", "CraftFragments", 245, 275, () => core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel, "Title", "Изготовить", 31, 4, 183, 25, 14);
            core.FirstEpisodePart.EpisodeModalText(panel, "FragmentName", fragment.Name, 19, 47, 207, 16, 12);
            core.BagSaleView.InventoryIcon(panel, 53, 66, fragment, icon(fragment));
            core.GameWindowsPart.WindowArt(panel, "CraftArrow", 110, 76, 23, 23);
            core.BagSaleView.InventoryIcon(panel, 139, 66, product, icon(product));
            var material = quote.Ingredients[0];
            core.FirstEpisodePart.EpisodeModalText(panel, "Available", "В наличии:", 20, 117, 70, 14, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel, "MaterialStock", $"{material.Owned} / {material.Required}", 90, 117, 135, 14, 10, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(panel, "PriceOne", "Цена одного:", 20, 131, 70, 14, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel, "UnitCost", quote.GoldCost.ToString(), 90, 131, 135, 14, 10, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
            core.FirstEpisodePart.EpisodeModalText(panel, "Choose", "Выберите сколько изготовить", 13, 155, 219, 18, 11);

            int quantity = 0;
            var submit = core.GameWindowsPart.WindowButton(panel, "AssembleFragments", "", "Green", 13, 235, 219, 28, () => confirm(quantity));
            var total = panel.Find("AssembleFragmentsLabel").GetComponent<Text>();
            var coin = core.FirstEpisodePart.EpisodeArt(panel, "Coin", 0, 242, 14, 14);
            core.BagQuantityInputComponent.BagQuantityInput(panel, "Craft", 175, quote.MaximumFromStock, selected =>
            {
                quantity = (int)selected;
                long cost = (long)quantity * quote.GoldCost;
                total.text = quantity == 0 ? "Изготовить" : $"Изготовить {cost}";
                coin.gameObject.SetActive(quantity > 0);
                total.rectTransform.anchoredPosition = new Vector2(quantity > 0 ? 6 : 14, -235);
                float textWidth = total.preferredWidth * total.rectTransform.localScale.x;
                coin.rectTransform.anchoredPosition = new Vector2(117 + textWidth / 2, -242);
                submit.interactable = quantity > 0 && quote.CanCraft && cost <= quote.GoldOwned;
                total.color = submit.interactable ? Color.white : new Color32(255, 165, 156, 255);
            });
        }
    }
}
