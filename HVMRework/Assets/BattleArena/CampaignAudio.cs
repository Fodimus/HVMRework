using System;
using BattleArena.Presentation;
using UnityEngine;
namespace BattleArena
{
    internal sealed class CampaignAudio
    {

        readonly CampaignScene core;
        internal CampaignAudio(CampaignScene core) => this.core = core;
        internal BattleAudio audioPlayer;
#if DEVELOPMENT_BUILD || UNITY_EDITOR
        internal BattleAudio AudioForVerification => audioPlayer;
#endif
        internal int musicLevel=50, effectsLevel=50;
        internal float audioSaveAt;
        internal bool audioDirty;

        internal void BindAudio()
        {
            audioPlayer=new BattleAudio(core.sound,core.gameObject.AddComponent<AudioSource>());
            core.view.AudioSettingsView.SettingsRequested+=ShowAudioSettings;
            core.view.AudioSettingsView.AudioChanged+=(music,effects)=>
            {
                bool changedEffects=effectsLevel!=effects;
                musicLevel=music; effectsLevel=effects;
                audioPlayer.Volume(music,effects);
                if (changedEffects && !audioDirty) audioPlayer.Interface("tap_gui");
                audioDirty=true;
                audioSaveAt=Time.unscaledTime+.35f;
            };
        }

        internal void RestoreAudio()
        {
            musicLevel=core.progress.Profile.PlayerJourneyCampaignAudio.MusicLevel;
            effectsLevel=core.progress.Profile.PlayerJourneyCampaignAudio.EffectsLevel;
            audioPlayer.Volume(musicLevel,effectsLevel);
        }

        internal void ShowAudioSettings()
        {
            core.current=CampaignScreen.AudioSettings;
            core.view.AudioSettingsView.ShowAudioSettings(musicLevel,effectsLevel);
        }

        internal void SaveAudio()
        {
            if (!audioDirty || core.progress==null) return;
            core.progress.CampaignAudioComponent.SaveAudio(musicLevel,effectsLevel);
            audioDirty=false;
        }

        internal void LateUpdate()
        {
            if (audioPlayer==null || core.progress==null) return;
            bool fighting=core.current==CampaignScreen.Battle || core.current==CampaignScreen.ArenaOnline || core.current==CampaignScreen.ArenaTraining || core.current==CampaignScreen.TournamentReplay;
            audioPlayer.Tick(fighting ? core.battle : null);
            if (audioDirty && Time.unscaledTime>=audioSaveAt) SaveAudio();
        }

        internal void OnApplicationPause(bool paused) { if (paused) SaveAudio(); }
        internal void OnApplicationQuit() => SaveAudio();
    }
}
