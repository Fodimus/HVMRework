using System;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public void ShowBagFragments(ItemDefinition fragment, ItemDefinition product, Func<ItemDefinition, Texture2D> icon,
            EquipmentCraftingQuote quote, Action<int> confirm)
        {
            var panel = OpenGameWindow("BagFragments", "CraftFragments", 245, 275, () => BackRequested?.Invoke());
            EpisodeModalText(panel, "Title", "Изготовить", 31, 4, 183, 25, 14);
            EpisodeModalText(panel, "FragmentName", fragment.Name, 19, 47, 207, 16, 12);
            InventoryIcon(panel, 53, 66, fragment, icon(fragment));
            WindowArt(panel, "CraftArrow", 110, 76, 23, 23);
            InventoryIcon(panel, 139, 66, product, icon(product));
            var material = quote.Ingredients[0];
            EpisodeModalText(panel, "Available", "В наличии:", 20, 117, 70, 14, 10, TextAnchor.MiddleLeft);
            EpisodeModalText(panel, "MaterialStock", $"{material.Owned} / {material.Required}", 90, 117, 135, 14, 10, TextAnchor.MiddleLeft, EpisodeIce);
            EpisodeModalText(panel, "PriceOne", "Цена одного:", 20, 131, 70, 14, 10, TextAnchor.MiddleLeft);
            EpisodeModalText(panel, "UnitCost", quote.GoldCost.ToString(), 90, 131, 135, 14, 10, TextAnchor.MiddleLeft, EpisodeIce);
            EpisodeModalText(panel, "Choose", "Выберите сколько изготовить", 13, 155, 219, 18, 11);

            int quantity = 0;
            var submit = WindowButton(panel, "AssembleFragments", "", "Green", 13, 235, 219, 28, () => confirm(quantity));
            var total = panel.Find("AssembleFragmentsLabel").GetComponent<Text>();
            var coin = EpisodeArt(panel, "Coin", 0, 242, 14, 14);
            BagQuantityInput(panel, "Craft", 175, quote.MaximumFromStock, selected =>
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
