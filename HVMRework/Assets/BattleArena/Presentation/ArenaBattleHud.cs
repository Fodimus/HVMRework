using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action ArenaAutoRequested;
        Text arenaAlliedSouls, arenaEnemySouls;
        RawImage arenaAutoButton;

        void BuildArenaBattleHud(BattlePage page)
        {
            float width=Width/BattleHudScale;
            episodeTop=EpisodeArea(screen,"BattleHeader",0,0,width,54);
            episodeModal=null;
            waveText=scoreText=bossHealthText=null;
            episodeGold=episodeLoot=episodeSpeed=episodeAuto=null;
            episodeSound=null;
            arenaAutoButton=null;
            Player(false,page.ArenaAlly,page.ArenaAllyLevel,page.Allies.FirstOrDefault()?.Portrait,page.ArenaAllyCard);
            Player(true,page.ArenaOpponent,page.ArenaEnemyLevel,page.ArenaEnemyAvatar?
                page.ArenaEnemyAvatar:page.Enemies.FirstOrDefault()?.Portrait,page.ArenaOpponentCard);
            var timer=EpisodeArea(episodeTop,"ClockPanel",(width-128)/2,5,128,26);
            EpisodeImage(timer,"Panel",0,0,128,26,Art("ArenaMap/Panel"));
            EpisodeImage(timer,"Clock",34,4,20,16);
            timerText=BattleHudText(timer,"Timer","",56,0,40,26,12,TextAnchor.MiddleLeft);
            EpisodeImage(timer,"Soul",16,6,12,12,Art("ArenaMap/Soul"));
            EpisodeImage(timer,"Soul",100,6,12,12,Art("ArenaMap/Soul"));
            arenaAlliedSouls=BattleHudText(timer,"OwnSouls","0",1,2,14,21,10);
            arenaEnemySouls=BattleHudText(timer,"EnemySouls","0",111,2,14,21,10);
            abilities=EpisodeArea(screen,"Ultimates",0,238,width,82);
            actionText=BattleHudText(screen,"Action","",width*.21f,210,width*.58f,21,10);
            if(page.Replay)
                Control("TournamentReplayExit","К таблице",4,288,72,"BlueButton",()=>ArenaReturn?.Invoke());
            else
            {
                Control("ArenaForfeit","Сдаться",4,288,55,"BlueButton",()=>ArenaForfeit?.Invoke());
                arenaAutoButton=Control("ArenaAuto","Авто",width-56,267,34,"MapGreen",()=>ArenaAutoRequested?.Invoke());
            }
            backdropImage.rectTransform.sizeDelta=new Vector2(Width,screen.rect.height);

            RawImage Control(string name,string caption,float x,float y,float w,string face,Action action)
            {
                var control=EpisodeButton(screen,name,x,y,w,27,action);
                var area=(RectTransform)control.transform;
                var art=EpisodeImage(area,"Face",0,0,w,27,Art("FirstEpisode/"+face));
                control.targetGraphic=art;
                BattleHudText(area,"Caption",caption,1,1,w-2,25,11);
                return art;
            }

            void Player(bool enemy,string name,int level,Texture2D portrait,ArenaPlayerCard participant)
            {
                if(participant!=null)
                {
                    name=participant.Name;
                    level=participant.Level??0;
                    portrait=participant.Avatar;
                }
                float side=enemy?width-150:0;
                var host=EpisodeArea(episodeTop,enemy?"EnemyPlayer":"Player",side,1,150,54);
                EpisodeImage(host,"Panel",enemy?0:30,4,120,26,Art("ArenaMap/Panel"));
                var align=enemy?TextAnchor.MiddleRight:TextAnchor.MiddleLeft;
                var label=BattleHudText(host,"PlayerName",name,enemy?25:57,5,69,level>0?13:22,10,align);
                label.supportRichText=false;
                if(level>0)
                {
                    EpisodeImage(host,"TeamLevel",enemy?2:126,6,22,22,Art("ArenaMap/TeamLevel"));
                    BattleHudText(host,"Level",level.ToString(),enemy?2:126,6,22,22,8);
                    if(enemy && participant==null) BattleHudText(host,"Guild","Без альянса",25,17,69,11,8,align);
                }
                float x=enemy?98:0;
                if(participant!=null)
                {
                    var guild=BattleHudText(host,"GuildName","",enemy?25:57,17,69,11,8,align);
                    SetArenaGuild(guild,participant);
                    if(participant.Rating.HasValue)
                    {
                        EpisodeImage(host,"RatingFlag",x+8,36,35,33,Art("ArenaSearch/RatingFlag"));
                        BattleHudText(host,"Rating",participant.Rating.Value.ToString(),x+16,51,19,11,8);
                    }
                }
                var mask=EpisodeImage(host,"AvatarMask",x+4,4,44,44,Art("ArenaMap/AvatarMask"));
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                if(portrait) EpisodeImage(mask.rectTransform,"Avatar",0,0,44,44,portrait);
                EpisodeImage(host,"AvatarFrame",x,0,52,52,Art("ArenaMap/AvatarFrame"));
            }
        }

        void UpdateArenaBattleHud(BattlePage page)
        {
            arenaAlliedSouls.text=page.Enemies.Count(c=>c.SummonInstance==0 && c.Health<=0).ToString();
            arenaEnemySouls.text=page.Allies.Count(c=>c.SummonInstance==0 && c.Health<=0).ToString();
            if(arenaAutoButton) arenaAutoButton.color=page.ArenaAutomatic?Color.white:new Color(.75f,.75f,.75f);
        }
    }
}
