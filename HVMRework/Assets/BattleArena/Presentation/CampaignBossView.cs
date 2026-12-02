using BattleArena.Campaign;
using BattleArena.Presentation;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignBossViewComponent
    {

        readonly CampaignGame core;
        internal CampaignBossViewComponent(CampaignGame core) => this.core = core;
        internal FighterCard CampaignBossCard(CampaignStage selected)
        {
            foreach (var wave in selected.Waves)
            foreach (var enemy in wave.Enemies)
            {
                if (!enemy.ShowAsBoss || !core.fighters.TryGetFighter(enemy.UnitId, out var unit)) continue;
                return new FighterCard { Id = unit.UnitId, Name = unit.DisplayName, Detail = "Ур. " + enemy.Level,
                    Portrait = core.Portrait(unit.UnitId) };
            }
            return null;
        }
    }
}

namespace BattleArena.Presentation
{
    internal sealed class CampaignBossView
    {

        readonly CampaignView core;
        internal CampaignBossView(CampaignView core) => this.core = core;
        internal void DrawCampaignBossPreview(RectTransform party, FighterCard boss)
        {
            var card = CampaignView.Box(party, "CampaignBoss", 21, 488, 466, 75, CampaignView.Navy).rectTransform;
            core.Portrait(card, 7, 6, 63, boss.Portrait);
            core.Label(card, "Role", "Босс", 84, 4, 190, 27, 18, CampaignView.Gold, bold: true);
            core.Label(card, "Name", boss.Name, 84, 30, 290, 38, 23, CampaignView.Paper, bold: true);
            core.Label(card, "Level", boss.Detail, 370, 30, 83, 38, 19, CampaignView.Muted, TextAnchor.MiddleRight);
        }
    }
}
