using System;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignFirstEpisodeBattle
    {

        readonly CampaignScene core;
        internal CampaignFirstEpisodeBattle(CampaignScene core) => this.core = core;
        internal         const float WaveHoldSeconds=1.8f, WavePanSeconds=2.1f, WaveFadeSeconds=.26f;
        internal bool IsCampaignBattle => core.current==CampaignScreen.Battle && core.battle!=null && !core.battle.ArenaBattle.IsArena && core.stage!=null &&
            core.progress.Profile.attempt?.Kind==StageAttemptKind.Campaign;
        internal bool IsFirstEpisodeBattle => IsCampaignBattle && core.stage.Id==1;
        internal int episodeSpeed=1,episodeGold,episodeLoot,episodeKills,dialogLine;
        internal bool episodeMuted,episodeVictoryShown,episodeDialoguePending;
        internal float travelSeconds,episodeVictorySeconds,episodeRevealSeconds;
        internal long episodeThirdWaveTick;
        internal bool runningToWave;

        internal void BindEpisodeBattle()
        {
            core.view.EpisodeBattlePart.EpisodePauseRequested+=()=>{
                if (!IsCampaignBattle || core.view.EpisodeBattlePart.EpisodeFrozen || travelSeconds>0 || episodeVictoryShown) return;
                core.view.EpisodeBattlePart.EpisodeFrozen=true;
                core.view.EpisodeModalPart.OpenEpisodePause(core.battle.Heroes.Select(core.BattleFlow.Card).ToArray(),IsFirstEpisodeBattle && !core.progress.Profile.introductoryBattleWon
                    ? null : ()=>
                    {
                        if(!IsCampaignBattle || !core.view.EpisodeBattlePart.EpisodeFrozen || core.settling) return;
                        core.view.EpisodeModalPart.CloseEpisodeModal();
                        core.view.EpisodeBattlePart.EpisodeFrozen=false;
                        core.battle.RetireFromCampaign();
                        core.BattleFlow.Conclude();
                    });
            };
            core.view.EpisodeBattlePart.EpisodeResumeRequested+=()=>{
                if (!IsCampaignBattle || !core.view.EpisodeBattlePart.EpisodeFrozen || dialogLine!=0) return;
                core.view.EpisodeModalPart.CloseEpisodeModal();
                core.view.EpisodeBattlePart.EpisodeFrozen=false;
            };
            core.view.EpisodeBattlePart.EpisodeDialogRequested+=()=>{
                if (!IsFirstEpisodeBattle || dialogLine==0) return;
                if(dialogLine==1) { dialogLine=2; core.view.EpisodeModalPart.OpenEpisodeDialog(false); }
                else { dialogLine=0; core.view.EpisodeModalPart.CloseEpisodeModal(); core.view.EpisodeBattlePart.EpisodeFrozen=false; }
            };
            core.view.EpisodeBattlePart.EpisodeSpeedRequested+=()=>{
                if(!IsCampaignBattle || core.view.EpisodeBattlePart.EpisodeFrozen) return;
                episodeSpeed=episodeSpeed==1?2:1;
                core.view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,core.battle.AutoPartyUltimates,episodeMuted);
            };
            core.view.EpisodeBattlePart.EpisodeAutoRequested+=()=>{
                if(!IsCampaignBattle || core.view.EpisodeBattlePart.EpisodeFrozen) return;
                core.battle.AutoPartyUltimates=!core.battle.AutoPartyUltimates;
                core.view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,core.battle.AutoPartyUltimates,episodeMuted);
            };
            core.view.EpisodeBattlePart.EpisodeSoundRequested+=()=>{
                if(!IsCampaignBattle) return;
                core.CampaignFirstEpisode.ToggleCampaignSound();
                core.view.EpisodeBattlePart.EpisodeSettings(episodeSpeed,core.battle.AutoPartyUltimates,episodeMuted);
            };
        }

        internal void ResetEpisodePresentation()
        {
            episodeSpeed=1;
            episodeGold=episodeLoot=episodeKills=dialogLine=0;
            travelSeconds=episodeVictorySeconds=episodeRevealSeconds=0;
            runningToWave=false;
            episodeVictoryShown=false;
            episodeDialoguePending=false;
            core.view.EpisodeBattlePart.EpisodeFrozen=false;
        }

        internal void ObserveEpisode(BattleEvent e)
        {
            if(e.Kind==BattleEventKind.Haste && e.Target!=null)
                core.view.ActorMotionPart.ShowEpisodeLichHaste(core.CampaignArena.IsAlly(e.Target),core.BattleFlow.SideIndex(e.Target),e.Amount);
            if(e.Kind==BattleEventKind.Death && e.Target!=null)
            {
                core.view.ActorMotionPart.ShowFigureDeath(core.CampaignArena.IsAlly(e.Target),core.BattleFlow.SideIndex(e.Target));
                if(!e.Target.IsEnemy || e.Target.IsSummon) return;
                if(e.Actor!=null && !e.Actor.IsEnemy) core.view.ActorMotionPart.ShowEpisodeKill(true,core.BattleFlow.SideIndex(e.Actor));
                episodeKills++;
                if(IsFirstEpisodeBattle && !core.progress.Profile.introductoryBattleWon)
                {
                    episodeGold+=100;
                    episodeLoot=Math.Min(episodeKills,core.stage.FirstRewards.Count(r=>r.Type==1 && r.Amount>0));
                }
                else
                {
                    var enemy=core.stage.Waves[core.battle.WaveNumber-1].Enemies.FirstOrDefault(m=>m.Slot==e.Target.Slot);
                    if(enemy!=null) episodeGold+=enemy.Money;
                }
                core.view.EpisodeBattlePart.EpisodeCounters(episodeGold,episodeLoot);
            }
            if(e.Kind==BattleEventKind.WaveStarted && core.battle.WaveNumber>1)
            {
                travelSeconds=WaveHoldSeconds+WavePanSeconds+WaveFadeSeconds;
                runningToWave=false;
                core.view.EpisodeBattlePart.EpisodeTransition(false,0);
            }
        }

        internal bool UpdateEpisodePresentation()
        {
            if(core.view.EpisodeBattlePart.EpisodeFrozen) return true;
            float dt=Time.deltaTime*episodeSpeed;
            if(episodeRevealSeconds>0)
            {
                CountTravelClock(Mathf.Min(dt,episodeRevealSeconds));
                episodeRevealSeconds=Mathf.Max(0,episodeRevealSeconds-dt);
                core.view.EpisodeBattlePart.EpisodeTransition(false,episodeRevealSeconds/WaveFadeSeconds);
                if(episodeRevealSeconds<=0 && IsFirstEpisodeBattle && core.battle.WaveNumber==3 && !core.progress.Profile.introductoryBattleWon)
                {
                    episodeDialoguePending=true;
                    episodeThirdWaveTick=core.battle.ArenaBattle.CurrentTick;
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
                    core.view.EpisodeBattlePart.EpisodeTransition(travelSeconds<WaveHoldSeconds+WavePanSeconds+WaveFadeSeconds-.4f,0);
                    return true;
                }
                if(!runningToWave) { core.view.ActorMotionPart.BeginWaveTravel(WavePanSeconds); runningToWave=true; }
                float portion=Mathf.Clamp01(1-(travelSeconds-WaveFadeSeconds)/WavePanSeconds);
                core.view.ActorMotionPart.AdvanceWaveTravel(portion);
                core.view.EpisodeBattlePart.EpisodeCamera(core.battle.WaveNumber-2+Mathf.SmoothStep(0,1,portion));
                core.view.EpisodeBattlePart.EpisodeTransition(false,1-Mathf.Clamp01(travelSeconds/WaveFadeSeconds));
                if(travelSeconds>0) return true;
                core.BattleFlow.DrawBattle();
                episodeRevealSeconds=WaveFadeSeconds;
                return true;
            }
            if(episodeVictorySeconds>0)
            {
                episodeVictorySeconds=Mathf.Max(0,episodeVictorySeconds-dt);
                if(episodeVictorySeconds<=0) core.BattleFlow.Conclude();
                return true;
            }
            return false;
        }

        internal void CountTravelClock(float delta)
        {
            core.battle.CountEpisodeTravel(delta);
            core.view.EpisodeBattlePart.EpisodeClock(core.battle.RemainingSeconds);
        }

        internal void TickEpisodeBattle(float elapsed)
        {
            float step=1f/BattleSession.ArenaTicksPerSecond;
            while(elapsed>0 && core.battle.Status==BattleStatus.Running && travelSeconds<=0 && !core.view.EpisodeBattlePart.EpisodeFrozen)
            {
                float portion=Mathf.Min(elapsed,step);
                core.battle.Tick(portion);
                elapsed-=portion;
                if(episodeDialoguePending)
                {
                    var boss=core.battle.Enemies.FirstOrDefault(e=>e.UnitId==19);
                    var leader=core.battle.Heroes.FirstOrDefault(e=>e.UnitId==1 && e.IsAlive) ??
                        core.battle.Heroes.FirstOrDefault(e=>e.IsAlive);
                    // In the web introduction both speakers have finished their approach.
                    // A ranged replacement leader can engage from farther back on a restored save.
                    bool engaged=boss!=null && leader!=null && Mathf.Abs(boss.PositionX-leader.PositionX)<=
                        Mathf.Min(leader.BasicSkill.Fields.Number("max_range")+2,130) && leader.CastTime>0;
                    if(engaged || core.battle.ArenaBattle.CurrentTick-episodeThirdWaveTick>=5*BattleSession.ArenaTicksPerSecond)
                    {
                        episodeDialoguePending=false;
                        core.BattleFlow.DrawBattle();
                        core.view.EpisodeBattlePart.EpisodeFrozen=true;
                        dialogLine=1;
                        core.view.EpisodeModalPart.OpenEpisodeDialog(true);
                    }
                }
            }
        }

        internal bool WaitForEpisodeResult()
        {
            if(core.battle.Status!=BattleStatus.Victory || episodeVictoryShown) return false;
            episodeVictoryShown=true;
            episodeVictorySeconds=1.15f;
            core.BattleFlow.DrawBattle();
            core.view.ActorMotionPart.ShowBattleCheer();
            return true;
        }
    }
}
