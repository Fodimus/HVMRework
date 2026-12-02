using System;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        const float WaveHoldSeconds=1.8f, WavePanSeconds=2.1f, WaveFadeSeconds=.26f;
        bool IsCampaignBattle => current==Screen.Battle && battle!=null && !battle.IsArena && stage!=null &&
            progress.Profile.attempt?.Kind==StageAttemptKind.Campaign;
        bool IsFirstEpisodeBattle => IsCampaignBattle && stage.Id==1;
        int episodeSpeed=1,episodeGold,episodeLoot,episodeKills,dialogLine;
        bool episodeMuted,episodeVictoryShown,episodeDialoguePending;
        float travelSeconds,episodeVictorySeconds,episodeRevealSeconds;
        long episodeThirdWaveTick;
        bool runningToWave;

        void BindEpisodeBattle()
        {
            view.EpisodeBattlePart.EpisodePauseRequested+=()=>{
                if (!IsCampaignBattle || view.EpisodeBattlePart.EpisodeFrozen || travelSeconds>0 || episodeVictoryShown) return;
                view.EpisodeBattlePart.EpisodeFrozen=true;
                view.EpisodeModalPart.OpenEpisodePause(battle.Heroes.Select(Card).ToArray(),IsFirstEpisodeBattle && !progress.Profile.introductoryBattleWon
                    ? null : ()=>
                    {
                        if(!IsCampaignBattle || !view.EpisodeBattlePart.EpisodeFrozen || settling) return;
                        view.EpisodeModalPart.CloseEpisodeModal();
                        view.EpisodeBattlePart.EpisodeFrozen=false;
                        battle.RetireFromCampaign();
                        Conclude();
                    });
            };
            view.EpisodeBattlePart.EpisodeResumeRequested+=()=>{
                if (!IsCampaignBattle || !view.EpisodeBattlePart.EpisodeFrozen || dialogLine!=0) return;
                view.EpisodeModalPart.CloseEpisodeModal();
                view.EpisodeBattlePart.EpisodeFrozen=false;
            };
            view.EpisodeBattlePart.EpisodeDialogRequested+=()=>{
                if (!IsFirstEpisodeBattle || dialogLine==0) return;
                if(dialogLine==1) { dialogLine=2; view.EpisodeModalPart.OpenEpisodeDialog(false); }
                else { dialogLine=0; view.EpisodeModalPart.CloseEpisodeModal(); view.EpisodeBattlePart.EpisodeFrozen=false; }
            };
            view.EpisodeBattlePart.EpisodeSpeedRequested+=()=>{
                if(!IsCampaignBattle || view.EpisodeBattlePart.EpisodeFrozen) return;
                episodeSpeed=episodeSpeed==1?2:1;
                view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,battle.AutoPartyUltimates,episodeMuted);
            };
            view.EpisodeBattlePart.EpisodeAutoRequested+=()=>{
                if(!IsCampaignBattle || view.EpisodeBattlePart.EpisodeFrozen) return;
                battle.AutoPartyUltimates=!battle.AutoPartyUltimates;
                view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,battle.AutoPartyUltimates,episodeMuted);
            };
            view.EpisodeBattlePart.EpisodeSoundRequested+=()=>{
                if(!IsCampaignBattle) return;
                ToggleCampaignSound();
                view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,battle.AutoPartyUltimates,episodeMuted);
            };
        }

        void ResetEpisodePresentation()
        {
            episodeSpeed=1;
            episodeGold=episodeLoot=episodeKills=dialogLine=0;
            travelSeconds=episodeVictorySeconds=episodeRevealSeconds=0;
            runningToWave=false;
            episodeVictoryShown=false;
            episodeDialoguePending=false;
            view.EpisodeBattlePart.EpisodeFrozen=false;
        }

        void ObserveEpisode(BattleEvent e)
        {
            if(e.Kind==BattleEventKind.Haste && e.Target!=null)
                view.ActorMotionPart.ShowEpisodeLichHaste(IsAlly(e.Target),SideIndex(e.Target),e.Amount);
            if(e.Kind==BattleEventKind.Death && e.Target!=null)
            {
                view.ActorMotionPart.ShowFigureDeath(IsAlly(e.Target),SideIndex(e.Target));
                if(!e.Target.IsEnemy || e.Target.IsSummon) return;
                if(e.Actor!=null && !e.Actor.IsEnemy) view.ActorMotionPart.ShowEpisodeKill(true,SideIndex(e.Actor));
                episodeKills++;
                if(IsFirstEpisodeBattle && !progress.Profile.introductoryBattleWon)
                {
                    episodeGold+=100;
                    episodeLoot=Math.Min(episodeKills,stage.FirstRewards.Count(r=>r.Type==1 && r.Amount>0));
                }
                else
                {
                    var enemy=stage.Waves[battle.WaveNumber-1].Enemies.FirstOrDefault(m=>m.Slot==e.Target.Slot);
                    if(enemy!=null) episodeGold+=enemy.Money;
                }
                view.EpisodeBattlePart.EpisodeCounters(episodeGold,episodeLoot);
            }
            if(e.Kind==BattleEventKind.WaveStarted && battle.WaveNumber>1)
            {
                travelSeconds=WaveHoldSeconds+WavePanSeconds+WaveFadeSeconds;
                runningToWave=false;
                view.EpisodeBattlePart.EpisodeTransition(false,0);
            }
        }

        bool UpdateEpisodePresentation()
        {
            if(view.EpisodeBattlePart.EpisodeFrozen) return true;
            float dt=Time.deltaTime*episodeSpeed;
            if(episodeRevealSeconds>0)
            {
                CountTravelClock(Mathf.Min(dt,episodeRevealSeconds));
                episodeRevealSeconds=Mathf.Max(0,episodeRevealSeconds-dt);
                view.EpisodeBattlePart.EpisodeTransition(false,episodeRevealSeconds/WaveFadeSeconds);
                if(episodeRevealSeconds<=0 && IsFirstEpisodeBattle && battle.WaveNumber==3 && !progress.Profile.introductoryBattleWon)
                {
                    episodeDialoguePending=true;
                    episodeThirdWaveTick=battle.CurrentTick;
                }
                return true;
            }
            if(travelSeconds>0)
            {
                float before=travelSeconds;
                travelSeconds=Mathf.Max(0,travelSeconds-dt);
                CountTravelClock(Mathf.Max(0,Mathf.Min(before,WavePanSeconds+WaveFadeSeconds)-travelSeconds));
                if(travelSeconds>WavePanSeconds+WaveFadeSeconds)
                {
                    view.EpisodeBattlePart.EpisodeTransition(travelSeconds<WaveHoldSeconds+WavePanSeconds+WaveFadeSeconds-.4f,0);
                    return true;
                }
                if(!runningToWave) { view.ActorMotionPart.BeginWaveTravel(WavePanSeconds); runningToWave=true; }
                float portion=Mathf.Clamp01(1-(travelSeconds-WaveFadeSeconds)/WavePanSeconds);
                view.ActorMotionPart.AdvanceWaveTravel(portion);
                view.EpisodeBattlePart.EpisodeCamera(battle.WaveNumber-2+Mathf.SmoothStep(0,1,portion));
                view.EpisodeBattlePart.EpisodeTransition(false,1-Mathf.Clamp01(travelSeconds/WaveFadeSeconds));
                if(travelSeconds>0) return true;
                DrawBattle();
                episodeRevealSeconds=WaveFadeSeconds;
                return true;
            }
            if(episodeVictorySeconds>0)
            {
                episodeVictorySeconds=Mathf.Max(0,episodeVictorySeconds-dt);
                if(episodeVictorySeconds<=0) Conclude();
                return true;
            }
            return false;
        }

        void CountTravelClock(float delta)
        {
            battle.CountEpisodeTravel(delta);
            view.EpisodeBattlePart.EpisodeClock(battle.RemainingSeconds);
        }

        void TickEpisodeBattle(float elapsed)
        {
            float step=1f/BattleSession.ArenaTicksPerSecond;
            while(elapsed>0 && battle.Status==BattleStatus.Running && travelSeconds<=0 && !view.EpisodeBattlePart.EpisodeFrozen)
            {
                float portion=Mathf.Min(elapsed,step);
                battle.Tick(portion);
                elapsed-=portion;
                if(episodeDialoguePending)
                {
                    var boss=battle.Enemies.FirstOrDefault(e=>e.UnitId==19);
                    var leader=battle.Heroes.FirstOrDefault(e=>e.UnitId==1 && e.IsAlive) ??
                        battle.Heroes.FirstOrDefault(e=>e.IsAlive);
                    // In the web introduction both speakers have finished their approach.
                    // A ranged replacement leader can engage from farther back on a restored save.
                    bool engaged=boss!=null && leader!=null && Mathf.Abs(boss.PositionX-leader.PositionX)<=
                        Mathf.Min(leader.BasicSkill.Fields.Number("max_range")+2,130) && leader.CastTime>0;
                    if(engaged || battle.CurrentTick-episodeThirdWaveTick>=5*BattleSession.ArenaTicksPerSecond)
                    {
                        episodeDialoguePending=false;
                        DrawBattle();
                        view.EpisodeBattlePart.EpisodeFrozen=true;
                        dialogLine=1;
                        view.EpisodeModalPart.OpenEpisodeDialog(true);
                    }
                }
            }
        }

        bool WaitForEpisodeResult()
        {
            if(battle.Status!=BattleStatus.Victory || episodeVictoryShown) return false;
            episodeVictoryShown=true;
            episodeVictorySeconds=1.15f;
            DrawBattle();
            view.ActorMotionPart.ShowBattleCheer();
            return true;
        }
    }
}
