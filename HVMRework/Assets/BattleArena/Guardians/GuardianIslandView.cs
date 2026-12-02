using System;
using BattleArena.Guardians;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class GuardianIslandView
    {

        readonly CampaignView core;
        internal GuardianIslandView(CampaignView core) => this.core = core;
        public  Action GuardianIslandRequested;
        public event Action<int> GuardianLocationSelected, GuardianBattleSelected;

        public void ShowGuardians(string profile, PlayerJourney player, GuardianIslandCatalog catalog, GuardianIsland selected, Texture2D portrait)
        {
            core.Open("GuardianHub");
            CampaignView.Picture(core.screen,"Sea",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/Sea"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(10,25,42,194));
            core.TopBar("Остров стражей",profile,true);
            for (int i = 0; i < catalog.Islands.Count; i++)
            {
                var island = catalog.Islands[i];
                var cell = CampaignView.Box(core.screen,"GuardianNode" + island.NodeId,52 + i * 269,131,258,239,CampaignView.Panel).rectTransform;
                var icon = core.Art("Guardians/" + island.Icon);
                if (icon)
                {
                    float h = Mathf.Min(149,221f * icon.height / icon.width);
                    float w = h * icon.width / icon.height;
                    CampaignView.Picture(cell,"Island",129 - w / 2,10 + (149 - h) / 2,w,h,icon);
                }
                if (selected.NodeId == island.NodeId) CampaignView.Box(cell,"Selected",0,0,258,4,CampaignView.Brass);
                core.ActionButton(cell,"GuardianSelect" + island.NodeId,island.Name,6,164,246,65,
                    () => GuardianLocationSelected?.Invoke(island.NodeId),true,selected.NodeId == island.NodeId);
            }

            var panel = CampaignView.Box(core.screen,"GuardianDetails",52,397,1334,303,CampaignView.Panel).rectTransform;
            core.Portrait(panel,25,32,108,portrait);
            core.Label(panel,"GuardianName",selected.BossName,160,23,690,52,35,CampaignView.Paper,bold:true);
            string access = player.teamLevel >= catalog.RequiredTeamLevel ? "Победите стража, чтобы открыть усиленное испытание." :
                $"Остров откроется на {catalog.RequiredTeamLevel}-м уровне команды.";
            core.Label(panel,"GuardianAccess",access,161,78,1060,52,23,CampaignView.Muted);
            for (int i = 0; i < selected.Battles.Length; i++)
            {
                var battle = selected.Battles[i];
                var boss = battle.Waves[0].Enemies[0];
                int x = 26 + i * 644;
                int wins = player.GuardianIslandProgressComponent.GuardianWinCount(battle.Id);
                bool open = global::BattleArena.Progression.GuardianIslandProgress.CanEnterGuardian(player,battle.Id);
                string tier = i == 0 ? "Обычное испытание" : "Усиленное испытание";
                core.Label(panel,"GuardianTier" + i,$"{tier}  ·  Ур. {boss.Level}  ·  {boss.Stars}★",x,142,620,40,25,CampaignView.Paper,bold:true);
                string prize = wins > 0 ? $"Награда получена  ·  Побед: {wins}" :
                    $"За первую победу: {GuardianIslandCatalog.FirstClearGold(selected,battle.Id):N0} золота";
                core.Label(panel,"GuardianPrize" + battle.Id,prize,x,185,615,34,21,CampaignView.Gold);
                core.ActionButton(panel,"GuardianSquad" + battle.Id,open ? "Выбрать отряд" : "Закрыто",x,232,604,51,
                    () => GuardianBattleSelected?.Invoke(battle.Id),open,open);
            }
        }
    }
}
