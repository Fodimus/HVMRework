using System;
using UnityEngine;
namespace BattleArena.Progression
{
    internal sealed class PlayerJourneyCampaignAudio
    {

        readonly PlayerJourney core;
        internal PlayerJourneyCampaignAudio(PlayerJourney core) => this.core = core;
        public int MusicLevel => core.audioConfigured ? Mathf.Clamp(core.musicVolume,0,100) : 50;
        public int EffectsLevel => core.audioConfigured ? Mathf.Clamp(core.effectsVolume,0,100) : 50;
    }

    internal sealed class CampaignAudioComponent
    {

        readonly CampaignProgress core;
        internal CampaignAudioComponent(CampaignProgress core) => this.core = core;
        public void SaveAudio(int music, int effects)
        {
            if (core.Profile.PlayerJourneyCampaignAudio.MusicLevel==music && core.Profile.PlayerJourneyCampaignAudio.EffectsLevel==effects) return;
            core.Profile=core.store.Change(p=>
            {
                p.audioConfigured=true;
                p.musicVolume=Mathf.Clamp(music,0,100);
                p.effectsVolume=Mathf.Clamp(effects,0,100);
            });
        }
    }
}
