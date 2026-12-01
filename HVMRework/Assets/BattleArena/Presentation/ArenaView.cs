using System;
using BattleArena.Arena.Training;
using BattleArena.Online;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action ArenaRequested, ArenaTrain, ArenaEdit, ArenaQueue, ArenaCancel, ArenaReturn, ArenaForfeit, ArenaRefresh, ArenaPrevious;
        public event Action<string> ArenaRegister;
        public event Action ArenaUnratedQueue;
        public event Action ArenaMarketRequested, ArenaLadderRequested, ArenaSoulChestRequested;

        void TeamStrip(RectTransform panel,FighterCard[] cards,float x,float y,float slot)
        {
            for(int i=0;i<cards.Length;i++)
            {
                var fighter=cards[i];
                float left=x+slot*i;
                Portrait(panel,left+(slot-69)/2,y,69,fighter.Portrait);
                Label(panel,"Hero"+i,fighter.Name,left,y+69,slot,34,18,Paper,TextAnchor.MiddleCenter,true);
            }
        }

        public void ShowArenaLadder(NetworkArenaHistory history,string profile)
        {
            var panel=OpenGameWindow("ArenaLadder","Mail",360,300,()=>BackRequested?.Invoke());
            EpisodeModalText(panel,"Heading","Рейтинг Арены",29,3,291,24,15);
            var list=Scroll(panel,"Standings",12,31,336,231,Mathf.Max(231,(history.leaders?.Length??0)*24));
            int row=0;
            foreach(var player in history.leaders??Array.Empty<NetworkArenaStanding>())
            {
                float y=row++*24;
                var stripe=Box(list.content,"Player"+player.place,0,y,331,23,new Color32(25,76,105,255)).rectTransform;
                EpisodeModalText(stripe,"Rank",player.place.ToString(),2,0,27,23,12);
                EpisodeModalText(stripe,"Name",player.displayName,33,0,126,23,12,TextAnchor.MiddleLeft);
                EpisodeModalText(stripe,"League",player.leagueName,162,0,113,23,10,TextAnchor.MiddleLeft);
                EpisodeModalText(stripe,"Rating",player.rating.ToString(),277,0,48,23,12,TextAnchor.MiddleRight,Gold);
            }
            if(row==0) EpisodeModalText(list.content,"Empty","Первое место появится после участия в рейтинговом поиске.",15,51,298,76,13);
            if(history.self!=null && history.self.league>0)
                EpisodeModalText(panel,"Self",$"Ваше место: {history.self.place}    Рейтинг: {history.self.rating}",12,266,331,25,12);
        }

        public void ShowArenaOutcome(string title,string outcome,string details,bool tournament=false,
            FighterCard[] allies=null,FighterCard[] enemies=null,string ownName=null)
        {
            OpenOverScreen("ArenaResult");
            var shade=Box(screen,"Shade",0,0,Width,Height,new Color(0,0,0,.52f));
            shade.raycastTarget=true;
            var panel=Area(screen,"Report",(Width-480*EpisodeScale)/2,(Height-320*EpisodeScale)/2,480,320);
            panel.localScale=Vector3.one*EpisodeScale;
            ArenaArt(panel,"Outcome",0,0,480,320);
            bool win=outcome.IndexOf("побед",StringComparison.OrdinalIgnoreCase)>=0;
            ArenaArt(panel,win?"Victory":"Defeat",42,-54,395,160);
            EpisodeModalText(panel,"Outcome",outcome,42,-4,395,60,21);
            void Team(float x,string name,FighterCard[] fighters)
            {
                Box(panel,"Team",x,76,220,120,new Color32(45,107,137,235));
                EpisodeModalText(panel,"Name",name,4+x,81,212,23,12);
                ArenaArt(panel,"Panel",x+6,148,208,26);
                var units=fighters??Array.Empty<FighterCard>();
                for(int i=0;i<Math.Min(5,units.Length);i++)
                {
                    float left=x+10+i*40;
                    EpisodeArt(panel,"Slot",left,140,37,38);
                    Portrait(panel,left+2,142,33,units[i].Portrait);
                }
            }
            Team(13,ownName??"Ваш отряд",allies);
            Team(247,title,enemies);
            EpisodeArt(panel,"Blades",228,108,24,20);
            EpisodeModalText(panel,"Details",details,26,195,428,76,12);
            var next=EpisodeArt(panel,"GoldButton",346,277,117,27);
            EpisodeModalText(panel,"Next",tournament?"К турниру":"Далее",347,278,115,24,12);
            EpisodeClick(panel,"ArenaReturn",346,277,117,27,()=>ArenaReturn?.Invoke(),face:next);
        }

    }
}
