using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;

namespace BattleArena.Presentation
{
    public enum PetTab { Map, Collection, Spheres }

    internal sealed class PetAssignmentView
    {

        readonly CampaignView core;
        internal PetAssignmentView(CampaignView core) => this.core = core;
        internal         static PetMapArt petMapArt;
        internal         readonly List<(Text label, string prefix, long timestamp)> petTimers = new List<(Text, string, long)>();

        internal void PetHeader(PetTab tab, string wallet, string notice, Action<PetTab> navigate)
        {
            petTimers.Clear();
            core.Open("Pets");
            CampaignView.Picture(core.screen, "PetBackdrop", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Pets/Assignments"), true);
            CampaignView.Box(core.screen, "Shade", 0, 0, CampaignView.Width, CampaignView.Height, new Color32(9, 18, 27, 227));
            core.TopBar("Питомцы", wallet, true);
            core.ActionButton(core.screen, "PetMapTab", "Поручения", 34, 99, 211, 54, () => navigate(PetTab.Map), true, tab == PetTab.Map);
            core.ActionButton(core.screen, "PetCollectionTab", "Коллекция", 253, 99, 211, 54, () => navigate(PetTab.Collection), true, tab == PetTab.Collection);
            core.ActionButton(core.screen, "PetSpheresTab", "Призыв", 472, 99, 211, 54, () => navigate(PetTab.Spheres), true, tab == PetTab.Spheres);
            if (!string.IsNullOrEmpty(notice))
                core.Label(core.screen, "PetNotice", notice, 704, 93, 699, 66, 21, CampaignView.Gold, TextAnchor.MiddleRight);
        }

        public void ShowPetLocked(string profile, int level)
        {
            petTimers.Clear();
            core.Open("Pets");
            CampaignView.Picture(core.screen, "PetMapBackdrop", 0, 0, CampaignView.Width, CampaignView.Height, core.Art("Pets/Assignments"), true);
            core.TopBar("Питомцы", profile, true);
            var panel = CampaignView.Box(core.screen, "PetLock", 380, 295, 680, 155, CampaignView.Navy).rectTransform;
            core.Label(panel, "PetLevelGate", $"Здание откроется на {level}-м уровне команды", 26, 25, 628, 105, 30, CampaignView.Gold, TextAnchor.MiddleCenter, true);
        }

        internal 
        static string PetCountdown(long seconds)
        {
            var remaining = TimeSpan.FromSeconds(Math.Max(0, seconds));
            return $"{(long)remaining.TotalHours:00}:{remaining.Minutes:00}:{remaining.Seconds:00}";
        }

        internal void PetTimer(RectTransform parent, string name, string prefix, long time, long now, float x, float y, float width)
        {
            if (time <= 0) return;
            var label = core.Label(parent, name, prefix + PetCountdown(time-now), x, y, width, 31, 17, CampaignView.Muted);
            petTimers.Add((label, prefix, time));
        }

        public void RefreshPetClocks(long now)
        {
            foreach (var (label, prefix, time) in petTimers)
                if (label) label.text = prefix + PetCountdown(time-now);
        }

        internal 
        static string OfferStatus(PetAssignmentOffer offer) => offer.Status switch
        {
            "running" => "Отряд в пути", "ready" => "Забрать награду", "claimed" => "Награда получена",
            "expired" => "Истекло", _ => $"{offer.DurationSeconds / 3600} ч"
        };

        public void ShowPetMap(string wallet, string notice, PetAssignmentBoard board, Action<PetTab> tab,
            Action<string> selectOffer)
        {
            PetHeader(PetTab.Map, wallet, notice, tab);
            var panel = CampaignView.Box(core.screen, "PetMap", 34, 171, 866, 604, CampaignView.Panel).rectTransform;
            CampaignView.Picture(panel, "Landscape", 0, 0, 866, 538, core.Art("Pets/Assignments"));
            if (petMapArt == null)
                petMapArt = GameData.Read<PetMapArt>("BattleArena/Presentation/Pets/Map");
            foreach (var offer in board.Offers)
            {
                var place = Array.Find(petMapArt.Places, p => p.Place == offer.Place);
                if (place == null || offer.Status == "expired" || offer.Status == "claimed") continue;
                float x = 866f * place.X / petMapArt.Width, y = 538f * place.Y / petMapArt.Height;
                string marker = offer.Status == "ready" ? "Готово" : offer.Status == "running" ? "В пути" : $"{offer.DurationSeconds / 3600} ч";
                core.ActionButton(panel, "PetPin"+offer.Place, marker, x-41, y-20, 82, 40, () => selectOffer(offer.Id), true, offer.Status == "ready");
            }
            CampaignView.Picture(panel, "Key", 18, 551, 41, 41, core.Art("Pets/key"));
            core.Label(panel, "PetKeys", $"Ключи {board.Keys}/{board.MaxKeys}", 68, 546, 257, 47, 23, CampaignView.Paper, bold:true);
            if (board.Keys < board.MaxKeys)
                PetTimer(panel, "PetKeyTimer", "Следующий ключ через ", board.NextKeyAt, board.Now, 335, 557, 488);
            var list = CampaignView.Box(core.screen, "PetJobs", 918, 171, 488, 604, CampaignView.Navy).rectTransform;
            core.Label(list, "Title", "Поручения", 20, 7, 448, 44, 27, CampaignView.Gold, bold:true);
            var scroll = core.Scroll(list, "PetJobsList", 11, 59, 465, 535, Math.Max(535,board.Offers.Length*83));
            for (int i = 0; i < board.Offers.Length; i++)
            {
                var offer = board.Offers[i];
                var tile = CampaignView.Box(scroll.content, "PetOffer"+offer.Place, 0, 83*i, 445, 76, CampaignView.PanelLight);
                var row = tile.rectTransform;
                core.Label(row, "Name", offer.Name, 14, 3, 266, 36, 21, CampaignView.Paper, bold:true);
                core.Label(row, "State", OfferStatus(offer), 270, 3, 162, 36, 17, CampaignView.Gold, TextAnchor.MiddleRight);
                if (offer.Status == "running") PetTimer(row, "PetDue"+offer.Place, "До возвращения ", offer.EndsAt, board.Now, 14, 38, 410);
                else if (offer.Status == "open") PetTimer(row, "PetExpiry"+offer.Place, "Доступно ещё ", offer.ExpiresAt, board.Now, 14, 38, 410);
                else core.Label(row, "Reward", $"Свитки силы ×{offer.Scrolls}", 14, 38, 410, 31, 17, CampaignView.Muted);
                CampaignView.ActionOn(tile, () => selectOffer(offer.Id), offer.Status != "expired" && offer.Status != "claimed");
            }
        }

        public void ShowPetDispatch(string wallet, string notice, PetAssignmentOffer offer, PetAssignmentBoard board,
            string reward, PetHeroCard[] heroes, int power, string requirement, Action<PetTab> tab, Action<int> select,
            Action start, Action claim)
        {
            PetHeader(PetTab.Map, wallet, notice, tab);
            var detail = CampaignView.Box(core.screen, "PetJobDetail", 34, 171, 535, 604, CampaignView.Navy).rectTransform;
            core.Label(detail, "PetJobName", offer.Name, 22, 15, 485, 62, 31, CampaignView.Gold, bold:true);
            core.Label(detail, "PetJobDuration", $"Время в пути · {offer.DurationSeconds / 3600} ч", 22, 91, 480, 45, 24, CampaignView.Paper);
            core.Label(detail, "PetJobPower", $"Отряд из {offer.RequiredHeroes} героев\nМощь каждого от {offer.RequiredPower:N0}", 22, 150, 485, 86, 23, CampaignView.Paper);
            core.Label(detail, "PetJobRewards", reward, 22, 251, 484, 112, 21, CampaignView.Gold);
            if (offer.Status == "running") PetTimer(detail, "PetDue", "До возвращения ", offer.EndsAt, board.Now, 22, 395, 473);
            else if (offer.Status == "open")
                core.Label(detail, "PetRequirement", string.IsNullOrEmpty(requirement) ? $"Мощь слабейшего героя · {power:N0}" : requirement,
                    22, 377, 483, 77, 21, CampaignView.Muted);
            if (offer.Status == "open")
                core.ActionButton(detail, "PetStartJob", $"Отправить · ключей {board.StartCost}", 22, 506, 484, 65, start, string.IsNullOrEmpty(requirement), true);
            else if (offer.Status == "ready") core.ActionButton(detail, "PetClaimJob", "Забрать награду", 22, 506, 484, 65, claim, true, true);
            else core.Label(detail, "PetJobState", OfferStatus(offer), 22, 500, 483, 65, 26, CampaignView.Paper);
            var roster = CampaignView.Box(core.screen, "PetJobSquad", 586, 171, 820, 604, CampaignView.Panel).rectTransform;
            int selected = heroes.Count(h => h.Selected);
            core.Label(roster, "PetSelectedCount", $"Отряд · {selected}/{offer.RequiredHeroes}", 20, 9, 778, 50, 26, CampaignView.Paper, bold:true);
            var grid = core.Scroll(roster, "PetHeroes", 14, 73, 796, 509, Math.Max(509, (heroes.Length+2)/3*112));
            for (int i = 0; i < heroes.Length; i++)
            {
                var hero = heroes[i];
                var tile = CampaignView.Box(grid.content, "PetJobHero"+hero.Id, i%3*260, i/3*112, 251, 101, hero.Selected ? CampaignView.Teal : CampaignView.Navy);
                CampaignView.Picture(tile.rectTransform, "Portrait", 7, 12, 67, 76, hero.Portrait, true);
                core.Label(tile.rectTransform, "Name", hero.Name, 82, 5, 162, 50, 19, CampaignView.Paper, bold:true);
                core.Label(tile.rectTransform, "Power", hero.Busy ? "В поручении" : $"Мощь {hero.Power:N0}", 82, 53, 163, 39, 17, hero.Selected ? CampaignView.Gold : CampaignView.Muted);
                CampaignView.ActionOn(tile, () => select(hero.Id), offer.Status == "open" && !hero.Busy);
            }
        }
    }

    [Serializable] internal sealed class PetPlace { public int Place, X, Y; }

    [Serializable] internal sealed class PetMapArt { public int Width, Height; public PetPlace[] Places; }

    public sealed class PetHeroCard
        {
            public int Id, Power;
            public string Name;
            public Texture2D Portrait;
            public bool Selected, Busy;
        }
}
