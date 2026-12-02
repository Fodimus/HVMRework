using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class ArenaBattleHud
    {

        readonly CampaignCanvas core;
        internal ArenaBattleHud(CampaignCanvas core) => this.core = core;
        public event Action ArenaAutoRequested;
        internal Text arenaAlliedSouls, arenaEnemySouls;
        internal RawImage arenaAutoButton;

        internal void BuildArenaBattleHud(BattlePage page)
        {
            float width=CampaignCanvas.Width/core.EpisodeBattlePart.BattleHudScale;
            core.EpisodeBattlePart.episodeTop=core.EpisodeBattlePart.EpisodeArea(core.screen,"BattleHeader",0,0,width,54);
            core.EpisodeBattlePart.episodeModal=null;
            core.CampaignBattleView.waveText=core.CampaignBattleView.scoreText=core.CampaignBattleView.bossHealthText=null;
            core.EpisodeBattlePart.episodeGold=core.EpisodeBattlePart.episodeLoot=core.EpisodeBattlePart.episodeSpeed=core.EpisodeBattlePart.episodeAuto=null;
            core.EpisodeBattlePart.episodeSound=null;
            arenaAutoButton=null;
            Player(false,page.ArenaAlly,page.ArenaAllyLevel,page.Allies.FirstOrDefault()?.Portrait,page.ArenaAllyCard);
            Player(true,page.ArenaOpponent,page.ArenaEnemyLevel,page.ArenaEnemyAvatar?
                page.ArenaEnemyAvatar:page.Enemies.FirstOrDefault()?.Portrait,page.ArenaOpponentCard);
            var timer=core.EpisodeBattlePart.EpisodeArea(core.EpisodeBattlePart.episodeTop,"ClockPanel",(width-128)/2,5,128,26);
            core.EpisodeBattlePart.EpisodeImage(timer,"Panel",0,0,128,26,core.Art("ArenaMap/Panel"));
            core.EpisodeBattlePart.EpisodeImage(timer,"Clock",34,4,20,16);
            core.CampaignBattleView.timerText=core.EpisodeBattlePart.BattleHudText(timer,"Timer","",56,0,40,26,12,TextAnchor.MiddleLeft);
            core.EpisodeBattlePart.EpisodeImage(timer,"Soul",16,6,12,12,core.Art("ArenaMap/Soul"));
            core.EpisodeBattlePart.EpisodeImage(timer,"Soul",100,6,12,12,core.Art("ArenaMap/Soul"));
            arenaAlliedSouls=core.EpisodeBattlePart.BattleHudText(timer,"OwnSouls","0",1,2,14,21,10);
            arenaEnemySouls=core.EpisodeBattlePart.BattleHudText(timer,"EnemySouls","0",111,2,14,21,10);
            core.CampaignBattleView.abilities=core.EpisodeBattlePart.EpisodeArea(core.screen,"Ultimates",0,238,width,82);
            core.CampaignBattleView.actionText=core.EpisodeBattlePart.BattleHudText(core.screen,"Action","",width*.21f,210,width*.58f,21,10);
            if(page.Replay)
                Control("TournamentReplayExit","К таблице",4,288,72,"BlueButton",()=>core.ArenaView.ArenaReturn?.Invoke());
            else
            {
                Control("ArenaForfeit","Сдаться",4,288,55,"BlueButton",()=>core.ArenaView.ArenaForfeit?.Invoke());
                arenaAutoButton=Control("ArenaAuto","Авто",width-56,267,34,"MapGreen",()=>ArenaAutoRequested?.Invoke());
            }
            core.CampaignBattleView.backdropImage.rectTransform.sizeDelta=new Vector2(CampaignCanvas.Width,core.screen.rect.height);

            RawImage Control(string name,string caption,float x,float y,float w,string face,Action action)
            {
                var control=core.EpisodeBattlePart.EpisodeButton(core.screen,name,x,y,w,27,action);
                var area=(RectTransform)control.transform;
                var art=core.EpisodeBattlePart.EpisodeImage(area,"Face",0,0,w,27,core.Art("FirstEpisode/"+face));
                control.targetGraphic=art;
                core.EpisodeBattlePart.BattleHudText(area,"Caption",caption,1,1,w-2,25,11);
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
                var host=core.EpisodeBattlePart.EpisodeArea(core.EpisodeBattlePart.episodeTop,enemy?"EnemyPlayer":"Player",side,1,150,54);
                core.EpisodeBattlePart.EpisodeImage(host,"Panel",enemy?0:30,4,120,26,core.Art("ArenaMap/Panel"));
                var align=enemy?TextAnchor.MiddleRight:TextAnchor.MiddleLeft;
                var label=core.EpisodeBattlePart.BattleHudText(host,"PlayerName",name,enemy?25:57,5,69,level>0?13:22,10,align);
                label.supportRichText=false;
                if(level>0)
                {
                    core.EpisodeBattlePart.EpisodeImage(host,"TeamLevel",enemy?2:126,6,22,22,core.Art("ArenaMap/TeamLevel"));
                    core.EpisodeBattlePart.BattleHudText(host,"Level",level.ToString(),enemy?2:126,6,22,22,8);
                    if(enemy && participant==null) core.EpisodeBattlePart.BattleHudText(host,"Guild","Без альянса",25,17,69,11,8,align);
                }
                float x=enemy?98:0;
                if(participant!=null)
                {
                    var guild=core.EpisodeBattlePart.BattleHudText(host,"GuildName","",enemy?25:57,17,69,11,8,align);
                    ArenaMatchSearchView.SetArenaGuild(guild,participant);
                    if(participant.Rating.HasValue)
                    {
                        core.EpisodeBattlePart.EpisodeImage(host,"RatingFlag",x+8,36,35,33,core.Art("ArenaSearch/RatingFlag"));
                        core.EpisodeBattlePart.BattleHudText(host,"Rating",participant.Rating.Value.ToString(),x+16,51,19,11,8);
                    }
                }
                var mask=core.EpisodeBattlePart.EpisodeImage(host,"AvatarMask",x+4,4,44,44,core.Art("ArenaMap/AvatarMask"));
                mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                if(portrait) core.EpisodeBattlePart.EpisodeImage(mask.rectTransform,"Avatar",0,0,44,44,portrait);
                core.EpisodeBattlePart.EpisodeImage(host,"AvatarFrame",x,0,52,52,core.Art("ArenaMap/AvatarFrame"));
            }
        }

        internal void UpdateArenaBattleHud(BattlePage page)
        {
            arenaAlliedSouls.text=page.Enemies.Count(c=>c.SummonInstance==0 && c.Health<=0).ToString();
            arenaEnemySouls.text=page.Allies.Count(c=>c.SummonInstance==0 && c.Health<=0).ToString();
            if(arenaAutoButton) arenaAutoButton.color=page.ArenaAutomatic?Color.white:new Color(.75f,.75f,.75f);
        }
    }
}
