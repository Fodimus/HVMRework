using System;
using System.Collections.Generic;
using BattleArena.Combat;
using UnityEngine;
using BattleArena.Tables;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    internal sealed class BattleAudio
    {
        [Serializable] sealed class Catalog { public Rig[] rigs; }
        [Serializable] sealed class Rig { public string rig; public Motion[] actions; }
        [Serializable] sealed class Motion { public string action; public Cue[] cues; }
        [Serializable] sealed class Cue { public float time; public string clip; }
        struct Pending
        {
            public BattleFighter owner;
            public int generation;
            public long tick;
            public bool death;
            public string clip;
        }

        const string Root = "BattleArena/Audio/";
        readonly Dictionary<string, Dictionary<string, Cue[]>> motions = new(StringComparer.OrdinalIgnoreCase);
        readonly Dictionary<string, AudioClip> clips = new();
        readonly List<Pending> pending = new();
        readonly AudioSource effects, music;
        BattleSession playing;
        int soundFrame, soundsThisFrame;
        float nextFallback;

#if DEVELOPMENT_BUILD || UNITY_EDITOR
        internal event Action<string, long, int> Played;
#endif

        internal BattleAudio(AudioSource effects, AudioSource music)
        {
            this.effects = effects;
            this.music = music;
            effects.playOnAwake = music.playOnAwake = false;
            music.loop = true;
            music.priority = 40;
            foreach (var rig in GameData.Read<Catalog>(Root+"Cues").rigs)
            {
                var actions = new Dictionary<string, Cue[]>(StringComparer.OrdinalIgnoreCase);
                foreach (var action in rig.actions) actions[action.action] = action.cues;
                motions.Add(rig.rig, actions);
            }
        }

        internal void Volume(int song, int sfx)
        {
            music.volume = Mathf.Clamp01(song / 100f);
            effects.volume = Mathf.Clamp01(sfx / 100f);
        }

        AudioClip Clip(string key)
        {
            if (!clips.TryGetValue(key, out var clip)) clips.Add(key,clip=GameAssets.Load<AudioClip>(Root+key));
            return clip;
        }

        internal void Tick(BattleSession battle)
        {
            string track = battle == null ? "city_music" : "battle_theme";
            if (!music.clip || music.clip.name != track)
            {
                music.clip = Clip(track);
                if (music.clip) music.Play();
            }
            SelectBattle(battle);
            if (battle != null) Flush(battle.ArenaBattle.CurrentTick);
        }

        void SelectBattle(BattleSession battle)
        {
            if (playing == battle) return;
            pending.Clear();
            playing = battle;
            nextFallback = 0;
        }

        internal void Interface(string key) => Play(key, .65f, 0);

        void Play(string key, float gain, long tick, int owner=0)
        {
            if (effects.volume <= 0) return;
            var clip = Clip(key);
            if (!clip) return;
            effects.PlayOneShot(clip, gain);
#if DEVELOPMENT_BUILD || UNITY_EDITOR
            Played?.Invoke(clip.name, tick, owner);
#endif
        }

        internal void Observe(BattleSession battle, BattleEvent e)
        {
            SelectBattle(battle);
            long tick = battle.ArenaBattle.CurrentTick;
            Flush(tick);
            if (e.Kind == BattleEventKind.WaveStarted) { pending.Clear(); return; }
            bool death = e.Kind == BattleEventKind.Death;
            if (!death && e.Kind != BattleEventKind.Attack && e.Kind != BattleEventKind.Ultimate) return;
            var actor = death ? e.Target : e.Actor;
            if (actor == null) return;
            string action = death ? "death" : actor.AudioAction;
            if (motions.TryGetValue(actor.Rig, out var actions) && !string.IsNullOrEmpty(action) && actions.TryGetValue(action, out var cues))
            {
                float rate = death ? 1 : actor.AudioActionSpeed;
                foreach (var cue in cues)
                    pending.Add(new Pending { owner=actor, generation=actor.CastGeneration, death=death,
                        tick=tick+(long)Math.Ceiling(cue.time*BattleSession.ArenaTicksPerSecond/rate-.00001), clip=cue.clip });
                Flush(tick);
            }
            else if (!death && Time.unscaledTime >= nextFallback)
            {
                string key = actor.TryGetAbility(e.SkillId,out var ability) && ability.Number("damage_type")==3 ?
                    "snd_healing_1" : e.Kind==BattleEventKind.Ultimate ? "snd_ballistic_shot_1" : "snd_attack";
                Play(key,.32f,tick);
                nextFallback=Time.unscaledTime+.14f;
            }
        }

        void Flush(long tick)
        {
            if (Time.frameCount != soundFrame) { soundFrame=Time.frameCount; soundsThisFrame=0; }
            for (int i=0;i<pending.Count;)
            {
                var cue=pending[i];
                if (!cue.death && (!cue.owner.IsAlive || cue.owner.CastGeneration!=cue.generation)) { pending.RemoveAt(i); continue; }
                if (cue.tick > tick) { i++; continue; }
                pending.RemoveAt(i);
                if (soundsThisFrame < 12)
                {
                    soundsThisFrame++;
                    Play("Actors/"+cue.clip,.52f,tick,cue.owner.UnitId);
                }
            }
        }
    }
}
