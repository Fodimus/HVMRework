using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public void AddPortNetworkButton(bool levels,Action open)
        {
            var parent=screen.Find(levels?"Window":"Expedition") as RectTransform;
            if(parent) WindowButton(parent,"NetworkSpaceport","Сетевая экспедиция","Blue",levels?255:8,levels?5:275,132,27,open);
        }
        public void ShowPortLobby(bool registered,bool busy,string status,string action,Action close,
            Action<string> register,Action proceed,Action refresh,Action chooseTeam,bool inBattle,Action forfeit)
        {
            var p=OpenGameWindow("PortNetworkLobby","PortOpponent",359,276,close);
            EpisodeModalText(p,"PortNetworkTitle","Сетевая экспедиция",22,6,310,27,15,TextAnchor.MiddleCenter,Gold);
            EpisodeModalText(p,"PortNetworkStatus",status,23,47,313,64,12);
            if(!registered)
            {
                var name=GuildInput(p,"PortGuestName",33,144,290,"","Имя игрока",32,_=>{});
                WindowButton(p,"RegisterPortGuest","Создать профиль","Green",96,218,168,31,()=>register(name.text),!busy);
                return;
            }
            if(forfeit!=null)
                WindowButton(p,"PortNetworkForfeit","Сдаться","Blue",25,143,135,31,forfeit,!busy);
            else
                WindowButton(p,"PortChooseTeam","Мой отряд","Blue",25,143,135,31,chooseTeam,!busy && !inBattle);
            WindowButton(p,"PortNetworkRefresh","Обновить","Blue",198,143,135,31,refresh,!busy);
            WindowButton(p,"PortNetworkContinue",action,"Green",86,219,187,31,proceed,!busy);
        }
    }
}
