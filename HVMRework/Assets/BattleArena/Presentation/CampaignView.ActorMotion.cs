using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ActorMotionPart
    {

        readonly CampaignView core;
        internal ActorMotionPart(CampaignView core) => this.core = core;
        internal         readonly Dictionary<(int unit,bool firstEpisodeLook),Dictionary<string,MotionClip>> motionClips = new();
        internal int figureClockFrame = -1;
        internal float figureClock;
        internal float episodeMotionSpeed=1;
        internal bool waveTravelling;
        internal RectTransform ultimateBadge;
        internal int ultimateFocusSerial;

        internal float FigureTime
        {
            get
            {
                if (figureClockFrame != Time.frameCount)
                {
                    figureClockFrame = Time.frameCount;
                    if (core.screenType != "Battle" || !core.EpisodeBattlePart.EpisodeFrozen)
                        figureClock += Time.deltaTime*(core.screenType=="Battle" && core.EpisodeBattlePart.episodeHud ? episodeMotionSpeed : 1);
                }
                return figureClock;
            }
        }

        internal void ReadMotionClips()
        {
            foreach (string folder in new[]{"ActorMotion","HeroCheers"})
            {
                var manifest=GameData.ReadOptional<MotionClips>("BattleArena/Presentation/"+folder+"/Clips");
                if (manifest == null) continue;
                foreach (var clip in manifest.clips)
                {
                    clip.resourceFolder="BattleArena/Presentation/"+folder+"/";
                    var key=(clip.unitId,clip.firstEpisodeLook);
                    if (!motionClips.TryGetValue(key,out var actions))
                        motionClips.Add(key,actions=new Dictionary<string,MotionClip>(StringComparer.OrdinalIgnoreCase));
                    actions.Add(clip.action,clip);
                }
            }
        }

        internal void ReleaseMotion(int unit,bool firstEpisodeLook)
        {
            if(!motionClips.TryGetValue((unit,firstEpisodeLook),out var actions)) return;
            foreach(var clip in actions.Values)
            {
                if(clip.sheet) GameAssets.Release(clip.sheet);
                if(clip.detailSheet) GameAssets.Release(clip.detailSheet);
                clip.sheet=clip.detailSheet=null;
            }
        }

        // Hold the old formation while the controller pans to the next encounter.
        // Progress is the same clamped 0–1 clock that drives the camera.
        public void BeginWaveTravel(float duration)
        {
            if (core.screenType!="Battle" || waveTravelling || duration<=0) return;
            core.CampaignBattleView.ArrangeFormation();
            waveTravelling=true;
            foreach (var token in core.CampaignBattleView.allied)
            {
                token.TravelStart=token.Root.anchoredPosition;
                if (token.LastHealth>0) token.Figure?.StartTravel();
            }
        }

        public void AdvanceWaveTravel(float progress)
        {
            if (!waveTravelling || core.screenType!="Battle") return;
            float translation=CampaignView.Width*.42f*Mathf.Clamp01(progress);
            foreach (var token in core.CampaignBattleView.allied)
            {
                if(token.LastHealth<=0) continue;
                var position=token.TravelStart+Vector2.right*translation;
                token.Root.anchoredPosition=position;
                token.Plate.anchoredPosition=position;
            }
        }

        public void ShowFigureDeath(bool isAlly,int index)
        {
            var team=isAlly ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (core.screenType!="Battle" || index<0 || index>=team.Count) return;
            var token=team[index];
            token.LastHealth=0;
            if(core.EpisodeBattlePart.episodeHud) token.Plate.gameObject.SetActive(false);
            token.Figure?.SetAlive(false);
        }

        public void ShowBattleCheer()
        {
            if (core.screenType!="Battle") return;
            foreach (var token in core.CampaignBattleView.allied) token.Figure?.Cheer();
        }

        public void ShowEpisodeKill(bool alliedKiller,int index)
        {
            var team=alliedKiller ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if(!core.EpisodeBattlePart.episodeHud || core.screenType!="Battle" || index<0 || index>=team.Count) return;
            EpisodeNotice(team[index],"EpisodeKill","Убийство",new Color32(255,148,54,255), cancel: core.destroyCancellationToken).Forget();
        }

        internal void UpdateEpisodeStun(BattleToken token,bool stunned)
        {
            token.EpisodeStunned=stunned;
            if(!stunned || token.StunRings) return;
            float width=core.screen.rect.height*.105f;
            var root=token.Actor;
            var rings=CampaignView.Picture(root,"StunRings",root.rect.width*.5f-width*.5f,40,width,width*.75f,core.EpisodeBattlePart.EpisodeArt("Stun"));
            token.StunRings=rings;
            AnimateEpisodeStun(token,rings, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask AnimateEpisodeStun(BattleToken token,RawImage rings, CancellationToken cancel)
        {
            float start=FigureTime;
            int wave=core.CampaignBattleView.drawnWave;
            while(rings && token.EpisodeStunned && core.screenType=="Battle" && core.CampaignBattleView.drawnWave==wave && !waveTravelling)
            {
                int sample=Mathf.Max(0,Mathf.FloorToInt((FigureTime-start)*24));
                int frame=sample<12 ? sample : 12+(sample-12)%48;
                rings.uvRect=new Rect(frame%8/8f,(7-frame/8)/8f,1/8f,1/8f);
                await Frames.Next(cancel);
            }
            if(rings) CampaignBattleView.Drop(rings.rectTransform);
            token.StunRings=null;
        }

        public void ShowEpisodeLichHaste(bool ally,int index,float duration)
        {
            var team=ally ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if(!core.EpisodeBattlePart.episodeHud || core.screenType!="Battle" || index<0 || index>=team.Count || duration<=0) return;
            var token=team[index];
            if (token.LastHealth<=0) return;
            token.LichRuneExpires=FigureTime+duration;
            EpisodeNotice(token,"LichHaste","Ускорение",new Color32(185,230,255,255), cancel: core.destroyCancellationToken).Forget();
            if(token.LichRune) return;
            var sheet=core.EpisodeBattlePart.EpisodeArt("LichAura");
            if (!sheet) return;
            // The source art is already in ground perspective. Its luminous central
            // ring occupies 33% of a cell, about 28% of the original gameplay height.
            float width=core.screen.rect.height*.84f,height=width*120/192;
            var root=token.Root;
            var rune=CampaignView.Picture(root,"LichHasteRune",root.rect.width/2-width/2,root.rect.height-4-height/2,width,height,sheet);
            rune.transform.SetAsFirstSibling();
            rune.material=GameAssets.Load<Material>("BattleArena/Presentation/Effects/Materials/additive");
            token.LichRune=rune;
            EpisodeRune(token,rune, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask EpisodeRune(BattleToken token,RawImage rune, CancellationToken cancel)
        {
            float start=FigureTime;
            int wave=core.CampaignBattleView.drawnWave;
            var additive=rune.material;
            Material faded=null;
            while(rune && core.screenType=="Battle" && core.CampaignBattleView.drawnWave==wave && token.LastHealth>0 && !waveTravelling)
            {
                float now=FigureTime,age=now-start,tail=now-token.LichRuneExpires;
                if(tail>=.5f) break;
                if(core.EpisodeModalPart.focusApplied && core.EpisodeModalPart.episodeFocus && core.EpisodeModalPart.focusedSpeaker!=token)
                {
                    if(!faded)
                    {
                        faded=new Material(core.EpisodeModalPart.episodeFocus);
                        faded.SetFloat("_DstBlend",(float)UnityEngine.Rendering.BlendMode.One);
                    }
                    faded.SetFloat("_Strength",core.EpisodeModalPart.episodeFocus.GetFloat("_Strength"));
                    rune.material=faded;
                }
                else if(rune.material!=additive) rune.material=additive;
                int frame=tail>=0 ? 72+Mathf.Min(9,(int)(tail*20)) :
                    age<1f/3 ? Mathf.Min(7,(int)(age*24)) : 8+Mathf.FloorToInt((age-1f/3)*12)%64;
                rune.uvRect=new Rect((frame%8)/8f,(10-frame/8)/11f,1/8f,1/11f);
                await Frames.Next(cancel);
            }
            if(rune) CampaignBattleView.Drop(rune.rectTransform);
            if(faded) global::UnityEngine.Object.Destroy(faded);
            token.LichRune=null;
        }

        internal async UniTask EpisodeNotice(BattleToken token,string key,string value,Color color, CancellationToken cancel)
        {
            float x=token.Plate.rect.width/(2*core.EpisodeBattlePart.BattleHudScale);
            var text=core.EpisodeBattlePart.BattleHudText(token.Plate,key,value,x-42,-17,84,13,9);
            var original=text.rectTransform.anchoredPosition;
            float start=FigureTime;
            while(text && core.screenType=="Battle" && !waveTravelling && FigureTime-start<.95f)
            {
                float age=FigureTime-start;
                text.rectTransform.anchoredPosition=original+Vector2.up*(age*20*core.EpisodeBattlePart.BattleHudScale);
                text.color=new Color(color.r,color.g,color.b,Mathf.Clamp01((.95f-age)/.35f));
                await Frames.Next(cancel);
            }
            if(text) CampaignBattleView.Drop(text.rectTransform);
        }

        public void PlayEpisodeUltimate(bool ally,int index,int skillId)
        {
            var team=ally ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (!core.EpisodeBattlePart.episodeHud || core.screenType!="Battle" || core.EpisodeModalPart.EpisodeModalOpen || index<0 || index>=team.Count) return;
            var actor=team[index];
            if (actor.Id!=1 && actor.Id!=2 && actor.Id!=45 || skillId!=actor.Id*10) return;
            var face=core.EpisodeBattlePart.EpisodeArt("Skill"+actor.Id);
            if (!face) return;
            if(ultimateBadge) CampaignBattleView.Drop(ultimateBadge);
            var size=core.EpisodeBattlePart.BattleHudScale;
            // Above the level plate, as in the three manual-cast recordings.
            ultimateBadge=CampaignView.Area(actor.Plate,"EpisodeUltimateBadge",actor.Plate.sizeDelta.x/2-10*size,-21*size,20*size,19*size);
            core.EpisodeBattlePart.EpisodeImage(ultimateBadge,"Icon",1,1,18,17,face);
            core.EpisodeBattlePart.EpisodeImage(ultimateBadge,"Frame",0,0,20,19,core.EpisodeBattlePart.EpisodeArt("SkillRing"));
            core.EpisodeModalPart.SetEpisodeFocus(actor,true,0);
            HoldUltimateFocus(actor,ultimateBadge,++ultimateFocusSerial,core.CampaignBattleView.drawnWave, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask HoldUltimateFocus(BattleToken actor,RectTransform badge,int serial,int wave, CancellationToken cancel)
        {
            float start=FigureTime;
            while (serial==ultimateFocusSerial && badge && actor.Root && core.screenType=="Battle" &&
                wave==core.CampaignBattleView.drawnWave && !waveTravelling && !core.EpisodeModalPart.EpisodeModalOpen && actor.LastHealth>0)
            {
                float age=FigureTime-start;
                // Three observed manual casts enter and leave focus within 1.16–1.24 s.
                // The caster's own rig continues playing throughout this interval.
                if (age>=1.2f) break;
                float strength=Mathf.Min(Mathf.Clamp01(age/.35f),Mathf.Clamp01((1.2f-age)/.4f));
                core.EpisodeModalPart.SetEpisodeFocus(actor,true,Mathf.SmoothStep(0,1,strength));
                await Frames.Next(cancel);
            }
            if (serial!=ultimateFocusSerial) return;
            if (core.screenType=="Battle" && !core.EpisodeModalPart.EpisodeModalOpen) core.EpisodeModalPart.SetEpisodeFocus(actor,false);
            if (badge) CampaignBattleView.Drop(badge);
            ultimateBadge=null;
        }
    }

    [Serializable] internal sealed class MotionClip : SkillFigureClip
        {
            public int basicSkill;
            public bool firstEpisodeLook;
            public string texture;
            [NonSerialized] public string resourceFolder;
        }

    [Serializable] internal sealed class MotionClips { public MotionClip[] clips; }

    internal sealed partial class FigureAnimation
        {
            readonly CampaignView view;
            readonly Dictionary<string,MotionClip> motions;
            MotionClip reaction;
            int previewRepeats;
            float reactionStarted, strideStarted, sampledAt, lastMovement=float.NegativeInfinity;
            Vector2 sampledPosition;
            bool positionKnown, moving, travelling, cheering;

            MotionClip Motion(string key)
            {
                if (string.IsNullOrEmpty(key) || motions==null || !motions.TryGetValue(key,out var selected)) return null;
                if (!selected.sheet)
                {
                    selected.sheet=GameAssets.Load<Texture2D>(selected.resourceFolder+selected.texture);
                    if(selected.detailSize>0)
                        selected.detailSheet=GameAssets.Load<Texture2D>(selected.resourceFolder+selected.texture+"_detail");
                }
                return selected.sheet ? selected : null;
            }

            public void PlayReaction(string action)
            {
                previewRepeats=0;
                reaction=Motion(action);
                reactionStarted=view.ActorMotionPart.FigureTime;
            }

            public void PreviewCheer()
            {
                PlayReaction("cheer");
                if (reaction!=null) previewRepeats=3;
                Tick(view.ActorMotionPart.FigureTime);
            }

            MotionClip PoseAt(float now, out float age)
            {
                age = now-reactionStarted;
                if (previewRepeats>0 && reaction!=null)
                {
                    if (age<reaction.duration*previewRepeats)
                    {
                        age=Mathf.Repeat(age,reaction.duration);
                        return reaction;
                    }
                    previewRepeats=0;
                    reaction=null;
                }
                if (reaction!=null && (!alive || cheering || age<reaction.duration)) return reaction;
                if (!alive) return null;
                bool walk = moving || travelling;
                var pose = (walk ? Motion("move") : null) ?? Motion("idle");
                if (pose!=null) age = Mathf.Repeat(now + phase - (walk ? strideStarted : 0),pose.duration);
                return pose;
            }

            public void ObservePosition(float x,float y,float lift)
            {
                if (motions==null) return;
                var position=new Vector2(x,y);
                bool changed=positionKnown && (position-sampledPosition).sqrMagnitude>.0001f && lift==0;
                float now=view.ActorMotionPart.FigureTime;
                if (changed)
                {
                    if (!moving) strideStarted=now;
                    lastMovement=now;
                }
                // The simulation advances at 30 Hz. UI frames between identical samples
                // must continue the current stride instead of flashing an idle pose.
                float hold=Mathf.Clamp((now-sampledAt)*1.4f,.055f,.15f);
                moving=lift==0 && now-lastMovement<hold;
                if (changed && reaction?.action=="birth") reaction=null;
                positionKnown=true;
                sampledPosition=position;
                sampledAt=now;
            }

            public void StartTravel()
            {
                if (!alive) return;
                reaction=null;
                travelling=true;
                strideStarted=view.ActorMotionPart.FigureTime;
                CancelAction();
            }

            public void ResetTravel()
            {
                positionKnown=moving=travelling=cheering=false;
                lastMovement=float.NegativeInfinity;
                if (alive) reaction=null;
                CancelAction();
            }

            public void Cheer()
            {
                if (!alive) return;
                travelling=moving=false;
                cheering=true;
                PlayReaction("cheer");
                CancelAction();
            }
        }
}
