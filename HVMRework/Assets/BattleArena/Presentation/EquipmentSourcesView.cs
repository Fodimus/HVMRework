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

    public sealed partial class CampaignView
    {
        public event Action<int> EquipmentSourceRequested;

        public void ShowEquipmentSources(string profile, string name, Texture2D icon, long owned,
            EquipmentSourceRow[] rows, int page, int pages, Action<int> changePage, Action<int> chooseStage)
        {
            Open("ItemSources");
            Picture(screen,"Hall",0,0,Width,Height,Art("Interface/SquadHall"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(9,18,27,188));
            TopBar("Где добыть",profile,true);
            var panel = Box(screen,"SourcesPanel",100,104,1240,677,Navy).rectTransform;
            Picture(panel,"Icon",22,14,75,75,icon);
            Label(panel,"ItemName",name,117,15,865,46,31,Paper,bold:true);
            Label(panel,"SourceStock",$"В рюкзаке {owned}",118,61,820,30,21,Muted);
            if (rows.Length == 0)
                Label(panel,"NoSources","Награды за первое прохождение уже получены.",24,180,1192,84,25,Muted,TextAnchor.MiddleCenter);
            for (int i=0; i<rows.Length; i++)
            {
                var row = rows[i];
                var line = Box(panel,"SourceRow"+row.Id,24,105+97*i,1192,88,PanelLight).rectTransform;
                Label(line,"Stage",row.Name,16,5,428,40,23,Paper,bold:true);
                Label(line,"Location",row.Location,16,45,428,33,19,Muted);
                Label(line,"Drop",row.Reward,458,4,500,79,19,Gold);
                ActionButton(line,"SourceStage"+row.Id,row.Unlocked?"К отряду":"Закрыто",968,17,204,54,
                    ()=>chooseStage(row.Id),row.Unlocked);
            }
            if (pages > 1)
            {
                ActionButton(panel,"SourcePrev","Назад",340,609,175,47,()=>changePage(-1),page>0);
                Label(panel,"SourcePage",$"{page+1} / {pages}",532,609,176,47,22,Paper,TextAnchor.MiddleCenter);
                ActionButton(panel,"SourceNext","Далее",726,609,175,47,()=>changePage(1),page+1<pages);
            }
        }
    }
}
