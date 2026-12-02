using System;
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
