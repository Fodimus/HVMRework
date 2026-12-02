using System;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class DungeonLeaderboardView
    {

        readonly CampaignCanvas core;
        internal DungeonLeaderboardView(CampaignCanvas core) => this.core = core;
        public  Action DungeonLeadersRequested,DungeonLeadersRefresh;
        public event Action<string> DungeonGuestRequested;

        public void ShowDungeonLeaders(string wallet,DungeonStandings board,bool signedIn,bool busy,string notice)
        {
            core.DungeonView.DungeonBackdrop("DungeonLeadersView","Hall","Лучшие искатели сокровищ",wallet);
            var panel=UiWidgets.Box(core.screen,"DungeonLeaderboard",96,114,1248,638,CampaignCanvas.Panel).rectTransform;
            if (!signedIn && !busy)
            {
                core.UiWidgets.Label(panel,"Prompt","Имя игрока в рейтинге",36,40,748,58,33,CampaignCanvas.Paper,bold:true);
                var name=core.GuildView.TextInput(panel,"DungeonGuestName",36,121,564,"Имя игрока");
                core.UiWidgets.ActionButton(panel,"DungeonGuestLogin","Войти",623,120,242,54,()=>DungeonGuestRequested?.Invoke(name.text),true,true);
                core.UiWidgets.Label(panel,"DungeonLeaderStatus",notice,36,204,1166,64,23,CampaignCanvas.Gold);
                return;
            }
            core.UiWidgets.Label(panel,"Titles","Место",33,22,101,48,22,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"NameTitle","Игрок",145,22,350,48,22,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"AllianceTitle","Альянс",513,22,335,48,22,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"LevelTitle","Уровень",875,22,151,48,22,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"FloorTitle","Этаж",1061,22,125,48,22,CampaignCanvas.Gold,TextAnchor.MiddleRight);
            var rows=board?.rows ?? Array.Empty<DungeonStanding>();
            var own=board?.self;
            if (own!=null && (own.rank<1 || string.IsNullOrEmpty(own.playerId))) own=null;
            var list=core.UiWidgets.Scroll(panel,"DungeonLeaderList",20,77,1204,392,rows.Length*62);
            foreach(var row in rows)
            {
                var line=UiWidgets.Box(list.content,"DungeonRank"+row.rank,0,62*(row.rank-1),1187,57,CampaignCanvas.PanelLight).rectTransform;
                bool mine=row.playerId==own?.playerId;
                if (mine) UiWidgets.Box(line,"Mine",0,0,5,57,CampaignCanvas.Brass);
                core.UiWidgets.Label(line,"Place",row.rank.ToString(),13,0,102,57,22,CampaignCanvas.Paper);
                core.UiWidgets.Label(line,"Player",row.name,125,0,353,57,23,mine?CampaignCanvas.Gold:CampaignCanvas.Paper,bold:mine);
                core.UiWidgets.Label(line,"Alliance",string.IsNullOrEmpty(row.guildName)?"—":row.guildName,493,0,335,57,22,CampaignCanvas.Paper);
                core.UiWidgets.Label(line,"Level",row.teamLevel.ToString(),855,0,151,57,22,CampaignCanvas.Paper);
                core.UiWidgets.Label(line,"Floor",row.reachedFloor.ToString(),1041,0,125,57,23,CampaignCanvas.Gold,TextAnchor.MiddleRight,true);
            }
            string place=own==null?"—":own.rank.ToString();
            core.UiWidgets.Label(panel,"DungeonOwnRank","Ваше место · "+place,35,476,428,49,26,CampaignCanvas.Paper,bold:true);
            var status=core.UiWidgets.Label(panel,"DungeonLeaderStatus",
                string.IsNullOrEmpty(notice) && rows.Length==0 ? "В рейтинге пока нет участников." : notice,
                35,540,1174,73,22,CampaignCanvas.Gold);
            core.UiWidgets.ActionButton(panel,"DungeonFindSelf","Найти себя",535,479,306,55,()=>
            {
                var mine=own;
                if (mine==null) { status.text="Вы не входите в число лучших игроков."; return; }
                status.text=$"{mine.name} · место {mine.rank} · этаж {mine.reachedFloor}";
                float range=rows.Length*62-392;
                if (mine.rank<=rows.Length && range>0) list.verticalNormalizedPosition=1-Mathf.Clamp01((mine.rank-1)*62/range);
            },!busy);
            core.UiWidgets.ActionButton(panel,"DungeonRefreshLeaders","Обновить",864,479,321,55,()=>DungeonLeadersRefresh?.Invoke(),!busy,true);
        }
    }
}
