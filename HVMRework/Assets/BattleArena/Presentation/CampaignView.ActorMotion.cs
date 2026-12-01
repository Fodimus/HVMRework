using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        [Serializable] internal sealed class MotionClip : SkillFigureClip
        {
            public int basicSkill;
            public bool firstEpisodeLook;
            public string texture;
            [NonSerialized] public string resourceFolder;
        }

        [Serializable] internal sealed class MotionClips { public MotionClip[] clips; }
        readonly Dictionary<(int unit,bool firstEpisodeLook),Dictionary<string,MotionClip>> motionClips = new();
        int figureClockFrame = -1;
        float figureClock;
        float episodeMotionSpeed=1;
        bool waveTravelling;
        RectTransform ultimateBadge;
        int ultimateFocusSerial;

        float FigureTime
        {
            get
            {
                if (figureClockFrame != Time.frameCount)
                {
                    figureClockFrame = Time.frameCount;
                    if (screenType != "Battle" || !EpisodeFrozen)
                        figureClock += Time.deltaTime*(screenType=="Battle" && episodeHud ? episodeMotionSpeed : 1);
                }
                return figureClock;
            }
        }

        void ReadMotionClips()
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

        private sealed partial class FigureAnimation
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
                reactionStarted=view.FigureTime;
            }

            public void PreviewCheer()
            {
                PlayReaction("cheer");
                if (reaction!=null) previewRepeats=3;
                Tick(view.FigureTime);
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
                float now=view.FigureTime;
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
                strideStarted=view.FigureTime;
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

        void ReleaseMotion(int unit,bool firstEpisodeLook)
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
            if (screenType!="Battle" || waveTravelling || duration<=0) return;
            ArrangeFormation();
            waveTravelling=true;
            foreach (var token in allied)
            {
                token.TravelStart=token.Root.anchoredPosition;
                if (token.LastHealth>0) token.Figure?.StartTravel();
            }
        }

        public void AdvanceWaveTravel(float progress)
        {
            if (!waveTravelling || screenType!="Battle") return;
            float translation=Width*.42f*Mathf.Clamp01(progress);
            foreach (var token in allied)
            {
                if(token.LastHealth<=0) continue;
                var position=token.TravelStart+Vector2.right*translation;
                token.Root.anchoredPosition=position;
                token.Plate.anchoredPosition=position;
            }
        }

        public void ShowFigureDeath(bool isAlly,int index)
        {
            var team=isAlly ? allied : hostile;
            if (screenType!="Battle" || index<0 || index>=team.Count) return;
            var token=team[index];
            token.LastHealth=0;
            if(episodeHud) token.Plate.gameObject.SetActive(false);
            token.Figure?.SetAlive(false);
        }

        public void ShowBattleCheer()
        {
            if (screenType!="Battle") return;
            foreach (var token in allied) token.Figure?.Cheer();
        }

        public void ShowEpisodeKill(bool alliedKiller,int index)
        {
            var team=alliedKiller ? allied : hostile;
            if(!episodeHud || screenType!="Battle" || index<0 || index>=team.Count) return;
            StartCoroutine(EpisodeNotice(team[index],"EpisodeKill","Убийство",new Color32(255,148,54,255)));
        }

        void UpdateEpisodeStun(BattleToken token,bool stunned)
        {
            token.EpisodeStunned=stunned;
            if(!stunned || token.StunRings) return;
            float width=screen.rect.height*.105f;
            var root=token.Actor;
            var rings=Picture(root,"StunRings",root.rect.width*.5f-width*.5f,40,width,width*.75f,EpisodeArt("Stun"));
            token.StunRings=rings;
            StartCoroutine(AnimateEpisodeStun(token,rings));
        }

        IEnumerator AnimateEpisodeStun(BattleToken token,RawImage rings)
        {
            float start=FigureTime;
            int wave=drawnWave;
            while(rings && token.EpisodeStunned && screenType=="Battle" && drawnWave==wave && !waveTravelling)
            {
                int sample=Mathf.Max(0,Mathf.FloorToInt((FigureTime-start)*24));
                int frame=sample<12 ? sample : 12+(sample-12)%48;
                rings.uvRect=new Rect(frame%8/8f,(7-frame/8)/8f,1/8f,1/8f);
                yield return null;
            }
            if(rings) Drop(rings.rectTransform);
            token.StunRings=null;
        }

        public void ShowEpisodeLichHaste(bool ally,int index,float duration)
        {
            var team=ally ? allied : hostile;
            if(!episodeHud || screenType!="Battle" || index<0 || index>=team.Count || duration<=0) return;
            var token=team[index];
            if (token.LastHealth<=0) return;
            token.LichRuneExpires=FigureTime+duration;
            StartCoroutine(EpisodeNotice(token,"LichHaste","Ускорение",new Color32(185,230,255,255)));
            if(token.LichRune) return;
            var sheet=EpisodeArt("LichAura");
            if (!sheet) return;
            // The source art is already in ground perspective. Its luminous central
            // ring occupies 33% of a cell, about 28% of the original gameplay height.
            float width=screen.rect.height*.84f,height=width*120/192;
            var root=token.Root;
            var rune=Picture(root,"LichHasteRune",root.rect.width/2-width/2,root.rect.height-4-height/2,width,height,sheet);
            rune.transform.SetAsFirstSibling();
            rune.material=GameAssets.Load<Material>("BattleArena/Presentation/Effects/Materials/additive");
            token.LichRune=rune;
            StartCoroutine(EpisodeRune(token,rune));
        }

        IEnumerator EpisodeRune(BattleToken token,RawImage rune)
        {
            float start=FigureTime;
            int wave=drawnWave;
            var additive=rune.material;
            Material faded=null;
            while(rune && screenType=="Battle" && drawnWave==wave && token.LastHealth>0 && !waveTravelling)
            {
                float now=FigureTime,age=now-start,tail=now-token.LichRuneExpires;
                if(tail>=.5f) break;
                if(focusApplied && episodeFocus && focusedSpeaker!=token)
                {
                    if(!faded)
                    {
                        faded=new Material(episodeFocus);
                        faded.SetFloat("_DstBlend",(float)UnityEngine.Rendering.BlendMode.One);
                    }
                    faded.SetFloat("_Strength",episodeFocus.GetFloat("_Strength"));
                    rune.material=faded;
                }
                else if(rune.material!=additive) rune.material=additive;
                int frame=tail>=0 ? 72+Mathf.Min(9,(int)(tail*20)) :
                    age<1f/3 ? Mathf.Min(7,(int)(age*24)) : 8+Mathf.FloorToInt((age-1f/3)*12)%64;
                rune.uvRect=new Rect((frame%8)/8f,(10-frame/8)/11f,1/8f,1/11f);
                yield return null;
            }
            if(rune) Drop(rune.rectTransform);
            if(faded) Destroy(faded);
            token.LichRune=null;
        }

        IEnumerator EpisodeNotice(BattleToken token,string key,string value,Color color)
        {
            float x=token.Plate.rect.width/(2*BattleHudScale);
            var text=BattleHudText(token.Plate,key,value,x-42,-17,84,13,9);
            var original=text.rectTransform.anchoredPosition;
            float start=FigureTime;
            while(text && screenType=="Battle" && !waveTravelling && FigureTime-start<.95f)
            {
                float age=FigureTime-start;
                text.rectTransform.anchoredPosition=original+Vector2.up*(age*20*BattleHudScale);
                text.color=new Color(color.r,color.g,color.b,Mathf.Clamp01((.95f-age)/.35f));
                yield return null;
            }
            if(text) Drop(text.rectTransform);
        }

        public void PlayEpisodeUltimate(bool ally,int index,int skillId)
        {
            var team=ally ? allied : hostile;
            if (!episodeHud || screenType!="Battle" || EpisodeModalOpen || index<0 || index>=team.Count) return;
            var actor=team[index];
            if (actor.Id!=1 && actor.Id!=2 && actor.Id!=45 || skillId!=actor.Id*10) return;
            var face=EpisodeArt("Skill"+actor.Id);
            if (!face) return;
            if(ultimateBadge) Drop(ultimateBadge);
            var size=BattleHudScale;
            // Above the level plate, as in the three manual-cast recordings.
            ultimateBadge=Area(actor.Plate,"EpisodeUltimateBadge",actor.Plate.sizeDelta.x/2-10*size,-21*size,20*size,19*size);
            EpisodeImage(ultimateBadge,"Icon",1,1,18,17,face);
            EpisodeImage(ultimateBadge,"Frame",0,0,20,19,EpisodeArt("SkillRing"));
            SetEpisodeFocus(actor,true,0);
            StartCoroutine(HoldUltimateFocus(actor,ultimateBadge,++ultimateFocusSerial,drawnWave));
        }

        IEnumerator HoldUltimateFocus(BattleToken actor,RectTransform badge,int serial,int wave)
        {
            float start=FigureTime;
            while (serial==ultimateFocusSerial && badge && actor.Root && screenType=="Battle" &&
                wave==drawnWave && !waveTravelling && !EpisodeModalOpen && actor.LastHealth>0)
            {
                float age=FigureTime-start;
                // Three observed manual casts enter and leave focus within 1.16–1.24 s.
                // The caster's own rig continues playing throughout this interval.
                if (age>=1.2f) break;
                float strength=Mathf.Min(Mathf.Clamp01(age/.35f),Mathf.Clamp01((1.2f-age)/.4f));
                SetEpisodeFocus(actor,true,Mathf.SmoothStep(0,1,strength));
                yield return null;
            }
            if (serial!=ultimateFocusSerial) yield break;
            if (screenType=="Battle" && !EpisodeModalOpen) SetEpisodeFocus(actor,false);
            if (badge) Drop(badge);
            ultimateBadge=null;
        }
    }
}
