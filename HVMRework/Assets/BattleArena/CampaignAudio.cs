using System;
using BattleArena.Presentation;
using UnityEngine;

namespace BattleArena.Progression
{
    public sealed partial class PlayerJourney
    {
        public bool audioConfigured;
        public int musicVolume, effectsVolume;
        public int MusicLevel => audioConfigured ? Mathf.Clamp(musicVolume,0,100) : 50;
        public int EffectsLevel => audioConfigured ? Mathf.Clamp(effectsVolume,0,100) : 50;
    }

    public sealed partial class CampaignProgress
    {
        public void SaveAudio(int music, int effects)
        {
            if (Profile.MusicLevel==music && Profile.EffectsLevel==effects) return;
            Profile=store.Change(p=>
            {
                p.audioConfigured=true;
                p.musicVolume=Mathf.Clamp(music,0,100);
                p.effectsVolume=Mathf.Clamp(effects,0,100);
            });
        }
    }
}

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
            view.SettingsRequested+=ShowAudioSettings;
            view.AudioChanged+=(music,effects)=>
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
            view.ShowAudioSettings(musicLevel,effectsLevel);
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
