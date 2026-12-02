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

        readonly CampaignView core;
        internal EquipmentSourcesView(CampaignView core) => this.core = core;
        public  Action<int> EquipmentSourceRequested;

        public void ShowEquipmentSources(string profile, string name, Texture2D icon, long owned,
            EquipmentSourceRow[] rows, int page, int pages, Action<int> changePage, Action<int> chooseStage)
        {
            core.Open("ItemSources");
            CampaignView.Picture(core.screen,"Hall",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/SquadHall"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(9,18,27,188));
            core.TopBar("Где добыть",profile,true);
            var panel = CampaignView.Box(core.screen,"SourcesPanel",100,104,1240,677,CampaignView.Navy).rectTransform;
            CampaignView.Picture(panel,"Icon",22,14,75,75,icon);
            core.Label(panel,"ItemName",name,117,15,865,46,31,CampaignView.Paper,bold:true);
            core.Label(panel,"SourceStock",$"В рюкзаке {owned}",118,61,820,30,21,CampaignView.Muted);
            if (rows.Length == 0)
                core.Label(panel,"NoSources","Награды за первое прохождение уже получены.",24,180,1192,84,25,CampaignView.Muted,TextAnchor.MiddleCenter);
            for (int i=0; i<rows.Length; i++)
            {
                var row = rows[i];
                var line = CampaignView.Box(panel,"SourceRow"+row.Id,24,105+97*i,1192,88,CampaignView.PanelLight).rectTransform;
                core.Label(line,"Stage",row.Name,16,5,428,40,23,CampaignView.Paper,bold:true);
                core.Label(line,"Location",row.Location,16,45,428,33,19,CampaignView.Muted);
                core.Label(line,"Drop",row.Reward,458,4,500,79,19,CampaignView.Gold);
                core.ActionButton(line,"SourceStage"+row.Id,row.Unlocked?"К отряду":"Закрыто",968,17,204,54,
                    ()=>chooseStage(row.Id),row.Unlocked);
            }
            if (pages > 1)
            {
                core.ActionButton(panel,"SourcePrev","Назад",340,609,175,47,()=>changePage(-1),page>0);
                core.Label(panel,"SourcePage",$"{page+1} / {pages}",532,609,176,47,22,CampaignView.Paper,TextAnchor.MiddleCenter);
                core.ActionButton(panel,"SourceNext","Далее",726,609,175,47,()=>changePage(1),page+1<pages);
            }
        }
    }
}
