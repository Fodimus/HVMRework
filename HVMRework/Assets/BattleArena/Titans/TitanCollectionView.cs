using System;
using System.Globalization;
using BattleArena.Collection;
using BattleArena.Titans;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class TitanCollectionView
    {

        readonly CampaignView core;
        internal TitanCollectionView(CampaignView core) => this.core = core;
        internal         const int TitansPerPage = 12;
        internal         static string TitanNumber(double value) => value.ToString("0.##", CultureInfo.GetCultureInfo("ru-RU"));

        internal void TitanHall(string screenName, string profile)
        {
            core.Open(screenName);
            CampaignView.Picture(core.screen, "Hall", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Interface/SquadHall"), true);
            CampaignView.Box(core.screen, "Shade", 0, 86, CampaignView.Width, CampaignView.Height-86, new Color32(9, 17, 25, 120));
            core.TopBar("Коллекция титанов", profile, true);
        }

        public void ShowTitanGate(string profile, int level)
        {
            TitanHall("TitansLocked", profile);
            var panel = CampaignView.Box(core.screen, "Gate", 366, 317, 708, 150, CampaignView.Panel).rectTransform;
            core.Label(panel, "TitanGate", $"Открывается на {level}-м уровне команды", 28, 22, 652, 106,
                31, CampaignView.Gold, TextAnchor.MiddleCenter, true);
        }

        public void ShowTitanList(string profile, TitanEntry[] entries, string element, int page,
            Action<string> filter, Action<int> changePage, Action<TitanEntry> select)
        {
            TitanHall("TitanCollection", profile);
            void Tab(int index, string key)
            {
                core.ActionButton(core.screen, "TitanFilter"+(key==""?"all":key), TitanCollectionCatalog.ElementName(key),
                    40+index*226, 104, 220, 54, ()=>filter(key), true, key==element);
            }
            Tab(0, "");
            for (int i=0; i<TitanCollectionCatalog.Elements.Length; i++) Tab(i+1, TitanCollectionCatalog.Elements[i]);
            int lastPage = Math.Max(0, (entries.Length-1)/TitansPerPage);
            page = Mathf.Clamp(page, 0, lastPage);
            for (int i=0; i<TitansPerPage && page*TitansPerPage+i<entries.Length; i++)
            {
                var titan = entries[page*TitansPerPage+i];
                var tile = CampaignView.Box(core.screen, "Titan"+titan.Id, 40+(i%4)*342, 179+(i/4)*173, 332, 158, CampaignView.Panel);
                core.Portrait(tile.rectTransform, 12, 21, 116, titan.Fighter.LoadPortrait());
                core.Label(tile.rectTransform, "Name", titan.Name, 142, 18, 179, 78, 25, CampaignView.Paper, TextAnchor.MiddleLeft, true);
                core.Label(tile.rectTransform, "Element", TitanCollectionCatalog.ElementName(titan.Element), 142, 95, 179, 44, 20, CampaignView.Gold);
                CampaignView.ActionOn(tile, ()=>select(titan), true);
            }
            if (lastPage>0)
            {
                core.ActionButton(core.screen, "TitanPrev", "Предыдущая", 361, 726, 196, 52, ()=>changePage(page-1), page>0);
                core.ActionButton(core.screen, "TitanNext", "Следующая", 883, 726, 196, 52, ()=>changePage(page+1), page<lastPage);
            }
            core.Label(core.screen, "TitanPage", $"{entries.Length} титанов  ·  {page+1} / {lastPage+1}", 555, 726, 330, 52,
                24, CampaignView.Paper, TextAnchor.MiddleCenter, true);
        }

        public void ShowTitanCard(string profile, TitanEntry titan, int index, FighterCatalog fighters,
            Func<SkillAssignment, Texture2D> skillIcon, Action<int> change)
        {
            TitanHall("TitanCard", profile);
            var sidebar = CampaignView.Box(core.screen, "TitanProfile", 37, 111, 337, 652, CampaignView.Panel).rectTransform;
            core.Portrait(sidebar, 55, 41, 227, titan.Fighter.LoadPortrait());
            core.Label(sidebar, "TitanTitle", titan.Name, 14, 290, 309, 98, 33, CampaignView.Paper, TextAnchor.MiddleCenter, true);
            core.Label(sidebar, "TitanElement", TitanCollectionCatalog.ElementName(titan.Element),
                20, 400, 297, 60, 26, CampaignView.Gold, TextAnchor.MiddleCenter);
            core.ActionButton(core.screen, "TitanInfo", "Характеристики", 395, 112, 282, 55, ()=>change(-1), true, index<0);
            core.ActionButton(core.screen, "TitanSkills", "Навыки", 688, 112, 234, 55, ()=>change(0), true, index>=0);
            if (index<0)
            {
                var panel = CampaignView.Box(core.screen, "TitanStats", 395, 182, 1008, 581, CampaignView.Panel).rectTransform;
                core.Label(panel, "Title", "Базовые характеристики", 33, 12, 946, 69, 31, CampaignView.Gold, TextAnchor.MiddleLeft, true);
                var stats = new (string field, string name)[] {
                    ("HP", "Здоровье"), ("MP", "Энергия"), ("STRENGTH", "Сила"), ("AGILITY", "Ловкость"),
                    ("INTELLIGENCE", "Интеллект"), ("PHYSICAL_DAMAGE", "Физическая атака"),
                    ("MAGIC_STRENGTH", "Магическая сила"), ("PHYSICAL_ARMOR", "Броня"), ("MAGIC_RESISTANCE", "Сопротивление магии")
                };
                for (int i=0; i<stats.Length; i++)
                {
                    if (!titan.Fighter.UnitFields.TryGetNumber(stats[i].field, out var value)) continue;
                    float y = 87+i*52;
                    core.Label(panel, "StatName", stats[i].name, 38, y, 605, 44, 23, CampaignView.Muted);
                    core.Label(panel, "TitanStat"+stats[i].field, TitanNumber(value), 660, y, 305, 44, 25, CampaignView.Paper, TextAnchor.MiddleRight, true);
                }
                return;
            }
            var slots = titan.Fighter.AssignedSkills;
            var list = CampaignView.Box(core.screen, "TitanSkillList", 395, 182, 408, 581, CampaignView.Panel).rectTransform;
            for (int i=0; i<slots.Count; i++)
            {
                var slot = slots[i];
                if (!fighters.TryGetSkill(slot.SkillId, out var item)) continue;
                int chosen = i;
                var row = CampaignView.Box(list, "TitanSkill"+item.Id, 10, 10+79*i, 388, 71, i==index?CampaignView.Teal:CampaignView.PanelLight);
                CampaignView.Picture(row.rectTransform, "Icon", 8, 8, 55, 55, skillIcon(slot));
                core.Label(row.rectTransform, "Name", HeroSkillDetails.ReadName(titan.Fighter, item), 74, 4, 302, 63,
                    21, CampaignView.Paper, TextAnchor.MiddleLeft, true);
                CampaignView.ActionOn(row, ()=>change(chosen), true);
            }
            var selected = slots[index];
            if (!fighters.TryGetSkill(selected.SkillId, out var skill)) return;
            core.CastPreviewPart.AddCastPreviewButton(sidebar,36,513,265,titan.Id,skill.Id,skill.Id==titan.Fighter.BasicSkillId,
                titan.Name,HeroSkillDetails.ReadName(titan.Fighter,skill));
            var detail = CampaignView.Box(core.screen, "TitanSkillDetail", 814, 182, 589, 581, CampaignView.Panel).rectTransform;
            CampaignView.Picture(detail, "TitanSkillIcon", 23, 26, 84, 84, skillIcon(selected));
            core.Label(detail, "TitanSkillName", HeroSkillDetails.ReadName(titan.Fighter, skill), 124, 15, 440, 107,
                30, CampaignView.Gold, TextAnchor.MiddleLeft, true);
            var scroll = core.Scroll(detail, "TitanSkillBody", 22, 129, 551, 430, 430);
            float cursor = 0;
            void Paragraph(string name, string value, int size, Color color)
            {
                var t = core.Label(scroll.content, name, value, 5, cursor, 519, 60, size, color, TextAnchor.UpperLeft);
                t.resizeTextForBestFit = false;
                t.lineSpacing = 1.2f;
                float height = string.IsNullOrEmpty(value) ? 0 : Mathf.Ceil(t.preferredHeight)+4;
                t.rectTransform.sizeDelta = new Vector2(519,height);
                if (height>0) cursor+=height+15;
            }
            Paragraph("TitanSkillDescription",HeroSkillDetails.ReadDescription(skill),23,CampaignView.Paper);
            Paragraph("TitanSkillValues",TitanSkillNumbers.Read(titan.Fighter,selected,skill),21,CampaignView.Muted);
            scroll.content.sizeDelta = new Vector2(551,Mathf.Max(430,cursor));
            if (cursor>430)
            {
                var track = CampaignView.Box(detail,"TitanSkillBar",563,131,12,426,CampaignView.Navy);
                track.raycastTarget = true;
                var handle = CampaignView.Box(track.rectTransform,"Handle",0,0,12,65,CampaignView.Brass);
                CampaignView.Stretch(handle.rectTransform);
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
