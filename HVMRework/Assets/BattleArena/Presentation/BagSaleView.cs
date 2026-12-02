using System;
using System.Globalization;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class BagSaleView
    {

        readonly CampaignCanvas core;
        internal BagSaleView(CampaignCanvas core) => this.core = core;
        public  Action BagRequested;
        public event Action<int> BagSelected, BagSaleRequested, BagPotionRequested, BagFragmentsRequested;
        public event Action<BagSaleQuote, long> BagSaleConfirmed;
        public event Action<InventoryCategory> BagTabRequested;
        internal ScrollRect inventoryScroll;
        internal InventoryCategory lastBagTab;
        public void ResetBagPosition() => inventoryScroll = null;

        internal float BagPosition(InventoryCategory category)
        {
            float position = inventoryScroll && lastBagTab == category ? inventoryScroll.verticalNormalizedPosition : 1;
            inventoryScroll = null;
            lastBagTab = category;
            return Mathf.Clamp01(position);
        }

        public bool BagRelicsUnlocked { get; set; }

        internal void DrawBagTabs(RectTransform window, InventoryCategory selected)
        {
            float width=441f/(BagRelicsUnlocked?7:6);
            int index=0;
            void Tab(InventoryCategory category,string name)
            {
                core.GameWindowsPart.WindowButton(window,"BagTab"+category,name,category==selected?"TabActive":"Tab",
                    8+index++*width,5,width,27,()=>BagTabRequested?.Invoke(category));
            }
            Tab(InventoryCategory.Equipment,"Снаряжение");
            Tab(InventoryCategory.Scrolls,"Свитки");
            Tab(InventoryCategory.Quanta,"Кванты");
            Tab(InventoryCategory.Items,"Предметы");
            Tab(InventoryCategory.Fragments,"Фрагменты");
            if(BagRelicsUnlocked)Tab(InventoryCategory.Relics,"Реликвии");
            Tab(InventoryCategory.Runes,"Руны");
        }

        public void ShowBag(InventoryCategory category, BagSaleQuote[] rows, BagSaleQuote selected,
            Func<ItemDefinition, Texture2D> icon, string notice, Func<int, bool> hasFragmentRecipe)
        {
            float scrollPosition = BagPosition(category);
            var window = core.GameWindowsPart.OpenGameWindow("Backpack", selected == null ? "BagEmpty" : "Bag", 480, 318,
                () => core.BackRequested?.Invoke());
            DrawBagTabs(window,category);
            if (selected == null)
            {
                core.FirstEpisodePart.EpisodeModalText(window, "Empty", category == InventoryCategory.Runes ? "Руны отсутствуют" : "Нет предметов", 13, 100, 454, 80, 14);
                if (!string.IsNullOrEmpty(notice)) core.FirstEpisodePart.EpisodeModalText(window, "Notice", notice, 20, 204, 440, 40, 12);
                return;
            }
            inventoryScroll = core.UiWidgets.Scroll(window, "Stacks", 13, 39, 240, 262, 12 + (rows.Length+3)/4 * 50);
            RectTransform detail = null;
            GameObject currentHighlight = null;
            void Select(BagSaleQuote row, GameObject highlight, string message)
            {
                if (currentHighlight) currentHighlight.SetActive(false);
                highlight.SetActive(true);
                currentHighlight = highlight;
                if (detail)
                {
                    detail.gameObject.SetActive(false);
                    global::UnityEngine.Object.Destroy(detail.gameObject);
                }
                detail = UiWidgets.Area(window, "BagDetail", 260, 45, 199, 252);
                DrawBagDetail(detail, row, icon, message, hasFragmentRecipe(row.ItemId));
            }
            for (int i = 0; i < rows.Length; i++)
            {
                var row = rows[i];
                float x = 7 + i % 4 * 55, y = 8 + i / 4 * 50;
                GameObject highlight = null;
                var tile = core.FirstEpisodePart.EpisodeClick(inventoryScroll.content, "BagStack"+row.ItemId, x, y, 51, 46, () =>
                {
                    if (currentHighlight == highlight) return;
                    BagSelected?.Invoke(row.ItemId);
                    Select(row, highlight, null);
                }).GetComponent<RectTransform>();
                var selection = InventoryCategories.Of(row.Item) == InventoryCategory.Quanta
                    ? core.GameWindowsPart.WindowArt(tile, "QuantumSelection", .2f, -4.6f, 47.6f, 53.2f)
                    : core.FirstEpisodePart.EpisodeArt(tile, "ItemMask", -9.6f, -8.1f, 69.9f, 63);
                selection.name = "Selection";
                selection.color = new Color32(0,234,220,255);
                highlight = selection.gameObject;
                highlight.SetActive(false);
                InventoryIcon(tile, 0, 0, row.Item, icon(row.Item));
                if (row.Owned > 1)
                    core.FirstEpisodePart.EpisodeModalText(tile, "Count", "x"+row.Owned, 2, 27, 49, 19, 14, TextAnchor.LowerRight,
                        row.Item?.Category == 23 || QuantumArtRules.OwnerClass(row.Item) is 2 or 3 ? BagLegendColor : Color.white);
                if (row.ItemId == selected.ItemId) Select(row, highlight, notice);
            }
            inventoryScroll.verticalNormalizedPosition = scrollPosition;
        }

        internal void DrawBagDetail(RectTransform detail, BagSaleQuote selected, Func<ItemDefinition,Texture2D> icon,
            string notice, bool hasFragmentRecipe)
        {
            InventoryIcon(detail, 0, 0, selected.Item, icon(selected.Item));
            core.FirstEpisodePart.EpisodeModalText(detail,"Name", selected.Item?.Name ?? $"Предмет {selected.ItemId}",
                60, 0, 136, 20, 14, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail, "Available", "В наличии:", 60, 22, 80, 20, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail, "Owned", selected.Owned.ToString(), 142, 22, 54, 20, 10, TextAnchor.MiddleLeft, BagAmountColor);
            if (selected.Item?.IsUniversalQuantum == true)
            {
                core.FirstEpisodePart.EpisodeModalText(detail, "QuantumTagLabel", "Особенность:", 60, 38, 82, 20, 10, TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(detail, "QuantumTag", BattleArena.Collection.HeroSkillDetails.TagName(selected.Item.QuantumTag).ToLowerInvariant(),
                    142, 38, 54, 20, 10, TextAnchor.MiddleLeft, FirstEpisodePart.EpisodeIce);
            }
            int experience = global::BattleArena.Progression.HeroPotions.PotionExperience(selected.ItemId);
            DrawBagDescription(detail, selected.Item, !string.IsNullOrEmpty(notice));
            if (!string.IsNullOrEmpty(notice))
                core.FirstEpisodePart.EpisodeModalText(detail, "Notice", notice, 3, 142, 191, 45, 10, TextAnchor.LowerLeft, CampaignCanvas.Gold);
            if (experience > 0)
                core.GameWindowsPart.WindowButton(detail, "BagUse", "Использовать", "Green", 0, 190, 199, 28,
                    () => BagPotionRequested?.Invoke(selected.ItemId));
            else if (hasFragmentRecipe)
                core.GameWindowsPart.WindowButton(detail, "BagCraft", "Изготовить", "Green", 0, 190, 199, 28,
                    () => BagFragmentsRequested?.Invoke(selected.ItemId));
            else if (selected.Item?.IsUniversalQuantum == true)
                core.GameWindowsPart.WindowButton(detail, "BagQuantum", "Выбрать героя", "Green", 40, 120, 119, 28,
                    () => core.BagQuantumView.QuantumHeroesRequested?.Invoke(selected.ItemId));
            if (selected.Item != null && !selected.Item.CanOfferBagSale) return;
            core.GameWindowsPart.WindowArt(detail,"Price",0,227,107,26);
            core.FirstEpisodePart.EpisodeModalText(detail,"PriceTitle","Цена",4,232,40,15,10,TextAnchor.MiddleRight);
            var price = core.FirstEpisodePart.EpisodeModalText(detail,"UnitPrice",selected.UnitPrice.ToString(),46,232,43,15,10,
                TextAnchor.MiddleLeft,BagAmountColor);
            core.FirstEpisodePart.EpisodeArt(detail,"Coin",48+Mathf.Min(43,price.preferredWidth*price.rectTransform.localScale.x),232,13,13);
            core.GameWindowsPart.WindowButton(detail,"BagSell","Продать","Blue",109,226,90,28,
                () => BagSaleRequested?.Invoke(selected.ItemId), selected.Maximum > 0);
        }

        internal 
        static readonly Color BagLegendColor = new Color32(255,226,29,255);
        internal         static readonly Color BagAmountColor = new Color32(15,231,255,255);
        internal         static readonly string[] BagStatOrder =
        {
            "STRENGTH", "INTELLIGENCE", "AGILITY", "PHYSICAL_DAMAGE", "MAGIC_STRENGTH",
            "PHYSICAL_ARMOR", "MAGIC_RESISTANCE", "PHYSICAL_CRIT", "MAGICAL_CRIT", "HP"
        };

        internal void DrawBagDescription(RectTransform detail, ItemDefinition item, bool hasNotice)
        {
            float height = item?.IsUniversalQuantum == true ? 56 : hasNotice ? 82 : 122;
            var scroller = core.UiWidgets.Scroll(detail,"DescriptionScroll",0,60,195,height,height);
            float used = 0;
            if (item?.Category is 1 or 6)
            {
                foreach (string key in BagStatOrder)
                {
                    float value = item.GetStat(key);
                    if (value == 0) continue;
                    core.FirstEpisodePart.EpisodeModalText(scroller.content,"Stat"+key,EquipmentEnchantView.StatLabel(key),10,4+used,125,18,10,TextAnchor.MiddleLeft);
                    core.FirstEpisodePart.EpisodeModalText(scroller.content,"Value"+key,value.ToString("+0.##;-0.##;0",CultureInfo.InvariantCulture),
                        150,4+used,35,18,10,TextAnchor.MiddleLeft,new Color32(36,213,64,255));
                    used += 18;
                }
                used += 4;
            }
            else
            {
                var label = core.FirstEpisodePart.EpisodeModalText(scroller.content,"Description",item?.Description,5,0,190,height,10,TextAnchor.UpperLeft);
                label.resizeTextForBestFit = false;
                used = label.preferredHeight * label.rectTransform.localScale.y;
                label.rectTransform.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,
                    Mathf.Max(height,used)/label.rectTransform.localScale.y);
            }
            scroller.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical, Mathf.Max(height, used));
        }

        internal 
        static Color BagFrameColor(int quality) => quality switch
        {
            1 => new Color32(150,150,150,255), 2 => new Color32(145,255,28,255),
            3 => new Color32(67,209,255,255), 4 => new Color32(255,66,255,255),
            5 => new Color32(255,134,26,255), 6 => new Color32(255,36,0,255),
            7 => new Color32(255,215,0,255), 8 => new Color32(241,139,246,255), _ => Color.white
        };

        internal void InventoryIcon(RectTransform parent, float x, float y, ItemDefinition item, Texture2D icon)
        {
            if (InventoryCategories.Of(item) == InventoryCategory.Quanta)
            {
                int tier = QuantumArtRules.OwnerClass(item);
                bool special = item.Category == 23 || tier is 2 or 3;
                var stone = core.GameWindowsPart.WindowArt(parent, "QuantumMask", x+7, y+3, 33, 38);
                stone.gameObject.AddComponent<Mask>().showMaskGraphic = false;
                UiWidgets.Picture(stone.rectTransform, "StonePortrait", 0, 0, 33, 38, icon, true);
                var frame = core.GameWindowsPart.WindowArt(parent, special ? "LegendQuantumFrame" : "QuantumFrame", x+5, y, 41, 46);
                frame.color = special ? BagLegendColor : BagFrameColor(item.Quality);
                string badge = item.Category switch
                {
                    14 => "PetStoneBadge", 16 => special ? "LegendTitanStoneBadge" : "TitanStoneBadge", 23 => "LegendStoneBadge",
                    _ => tier == 3 ? "UniqueStoneBadge" : special ? "LegendStoneBadge" : "QuantumStone"
                };
                core.GameWindowsPart.WindowArt(parent,badge,x+3,y+4,18,18);
                return;
            }
            var mask = core.FirstEpisodePart.EpisodeArt(parent, "ItemMask", x, y, 51, 46);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            UiWidgets.Box(mask.rectTransform, "ItemBase", 0, 0, 51, 46, CampaignCanvas.PanelLight);
            UiWidgets.Picture(mask.rectTransform, "Icon", 0, 0, 51, 46, icon, true);
            core.FirstEpisodePart.EpisodeArt(parent, "ItemFrame", x, y, 51, 46).color = BagFrameColor(item?.Quality ?? 0);
            if (item?.Category == 3) core.FirstEpisodePart.EpisodeArt(parent, "ScrollType", x+3, y+4, 18, 18);
            if (item?.Category == 2) core.GameWindowsPart.WindowArt(parent, "FragmentType", x+3, y+4, 18, 18);
        }

        public void ShowBagSale(string profile, BagSaleQuote quote, Texture2D icon)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("ItemSale", "Sale", 245, 221, () => core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel, "Title", "Продать", 32, 4, 181, 25, 14);
            InventoryIcon(panel, 19, 47, quote.Item, icon);
            core.FirstEpisodePart.EpisodeModalText(panel, "Name", quote.Item.Name, 83, 46, 132, 17, 12, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel, "Available", $"В наличии:   {quote.Owned}", 83, 63, 143, 16, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel, "UnitPrice", $"Цена одного:   {quote.UnitPrice}", 83, 79, 143, 15, 10, TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(panel,"Choose","Выберите сколько продать",13,99,219,20,11);
            long quantity = 1;
            core.GameWindowsPart.WindowArt(panel,"Price",18,121,208,25);
            var count = core.FirstEpisodePart.EpisodeModalText(panel, "SaleCount", "", 18, 121, 208, 25, 12, color: FirstEpisodePart.EpisodeIce);
            core.GameWindowsPart.WindowButton(panel, "ConfirmSale", "", "Green", 13, 180, 219, 28,
                () => BagSaleConfirmed?.Invoke(quote, quantity));
            var total = panel.Find("ConfirmSaleLabel").GetComponent<Text>();
            total.name = "SaleTotal";
            var slider = QuantitySlider(panel, "SaleSlider", 148);
            Button less = null, more = null;
            void SelectQuantity(long value)
            {
                quantity = Math.Max(1, Math.Min(quote.Maximum, value));
                count.text = quantity.ToString();
                total.text = $"Продать за {checked(quantity * quote.UnitPrice)} золота";
                less.interactable = quantity > 1;
                more.interactable = quantity < quote.Maximum;
                slider.SetValueWithoutNotify(quote.Maximum == 1 ? 0 :
                    (float)((decimal)(quantity - 1) / (quote.Maximum - 1)));
            }
            less = core.GameWindowsPart.WindowButton(panel, "SaleMinus", "", "QuantityLess", 18, 146, 28, 28,
                () => { if (quantity > 1) SelectQuantity(quantity - 1); });
            more = core.GameWindowsPart.WindowButton(panel, "SalePlus", "", "QuantityMore", 198, 146, 28, 28,
                () => { if (quantity < quote.Maximum) SelectQuantity(quantity + 1); });
            slider.interactable = quote.Maximum > 1;
            slider.onValueChanged.AddListener(normalized =>
                SelectQuantity(1L + (long)Math.Round((decimal)normalized * (quote.Maximum - 1), MidpointRounding.AwayFromZero)));
            SelectQuantity(1);
        }

        internal Slider QuantitySlider(RectTransform panel, string id, float y)
        {
            var surface = UiWidgets.Box(panel, id, 49, y, 147, 24, Color.clear);
            surface.raycastTarget = true;
            core.GameWindowsPart.WindowArt(surface.rectTransform, "QuantityTrack", 0, 0, 147, 24);
            var fill = core.GameWindowsPart.WindowArt(surface.rectTransform, "QuantityFill", 0, 0, 147, 24);
            fill.rectTransform.offsetMin = fill.rectTransform.offsetMax = Vector2.zero;
            var travel = UiWidgets.Area(surface.rectTransform, "HandleArea", 12, 0, 123, 24);
            var handle = core.GameWindowsPart.WindowArt(travel, "QuantityHandle", 0, 0, 24, 24);
            handle.rectTransform.pivot = new Vector2(.5f, .5f);
            handle.rectTransform.anchorMin = Vector2.zero;
            handle.rectTransform.anchorMax = Vector2.up;
            handle.rectTransform.sizeDelta = new Vector2(24, 0);
            handle.rectTransform.anchoredPosition = Vector2.zero;
            var slider = surface.gameObject.AddComponent<Slider>();
            slider.fillRect = fill.rectTransform;
            slider.handleRect = handle.rectTransform;
            slider.targetGraphic = handle;
            return slider;
        }
    }
}
