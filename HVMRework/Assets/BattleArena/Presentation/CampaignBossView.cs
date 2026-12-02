using BattleArena.Campaign;
using BattleArena.Presentation;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignBossViewComponent
    {

        readonly CampaignScene core;
        internal CampaignBossViewComponent(CampaignScene core) => this.core = core;
        internal FighterCard CampaignBossCard(CampaignStage selected)
        {
            foreach (var wave in selected.Waves)
            foreach (var enemy in wave.Enemies)
            {
                if (!enemy.ShowAsBoss || !core.fighters.TryGetFighter(enemy.UnitId, out var unit)) continue;
                return new FighterCard { Id = unit.UnitId, Name = unit.DisplayName, Detail = "Ур. " + enemy.Level,
                    Portrait = core.HeroCards.Portrait(unit.UnitId) };
            }
            return null;
        }
    }
}

namespace BattleArena.Presentation
{
    internal sealed class CampaignBossView
    {

        readonly CampaignCanvas core;
        internal CampaignBossView(CampaignCanvas core) => this.core = core;
        internal void DrawCampaignBossPreview(RectTransform party, FighterCard boss)
        {
            var card = UiWidgets.Box(party, "CampaignBoss", 21, 488, 466, 75, CampaignCanvas.Navy).rectTransform;
            core.UiWidgets.Portrait(card, 7, 6, 63, boss.Portrait);
            core.UiWidgets.Label(card, "Role", "Босс", 84, 4, 190, 27, 18, CampaignCanvas.Gold, bold: true);
            core.UiWidgets.Label(card, "Name", boss.Name, 84, 30, 290, 38, 23, CampaignCanvas.Paper, bold: true);
            core.UiWidgets.Label(card, "Level", boss.Detail, 370, 30, 83, 38, 19, CampaignCanvas.Muted, TextAnchor.MiddleRight);
        }
    }
}
