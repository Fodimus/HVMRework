using System;
using BattleArena.Presentation;
using UnityEngine;
namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        BattleAudio audioPlayer;
#if DEVELOPMENT_BUILD || UNITY_EDITOR
        internal BattleAudio AudioForVerification => audioPlayer;
#endif
        int musicLevel=50, effectsLevel=50;
        float audioSaveAt;
        bool audioDirty;

        void BindAudio()
        {
            audioPlayer=new BattleAudio(sound,gameObject.AddComponent<AudioSource>());
            view.AudioSettingsView.SettingsRequested+=ShowAudioSettings;
            view.AudioSettingsView.AudioChanged+=(music,effects)=>
            {
                bool changedEffects=effectsLevel!=effects;
                musicLevel=music; effectsLevel=effects;
                audioPlayer.Volume(music,effects);
                if (changedEffects && !audioDirty) audioPlayer.Interface("tap_gui");
                audioDirty=true;
                audioSaveAt=Time.unscaledTime+.35f;
            };
        }

        void RestoreAudio()
        {
            musicLevel=progress.Profile.MusicLevel;
            effectsLevel=progress.Profile.EffectsLevel;
            audioPlayer.Volume(musicLevel,effectsLevel);
        }

        void ShowAudioSettings()
        {
            current=Screen.AudioSettings;
            view.AudioSettingsView.ShowAudioSettings(musicLevel,effectsLevel);
        }

        void SaveAudio()
        {
            if (!audioDirty || progress==null) return;
            progress.SaveAudio(musicLevel,effectsLevel);
            audioDirty=false;
        }

        void LateUpdate()
        {
            if (audioPlayer==null || progress==null) return;
            bool fighting=current==Screen.Battle || current==Screen.ArenaOnline || current==Screen.ArenaTraining || current==Screen.TournamentReplay;
            audioPlayer.Tick(fighting ? battle : null);
            if (audioDirty && Time.unscaledTime>=audioSaveAt) SaveAudio();
        }

        void OnApplicationPause(bool paused) { if (paused) SaveAudio(); }
        void OnApplicationQuit() => SaveAudio();
    }
}
