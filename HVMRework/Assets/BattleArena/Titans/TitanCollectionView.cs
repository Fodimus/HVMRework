using System;
using System.Globalization;
using BattleArena.Collection;
using BattleArena.Titans;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        const int TitansPerPage = 12;
        static string TitanNumber(double value) => value.ToString("0.##", CultureInfo.GetCultureInfo("ru-RU"));

        void TitanHall(string screenName, string profile)
        {
            Open(screenName);
            Picture(screen, "Hall", 0, 0, Width, Height, Art("Interface/SquadHall"), true);
            Box(screen, "Shade", 0, 86, Width, Height-86, new Color32(9, 17, 25, 120));
            TopBar("Коллекция титанов", profile, true);
        }

        public void ShowTitanGate(string profile, int level)
        {
            TitanHall("TitansLocked", profile);
            var panel = Box(screen, "Gate", 366, 317, 708, 150, Panel).rectTransform;
            Label(panel, "TitanGate", $"Открывается на {level}-м уровне команды", 28, 22, 652, 106,
                31, Gold, TextAnchor.MiddleCenter, true);
        }

        public void ShowTitanList(string profile, TitanEntry[] entries, string element, int page,
            Action<string> filter, Action<int> changePage, Action<TitanEntry> select)
        {
            TitanHall("TitanCollection", profile);
            void Tab(int index, string key)
            {
                ActionButton(screen, "TitanFilter"+(key==""?"all":key), TitanCollectionCatalog.ElementName(key),
                    40+index*226, 104, 220, 54, ()=>filter(key), true, key==element);
            }
            Tab(0, "");
            for (int i=0; i<TitanCollectionCatalog.Elements.Length; i++) Tab(i+1, TitanCollectionCatalog.Elements[i]);
            int lastPage = Math.Max(0, (entries.Length-1)/TitansPerPage);
            page = Mathf.Clamp(page, 0, lastPage);
            for (int i=0; i<TitansPerPage && page*TitansPerPage+i<entries.Length; i++)
            {
                var titan = entries[page*TitansPerPage+i];
                var tile = Box(screen, "Titan"+titan.Id, 40+(i%4)*342, 179+(i/4)*173, 332, 158, Panel);
                Portrait(tile.rectTransform, 12, 21, 116, titan.Fighter.LoadPortrait());
                Label(tile.rectTransform, "Name", titan.Name, 142, 18, 179, 78, 25, Paper, TextAnchor.MiddleLeft, true);
                Label(tile.rectTransform, "Element", TitanCollectionCatalog.ElementName(titan.Element), 142, 95, 179, 44, 20, Gold);
                ActionOn(tile, ()=>select(titan), true);
            }
            if (lastPage>0)
            {
                ActionButton(screen, "TitanPrev", "Предыдущая", 361, 726, 196, 52, ()=>changePage(page-1), page>0);
                ActionButton(screen, "TitanNext", "Следующая", 883, 726, 196, 52, ()=>changePage(page+1), page<lastPage);
            }
            Label(screen, "TitanPage", $"{entries.Length} титанов  ·  {page+1} / {lastPage+1}", 555, 726, 330, 52,
                24, Paper, TextAnchor.MiddleCenter, true);
        }

        public void ShowTitanCard(string profile, TitanEntry titan, int index, FighterCatalog fighters,
            Func<SkillAssignment, Texture2D> skillIcon, Action<int> change)
        {
            TitanHall("TitanCard", profile);
            var sidebar = Box(screen, "TitanProfile", 37, 111, 337, 652, Panel).rectTransform;
            Portrait(sidebar, 55, 41, 227, titan.Fighter.LoadPortrait());
            Label(sidebar, "TitanTitle", titan.Name, 14, 290, 309, 98, 33, Paper, TextAnchor.MiddleCenter, true);
            Label(sidebar, "TitanElement", TitanCollectionCatalog.ElementName(titan.Element),
                20, 400, 297, 60, 26, Gold, TextAnchor.MiddleCenter);
            ActionButton(screen, "TitanInfo", "Характеристики", 395, 112, 282, 55, ()=>change(-1), true, index<0);
            ActionButton(screen, "TitanSkills", "Навыки", 688, 112, 234, 55, ()=>change(0), true, index>=0);
            if (index<0)
            {
                var panel = Box(screen, "TitanStats", 395, 182, 1008, 581, Panel).rectTransform;
                Label(panel, "Title", "Базовые характеристики", 33, 12, 946, 69, 31, Gold, TextAnchor.MiddleLeft, true);
                var stats = new (string field, string name)[] {
                    ("HP", "Здоровье"), ("MP", "Энергия"), ("STRENGTH", "Сила"), ("AGILITY", "Ловкость"),
                    ("INTELLIGENCE", "Интеллект"), ("PHYSICAL_DAMAGE", "Физическая атака"),
                    ("MAGIC_STRENGTH", "Магическая сила"), ("PHYSICAL_ARMOR", "Броня"), ("MAGIC_RESISTANCE", "Сопротивление магии")
                };
                for (int i=0; i<stats.Length; i++)
                {
                    if (!titan.Fighter.UnitFields.TryGetNumber(stats[i].field, out var value)) continue;
                    float y = 87+i*52;
                    Label(panel, "StatName", stats[i].name, 38, y, 605, 44, 23, Muted);
                    Label(panel, "TitanStat"+stats[i].field, TitanNumber(value), 660, y, 305, 44, 25, Paper, TextAnchor.MiddleRight, true);
                }
                return;
            }
            var slots = titan.Fighter.AssignedSkills;
            var list = Box(screen, "TitanSkillList", 395, 182, 408, 581, Panel).rectTransform;
            for (int i=0; i<slots.Count; i++)
            {
                var slot = slots[i];
                if (!fighters.TryGetSkill(slot.SkillId, out var item)) continue;
                int chosen = i;
                var row = Box(list, "TitanSkill"+item.Id, 10, 10+79*i, 388, 71, i==index?Teal:PanelLight);
                Picture(row.rectTransform, "Icon", 8, 8, 55, 55, skillIcon(slot));
                Label(row.rectTransform, "Name", HeroSkillDetails.ReadName(titan.Fighter, item), 74, 4, 302, 63,
                    21, Paper, TextAnchor.MiddleLeft, true);
                ActionOn(row, ()=>change(chosen), true);
            }
            var selected = slots[index];
            if (!fighters.TryGetSkill(selected.SkillId, out var skill)) return;
            AddCastPreviewButton(sidebar,36,513,265,titan.Id,skill.Id,skill.Id==titan.Fighter.BasicSkillId,
                titan.Name,HeroSkillDetails.ReadName(titan.Fighter,skill));
            var detail = Box(screen, "TitanSkillDetail", 814, 182, 589, 581, Panel).rectTransform;
            Picture(detail, "TitanSkillIcon", 23, 26, 84, 84, skillIcon(selected));
            Label(detail, "TitanSkillName", HeroSkillDetails.ReadName(titan.Fighter, skill), 124, 15, 440, 107,
                30, Gold, TextAnchor.MiddleLeft, true);
            var scroll = Scroll(detail, "TitanSkillBody", 22, 129, 551, 430, 430);
            float cursor = 0;
            void Paragraph(string name, string value, int size, Color color)
            {
                var t = Label(scroll.content, name, value, 5, cursor, 519, 60, size, color, TextAnchor.UpperLeft);
                t.resizeTextForBestFit = false;
                t.lineSpacing = 1.2f;
                float height = string.IsNullOrEmpty(value) ? 0 : Mathf.Ceil(t.preferredHeight)+4;
                t.rectTransform.sizeDelta = new Vector2(519,height);
                if (height>0) cursor+=height+15;
            }
            Paragraph("TitanSkillDescription",HeroSkillDetails.ReadDescription(skill),23,Paper);
            Paragraph("TitanSkillValues",TitanSkillNumbers.Read(titan.Fighter,selected,skill),21,Muted);
            scroll.content.sizeDelta = new Vector2(551,Mathf.Max(430,cursor));
            if (cursor>430)
            {
                var track = Box(detail,"TitanSkillBar",563,131,12,426,Navy);
                track.raycastTarget = true;
                var handle = Box(track.rectTransform,"Handle",0,0,12,65,Brass);
                Stretch(handle.rectTransform);
                handle.raycastTarget = true;
                var bar = track.gameObject.AddComponent<Scrollbar>();
                bar.targetGraphic=handle;
                bar.handleRect=handle.rectTransform;
                bar.direction=Scrollbar.Direction.BottomToTop;
                scroll.verticalScrollbar=bar;
            }
            scroll.verticalNormalizedPosition=1;
        }
    }
}
