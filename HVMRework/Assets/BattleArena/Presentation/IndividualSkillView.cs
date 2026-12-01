using System;
using System.Globalization;
using System.Linq;
using BattleArena.Collection;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class HeroSkillLink
    {
        public int SkillId;
        public string Name;
        public Texture2D Icon;
        public int Slot,Level,UnlockRank,UpgradeGold;
        public bool CanTrain,Basic;
    }

    public sealed partial class CampaignView
    {
        public event Action<int> InspectSkillRequested;
        static readonly CultureInfo SkillNumberCulture = CultureInfo.GetCultureInfo("ru-RU");
        static string SkillNumber(double? value) => value?.ToString("0.####", SkillNumberCulture) ?? "—";

        void ShowSkillLinks(RectTransform parent, HeroSkillLink[] links, int x, int y, int width, int height, int selected = 0)
        {
            int step = selected > 0 ? 58 : 38;
            var list = Scroll(parent, "SkillLinks", x, y, width, height, links.Length * step);
            for (int i = 0; i < links.Length; i++)
            {
                var link = links[i];
                int size = step - 8;
                var tile = Box(list.content, "InspectSkill" + link.SkillId, 0, i * step, width - 4, step - 3,
                    link.SkillId == selected ? Teal : PanelLight);
                Picture(tile.rectTransform, "Icon", 4, 2, size, size, link.Icon);
                Label(tile.rectTransform, "Name", link.Name, size + 12, 0, width - size - 47, step - 4, selected > 0 ? 19 : 17, Paper);
                Label(tile.rectTransform, "Arrow", "›", width - 33, 0, 24, step - 4, 21, Gold, TextAnchor.MiddleCenter);
                ActionOn(tile, () => InspectSkillRequested?.Invoke(link.SkillId), true);
            }
        }

        public void ShowIndividualSkill(string profile, int unitId, string hero, Texture2D portrait, HeroSkillLink[] links,
            Texture2D icon, HeroSkillDetails skill)
        {
            HeroBackdrop("IndividualSkill", "Способности героя", profile);
            var identity = Box(screen, "SkillHeroPanel", 35, 110, 368, 657, Panel).rectTransform;
            Picture(identity, "Portrait", 18, 16, 78, 94, portrait, true);
            Label(identity, "HeroName", hero, 113, 13, 238, 87, 27, Paper, bold:true);
            ShowSkillLinks(identity, links, 15, 132, 342, 497, skill.SkillId);
            var detail = Box(screen, "SkillDetail", 421, 110, 981, 657, Navy).rectTransform;
            Picture(detail, "SkillIcon", 21, 14, 88, 88, icon);
            Label(detail, "SkillName", skill.Name, 131, 10, 647, 73, 33, Paper, bold:true);
            Label(detail, "SkillId", "№ " + skill.SkillId, 788, 8, 165, 35, 18, Muted, TextAnchor.MiddleRight);
            AddCastPreviewButton(detail, 744, 57, 212, unitId, skill.SkillId, skill.Basic, hero, skill.Name);
            string rank = skill.Basic ? "Обычная атака" : $"Ранг открытия {skill.OpeningRank}   ·   Начальный уровень {skill.InitialLevel}";
            Label(detail, "Opening", rank, 132, 77, 593, 40, 18, Muted);
            var scroll = Scroll(detail, "SkillBody", 17, 124, 948, 512, 512);
            var content = scroll.content;
            float y = 0;
            if (!string.IsNullOrEmpty(skill.Description))
            {
                var description = Label(content, "Description", skill.Description, 8, y, 905, 142, 22, Paper, TextAnchor.UpperLeft);
                float h = Mathf.Max(32, description.preferredHeight + 7);
                description.rectTransform.sizeDelta = new Vector2(905, h);
                y += h + 10;
            }
            string state = !skill.Owned ? "Герой не получен" : skill.Basic ? "Доступна" :
                skill.Unlocked ? "Текущий уровень навыка " + skill.ShownLevel : "Навык пока закрыт";
            if (!skill.Basic && !skill.Unlocked) state += "   ·   Значения с уровня открытия";
            Label(content, "SkillState", state, 8, y, 909, 45, 21, Gold, bold:true);
            y += 51;
            if (skill.EffectDuration.HasValue)
            {
                Label(content, "EffectDuration", "Базовая длительность эффекта · " + SkillNumber(skill.EffectDuration) + " с",
                    8, y, 905, 38, 20, Paper);
                y += 44;
            }
            if (skill.Parameters.Count > 0)
            {
                var head = Box(content, "Columns", 0, y, 925, 40, PanelLight).rectTransform;
                Label(head, "Parameter", "Параметр", 9, 0, 310, 40, 17, Muted);
                Label(head, "Base", "База", 365, 0, 111, 40, 17, Muted, TextAnchor.MiddleRight);
                if (!skill.Basic)
                {
                    Label(head, "Step", "За уровень", 490, 0, 128, 40, 17, Muted, TextAnchor.MiddleRight);
                    Label(head, "AtLevel", "Ур. " + skill.ShownLevel, 637, 0, 119, 40, 17, Muted, TextAnchor.MiddleRight);
                    if (skill.ComparisonLevel > 0)
                        Label(head, "AtNext", "Ур. " + skill.ComparisonLevel, 777, 0, 132, 40, 17, Muted, TextAnchor.MiddleRight);
                }
                y += 42;
                for (int i = 0; i < skill.Parameters.Count; i++)
                {
                    var parameter = skill.Parameters[i];
                    var row = Box(content, "Parameter" + i, 0, y, 925, 59, i % 2 == 0 ? Panel : PanelLight).rectTransform;
                    Label(row, "Name", parameter.Label, 9, 0, 346, 59, 17, Paper);
                    Label(row, "Base", SkillNumber(parameter.Base), 357, 0, 119, 59, 22, Paper, TextAnchor.MiddleRight);
                    if (!skill.Basic)
                    {
                        string step = (parameter.PerLevel > 0 ? "+" : "") + SkillNumber(parameter.PerLevel);
                        Label(row, "Step", step, 489, 0, 129, 59, 21, Muted, TextAnchor.MiddleRight);
                        Label(row, "AtLevel", SkillNumber(parameter.AtLevel), 637, 0, 119, 59, 22, Paper, TextAnchor.MiddleRight);
                        if (skill.ComparisonLevel > 0)
                            Label(row, "AtNext", SkillNumber(parameter.AtNextLevel), 777, 0, 132, 59, 22, Gold, TextAnchor.MiddleRight,true);
                    }
                    y += 61;
                }
                if (skill.Parameters.Any(p => !p.Base.HasValue || (!skill.Basic && !p.AtLevel.HasValue)))
                {
                    Label(content, "Partial", "Прочерк означает, что значение для этого уровня пока неизвестно.", 8, y, 910, 39, 17, Muted);
                    y += 43;
                }
            }
            if (!string.IsNullOrEmpty(skill.FormulaAttribute))
            {
                Label(content, "Attribute", skill.FormulaAttribute + " × " + SkillNumber(skill.AttributeMultiplier),
                    8, y, 902, 46, 21, Paper);
                y += 50;
            }
            content.sizeDelta = new Vector2(content.sizeDelta.x, Mathf.Max(512, y + 9));
        }
    }
}
