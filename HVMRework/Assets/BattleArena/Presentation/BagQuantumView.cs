using System;
using System.Collections;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class BagQuantumView
    {

        readonly CampaignCanvas core;
        internal BagQuantumView(CampaignCanvas core) => this.core = core;
        public  Action<int> QuantumHeroesRequested;

        internal void QuantumBar(RectTransform panel, QuantumRecipient recipient, float x, float y, float width, float height)
        {
            var bar = core.GameWindowsPart.WindowArt(panel, "Price", x, y, width, height).rectTransform;
            float filled = recipient.Required == 0 ? 1 : Mathf.Clamp01((float)recipient.Owned / recipient.Required);
            UiWidgets.Box(bar, "Progress", 2, 2, (width - 4) * filled, height - 4, new Color32(254, 113, 0, 255));
            bool legend = recipient.Hero.ClassType == 2;
            core.GameWindowsPart.WindowArt(panel, legend ? "LegendQuantumStone" : "QuantumStone", x - 3, y, height, height);
            string count = recipient.Required == 0 ? $"MAX (+{recipient.Owned})" : $"{recipient.Owned}/{recipient.Required}";
            core.FirstEpisodePart.EpisodeModalText(bar, "StoneProgress", count, height - 5, 0, width-height+4, height, 9);
        }

        public void ShowQuantumHeroes(QuantumRecipient[] recipients, Func<int, Texture2D> portrait, Action<QuantumRecipient> select)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("QuantumHeroes", "QuantumHeroes", 426, 280, () => core.BackRequested?.Invoke());
            core.FirstEpisodePart.EpisodeModalText(panel, "Title", "Обмен квантов", 32, 4, 362, 25, 14);
            core.FirstEpisodePart.EpisodeModalText(panel, "Prompt", "Выберите героя, кванты которого хотите получить.", 18, 41, 390, 26, 11);
            var list = core.UiWidgets.Scroll(panel, "QuantumRecipients", 13, 68, 413, 205, 56 * ((recipients.Length + 2) / 3));
            if (recipients.Length == 0)
                core.FirstEpisodePart.EpisodeModalText(panel, "QuantumEmpty", "Нет открытых героев подходящей особенности.", 22, 132, 382, 30, 12);
            for (int i = 0; i < recipients.Length; i++)
            {
                var row = recipients[i];
                int id = row.Hero.UnitId;
                var cell = core.GameWindowsPart.WindowArt(list.content, "QuantumHeroCell", i % 3 * 135, i / 3 * 56, 130, 52);
                var rect = cell.rectTransform;
                UiWidgets.Picture(rect, "Portrait", 3, 5, 44, 44, portrait(id), true);
                core.FirstEpisodePart.EpisodeArt(rect, "HeroFrame", 1, 4, 48, 47);
                core.FirstEpisodePart.EpisodeModalText(rect, "Level", row.Progress.level.ToString(), 1, 34, 46, 14, 9, TextAnchor.MiddleRight);
                core.FirstEpisodePart.EpisodeModalText(rect, "HeroName", row.Hero.Name, 52, 3, 71, 26, 10);
                QuantumBar(rect, row, 52, 31, 71, 15);
                core.FirstEpisodePart.EpisodeClick(rect, "QuantumHero" + id, 0, 0, 130, 52, () => select(row), face: cell);
            }
        }

        public void ShowQuantumExchange(ItemDefinition source, ItemDefinition product, QuantumRecipient hero, long stock,
            Func<ItemDefinition, Texture2D> icon, Func<long, bool> confirm)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("QuantumExchange", "ExchangeQuanta", 245, 241, () => core.BackRequested?.Invoke(), "QuantumHeroes");
            core.FirstEpisodePart.EpisodeModalText(panel, "Title", "Обмен квантов", 30, 4, 185, 25, 14);
            var caption = core.FirstEpisodePart.EpisodeModalText(panel, "QuantumProductName", $"Получить кванты героя <color=#0fe7ff>{product.Name}</color>",
                0, 40, 245, 16, 10);
            caption.supportRichText = true;
            core.BagSaleView.InventoryIcon(panel, 53, 58, source, icon(source));
            core.GameWindowsPart.WindowArt(panel, "CraftArrow", 112, 69, 23, 23);
            core.BagSaleView.InventoryIcon(panel, 145, 58, product, icon(product));
            var spent = core.FirstEpisodePart.EpisodeModalText(panel, "QuantumSpent", "", 52, 85, 51, 17, 10, TextAnchor.MiddleRight);
            var received = core.FirstEpisodePart.EpisodeModalText(panel, "QuantumReceived", "", 145, 85, 51, 17, 10, TextAnchor.MiddleRight);
            QuantumBar(panel, hero, 145, 102, 51, 13);
            core.FirstEpisodePart.EpisodeModalText(panel, "Choose", "Выберите, сколько обменять", 13, 120, 219, 18, 11);
            long quantity = 1;
            core.BagQuantityInputComponent.BagQuantityInput(panel, "Exchange", 141, stock, value =>
            {
                quantity = value;
                spent.text = received.text = "×" + value;
            });
            core.GameWindowsPart.WindowButton(panel, "ConfirmQuantumExchange", "Обменять", "Green", 13, 202, 219, 28, () =>
            {
                var start = panel.TransformPoint(new Vector3(170.5f, -81));
                if (confirm(quantity)) FlyReceivedQuantum(product, icon(product), start, cancel: core.destroyCancellationToken).Forget();
            });
        }

        internal async UniTask FlyReceivedQuantum(ItemDefinition product, Texture2D icon, Vector3 start, CancellationToken cancel)
        {
            var reward = UiWidgets.Area(core.screen, "ReceivedQuantum", 0, 0, 51, 46);
            reward.pivot = new Vector2(.5f, .5f);
            reward.localScale = Vector3.one * FirstEpisodePart.EpisodeScale;
            reward.position = start;
            var group = reward.gameObject.AddComponent<CanvasGroup>();
            group.interactable = group.blocksRaycasts = false;
            core.BagSaleView.InventoryIcon(reward, 0, 0, product, icon);
            var end = core.screen.TransformPoint(new Vector3(0, core.screen.rect.yMin - 50 * FirstEpisodePart.EpisodeScale));
            for (var layer = core.screen; layer; layer = GameWindowsPart.OriginOf(layer))
            {
                if (layer.Find("CityHeroes") is RectTransform target)
                {
                    end = target.TransformPoint(target.rect.center);
                    break;
                }
            }
            var lift = core.screen.TransformVector(Vector3.up * (50 * FirstEpisodePart.EpisodeScale));
            float began = Time.unscaledTime;
            while (reward)
            {
                float elapsed = Time.unscaledTime - began;
                float t = Mathf.Clamp01(elapsed / .8f);
                reward.position = Vector3.Lerp(start, end, t) + lift * (4 * t * (1 - t));
                group.alpha = Mathf.Clamp01((.8f - elapsed) / .05f);
                if (t >= 1) { global::UnityEngine.Object.Destroy(reward.gameObject); return; }
                await Frames.Next(cancel);
            }
        }
    }
}
