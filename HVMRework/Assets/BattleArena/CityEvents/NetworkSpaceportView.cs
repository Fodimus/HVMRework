using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class NetworkSpaceportView
    {

        readonly CampaignCanvas core;
        internal NetworkSpaceportView(CampaignCanvas core) => this.core = core;
        public void AddPortNetworkButton(bool levels,Action open)
        {
            var parent=core.screen.Find(levels?"Window":"Expedition") as RectTransform;
            if(parent) core.GameWindowsPart.WindowButton(parent,"NetworkSpaceport","Сетевая экспедиция","Blue",levels?255:8,levels?5:275,132,27,open);
        }
        public void ShowPortLobby(bool registered,bool busy,string status,string action,Action close,
            Action<string> register,Action proceed,Action refresh,Action chooseTeam,bool inBattle,Action forfeit)
        {
            var p=core.GameWindowsPart.OpenGameWindow("PortNetworkLobby","PortOpponent",359,276,close);
            core.FirstEpisodePart.EpisodeModalText(p,"PortNetworkTitle","Сетевая экспедиция",22,6,310,27,15,TextAnchor.MiddleCenter,CampaignCanvas.Gold);
            core.FirstEpisodePart.EpisodeModalText(p,"PortNetworkStatus",status,23,47,313,64,12);
            if(!registered)
            {
                var name=core.GuildView.GuildInput(p,"PortGuestName",33,144,290,"","Имя игрока",32,_=>{});
                core.GameWindowsPart.WindowButton(p,"RegisterPortGuest","Создать профиль","Green",96,218,168,31,()=>register(name.text),!busy);
                return;
            }
            if(forfeit!=null)
                core.GameWindowsPart.WindowButton(p,"PortNetworkForfeit","Сдаться","Blue",25,143,135,31,forfeit,!busy);
            else
                core.GameWindowsPart.WindowButton(p,"PortChooseTeam","Мой отряд","Blue",25,143,135,31,chooseTeam,!busy && !inBattle);
            core.GameWindowsPart.WindowButton(p,"PortNetworkRefresh","Обновить","Blue",198,143,135,31,refresh,!busy);
            core.GameWindowsPart.WindowButton(p,"PortNetworkContinue",action,"Green",86,219,187,31,proceed,!busy);
        }
    }
}
