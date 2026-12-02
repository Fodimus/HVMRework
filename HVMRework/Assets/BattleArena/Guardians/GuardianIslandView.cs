using System;
using BattleArena.Guardians;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class GuardianIslandView
    {

        readonly CampaignCanvas core;
        internal GuardianIslandView(CampaignCanvas core) => this.core = core;
        public  Action GuardianIslandRequested;
        public event Action<int> GuardianLocationSelected, GuardianBattleSelected;

        public void ShowGuardians(string profile, PlayerJourney player, GuardianIslandCatalog catalog, GuardianIsland selected, Texture2D portrait)
        {
            core.Open("GuardianHub");
            UiWidgets.Picture(core.screen,"Sea",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/Sea"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(10,25,42,194));
            core.UiWidgets.TopBar("Остров стражей",profile,true);
            for (int i = 0; i < catalog.Islands.Count; i++)
            {
                var island = catalog.Islands[i];
                var cell = UiWidgets.Box(core.screen,"GuardianNode" + island.NodeId,52 + i * 269,131,258,239,CampaignCanvas.Panel).rectTransform;
                var icon = core.Art("Guardians/" + island.Icon);
                if (icon)
                {
                    float h = Mathf.Min(149,221f * icon.height / icon.width);
                    float w = h * icon.width / icon.height;
                    UiWidgets.Picture(cell,"Island",129 - w / 2,10 + (149 - h) / 2,w,h,icon);
                }
                if (selected.NodeId == island.NodeId) UiWidgets.Box(cell,"Selected",0,0,258,4,CampaignCanvas.Brass);
                core.UiWidgets.ActionButton(cell,"GuardianSelect" + island.NodeId,island.Name,6,164,246,65,
                    () => GuardianLocationSelected?.Invoke(island.NodeId),true,selected.NodeId == island.NodeId);
            }

            var panel = UiWidgets.Box(core.screen,"GuardianDetails",52,397,1334,303,CampaignCanvas.Panel).rectTransform;
            core.UiWidgets.Portrait(panel,25,32,108,portrait);
            core.UiWidgets.Label(panel,"GuardianName",selected.BossName,160,23,690,52,35,CampaignCanvas.Paper,bold:true);
            string access = player.teamLevel >= catalog.RequiredTeamLevel ? "Победите стража, чтобы открыть усиленное испытание." :
                $"Остров откроется на {catalog.RequiredTeamLevel}-м уровне команды.";
            core.UiWidgets.Label(panel,"GuardianAccess",access,161,78,1060,52,23,CampaignCanvas.Muted);
            for (int i = 0; i < selected.Battles.Length; i++)
            {
                var battle = selected.Battles[i];
                var boss = battle.Waves[0].Enemies[0];
                int x = 26 + i * 644;
                int wins = player.GuardianIslandProgressComponent.GuardianWinCount(battle.Id);
                bool open = global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(player,battle.Id);
                string tier = i == 0 ? "Обычное испытание" : "Усиленное испытание";
                core.UiWidgets.Label(panel,"GuardianTier" + i,$"{tier}  ·  Ур. {boss.Level}  ·  {boss.Stars}★",x,142,620,40,25,CampaignCanvas.Paper,bold:true);
                string prize = wins > 0 ? $"Награда получена  ·  Побед: {wins}" :
                    $"За первую победу: {GuardianIslandCatalog.FirstClearGold(selected,battle.Id):N0} золота";
                core.UiWidgets.Label(panel,"GuardianPrize" + battle.Id,prize,x,185,615,34,21,CampaignCanvas.Gold);
                core.UiWidgets.ActionButton(panel,"GuardianSquad" + battle.Id,open ? "Выбрать отряд" : "Закрыто",x,232,604,51,
                    () => GuardianBattleSelected?.Invoke(battle.Id),open,open);
            }
        }
    }
}
