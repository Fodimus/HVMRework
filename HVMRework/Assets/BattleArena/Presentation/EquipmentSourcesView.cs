using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class EquipmentSourceRow
    {
        public int Id;
        public string Name, Location, Reward;
        public bool Unlocked;
    }

    internal sealed class EquipmentSourcesView
    {

        readonly CampaignCanvas core;
        internal EquipmentSourcesView(CampaignCanvas core) => this.core = core;
        public  Action<int> EquipmentSourceRequested;

        public void ShowEquipmentSources(string profile, string name, Texture2D icon, long owned,
            EquipmentSourceRow[] rows, int page, int pages, Action<int> changePage, Action<int> chooseStage)
        {
            core.Open("ItemSources");
            UiWidgets.Picture(core.screen,"Hall",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/SquadHall"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(9,18,27,188));
            core.UiWidgets.TopBar("Где добыть",profile,true);
            var panel = UiWidgets.Box(core.screen,"SourcesPanel",100,104,1240,677,CampaignCanvas.Navy).rectTransform;
            UiWidgets.Picture(panel,"Icon",22,14,75,75,icon);
            core.UiWidgets.Label(panel,"ItemName",name,117,15,865,46,31,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(panel,"SourceStock",$"В рюкзаке {owned}",118,61,820,30,21,CampaignCanvas.Muted);
            if (rows.Length == 0)
                core.UiWidgets.Label(panel,"NoSources","Награды за первое прохождение уже получены.",24,180,1192,84,25,CampaignCanvas.Muted,TextAnchor.MiddleCenter);
            for (int i=0; i<rows.Length; i++)
            {
                var row = rows[i];
                var line = UiWidgets.Box(panel,"SourceRow"+row.Id,24,105+97*i,1192,88,CampaignCanvas.PanelLight).rectTransform;
                core.UiWidgets.Label(line,"Stage",row.Name,16,5,428,40,23,CampaignCanvas.Paper,bold:true);
                core.UiWidgets.Label(line,"Location",row.Location,16,45,428,33,19,CampaignCanvas.Muted);
                core.UiWidgets.Label(line,"Drop",row.Reward,458,4,500,79,19,CampaignCanvas.Gold);
                core.UiWidgets.ActionButton(line,"SourceStage"+row.Id,row.Unlocked?"К отряду":"Закрыто",968,17,204,54,
                    ()=>chooseStage(row.Id),row.Unlocked);
            }
            if (pages > 1)
            {
                core.UiWidgets.ActionButton(panel,"SourcePrev","Назад",340,609,175,47,()=>changePage(-1),page>0);
                core.UiWidgets.Label(panel,"SourcePage",$"{page+1} / {pages}",532,609,176,47,22,CampaignCanvas.Paper,TextAnchor.MiddleCenter);
                core.UiWidgets.ActionButton(panel,"SourceNext","Далее",726,609,175,47,()=>changePage(1),page+1<pages);
            }
        }
    }
}
