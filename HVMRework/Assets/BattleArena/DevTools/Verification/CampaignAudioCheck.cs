#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignAudioCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignAudioCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator AudioScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("CitySettings");
            yield return null;
            var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            var channels=game.GetComponents<AudioSource>();
            var song=channels.Single(s=>s.loop);
            var effects=channels.Single(s=>!s.loop);
            CampaignPlayerCheck.Require(song.clip && song.clip.name=="city_music" && song.isPlaying,"City music hasn't started.");
            CampaignPlayerCheck.Click("CitySettings");
            var musicSlider=GameObject.Find("MusicVolume").GetComponent<Slider>();
            var effectsSlider=GameObject.Find("EffectsVolume").GetComponent<Slider>();
            if (core.checkMode=="audio-settings")
            {
                CampaignPlayerCheck.Require(musicSlider.value==50 && effectsSlider.value==50,"New profile volume.");
                effectsSlider.value=0; musicSlider.value=0;
                CampaignPlayerCheck.Require(effects.volume==0 && song.volume==0,"Mute didn't reach audio outputs.");
                effectsSlider.value=61; musicSlider.value=27;
                yield return new WaitForEndOfFrame(); core.Capture("audio-settings.png");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CitySettings");
                CampaignPlayerCheck.Require(core.Saved().audioConfigured && core.Saved().PlayerJourneyCampaignAudio.MusicLevel==27 && core.Saved().PlayerJourneyCampaignAudio.EffectsLevel==61,"Audio preferences not written.");
                yield break;
            }
            CampaignPlayerCheck.Require(musicSlider.value==27 && effectsSlider.value==61 && Mathf.Abs(song.volume-.27f)<.001f &&
                Mathf.Abs(effects.volume-.61f)<.001f,"Preferences not applied after restart.");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter1"); CampaignPlayerCheck.Click("WorldChapter1");
            yield return CampaignPlayerCheck.AwaitButton("Stage1"); CampaignPlayerCheck.Click("Stage1"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            var lines=new List<string>{"tick\tunit\trecording"};
            bool thunder=false, ultimate=false;
            void Played(string key,long tick,int owner)
            {
                if (owner==0) return;
                lines.Add($"{tick}\t{owner}\t{key}");
                if (owner==1 && key=="snd_blow_sword_2") thunder=true;
                if (owner==1 && key=="snd_biara_ability_1_ult") ultimate=true;
            }
            game.CampaignAudio.AudioForVerification.Played+=Played;
            float speed=Time.timeScale;
            try
            {
                CampaignPlayerCheck.Click("StartBattle"); yield return null; yield return null;
                CampaignPlayerCheck.Require(song.clip && song.clip.name=="battle_theme" && song.isPlaying,"Fight did not switch the music.");
                var samples=new float[1024]; float peak=0;
                Time.timeScale=3;
                float until=Time.realtimeSinceStartup+100;
                while (!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<until)
                {
                    foreach (var id in new[]{1,2,45}) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    song.GetOutputData(samples,0);
                    foreach(float sample in samples) peak=Mathf.Max(peak,Mathf.Abs(sample));
                    yield return null;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign"); yield return null;
                CampaignPlayerCheck.Require(thunder && ultimate && song.clip.name=="city_music" && song.isPlaying && core.Saved().completedStages.Contains(1),
                    $"Audio on victory or authored cues missing: attack={thunder}, ultimate={ultimate}.");
                Debug.Log($"AUDIO_CHECK markers={lines.Count-1} peak={peak} mixerHz={AudioSettings.outputSampleRate}");
            }
            finally
            {
                Time.timeScale=speed;
                game.CampaignAudio.AudioForVerification.Played-=Played;
                File.WriteAllLines(Path.Combine(core.folder,"audio-events.tsv"),lines);
            }
        }
    }
}
#endif
