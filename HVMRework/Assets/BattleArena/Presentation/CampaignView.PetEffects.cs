using System;
using System.Collections;
using BattleArena.Combat;
using UnityEngine;
using BattleArena.Tables;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class PetEffectsPart
    {

        readonly CampaignView core;
        internal PetEffectsPart(CampaignView core) => this.core = core;
        internal PetClips petClips;

        internal void AddPetFigure(CompanionDisplay display,int id,bool alliedSide,string objectName)
        {
            if (petClips==null)
            {
                petClips=GameData.ReadOptional<PetClips>("BattleArena/Presentation/Pets/BattleClips");
            }
            display.Clip=Array.Find(petClips?.Clips??Array.Empty<PetClip>(),entry=>entry.Id==id);
            if (display.Clip==null || display.Clip.Idle<=0) return;
            display.IdleSheet=core.Art("Pets/"+id+"-idle");
            if (display.Clip.Attack>0) display.AttackSheet=core.Art("Pets/"+id+"-atk");
            if (!display.IdleSheet) return;
            float side=display.Clip.DisplaySize>0 ? display.Clip.DisplaySize : 164;
            display.Figure=CampaignView.Picture(core.CampaignBattleView.companionLayer,objectName,0,0,side,side,display.IdleSheet);
            var rect=display.Figure.rectTransform;
            rect.pivot=new Vector2(.5f,.5f);
            rect.anchoredPosition=new Vector2(alliedSide ? 91 : CampaignView.Width-91,-424);
        }

        internal 
        static void AnimatePet(CompanionDisplay display,CombatPetCard card,bool alliedSide)
        {
            if (!display.Figure) return;
            float age=(card.Tick-card.LastCastTick)/(float)BattleSession.ArenaTicksPerSecond;
            bool attack=display.AttackSheet && card.LastCastTick>=0 && age<display.Clip.Attack;
            float phase=attack ? age/display.Clip.Attack :
                Mathf.Repeat(card.Tick/(float)BattleSession.ArenaTicksPerSecond,display.Clip.Idle)/display.Clip.Idle;
            var texture=attack ? display.AttackSheet : display.IdleSheet;
            int frame=Mathf.Clamp((int)(phase*16),0,15);
            float w=.25f-1f/texture.width,h=.25f-1f/texture.height;
            float x=(frame%4)*.25f+.5f/texture.width,y=(3-frame/4)*.25f+.5f/texture.height;
            display.Figure.texture=texture;
            display.Figure.uvRect=new Rect(alliedSide ? x : x+w,y,alliedSide ? w : -w,h);
        }

        internal BattleToken PetEffectTarget(bool targetAllied,int index)
        {
            var tokens=targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            return core.screenType=="Battle" && core.CampaignBattleView.effects && core.isActiveAndEnabled && index>=0 && index<tokens.Count ? tokens[index] : null;
        }

        public void ShowPetProjectile(BattleProjectile flight,bool actorAllied,bool targetAllied,int index)
        {
            var source=actorAllied ? core.CampaignBattleView.alliedPet : core.CampaignBattleView.hostilePet;
            var target=PetEffectTarget(targetAllied,index);
            if (flight==null || target==null || source==null || !source.Figure) return;
            var texture=core.Art("Pets/ScreamerBomb");
            if (texture) PlayPetProjectile(flight,source.Figure.rectTransform.anchoredPosition,target,texture, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask PlayPetProjectile(BattleProjectile flight,Vector2 start,BattleToken target,Texture2D texture, CancellationToken cancel)
        {
            var layer=core.CampaignBattleView.effects;
            int wave=core.CampaignBattleView.drawnWave;
            var shot=CampaignView.Picture(layer,"PetVolleyProjectile",0,0,38,38,texture);
            var rect=shot.rectTransform;
            rect.pivot=new Vector2(.5f,.5f);
            while (flight.IsFlying && shot && target.Root && layer && layer.gameObject.activeInHierarchy && wave==core.CampaignBattleView.drawnWave)
            {
                var end=new Vector2(target.StartX,-target.StartY);
                rect.anchoredPosition=Vector2.Lerp(start,end,flight.Progress)+Vector2.up*(flight.Height*.5f);
                rect.localRotation=Quaternion.Euler(0,0,flight.AgeTicks*9f);
                await Frames.Next(cancel);
            }
            if (shot) global::UnityEngine.Object.Destroy(shot.gameObject);
        }

        public void ShowPetVolleyImpact(bool targetAllied,int index)
        {
            var token=PetEffectTarget(targetAllied,index);
            var texture=core.Art("Pets/ScreamerImpact");
            if (token!=null && texture) core.CampaignBattleView.PlayPetBlast(token,texture,"PetVolleyImpact", cancel: core.destroyCancellationToken).Forget();
        }

        public void ShowOctopusPulse(bool targetAllied,int index)
        {
            var target=PetEffectTarget(targetAllied,index);
            var texture=core.Art("Pets/OctopusPulse");
            if (target!=null && texture) PlayOctopusPulse(target,texture, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask PlayOctopusPulse(BattleToken target,Texture2D texture, CancellationToken cancel)
        {
            var layer=core.CampaignBattleView.effects;
            int wave=core.CampaignBattleView.drawnWave;
            float side=Mathf.Clamp(target.BodyHeight,76,170);
            var pulse=CampaignView.Picture(layer,"PetOctopusPulse",0,0,side,side,texture);
            var rect=pulse.rectTransform;
            rect.pivot=new Vector2(.5f,.5f);
            var second=CampaignView.Picture(rect,"RingArc",0,0,side,side,texture);
            second.rectTransform.pivot=new Vector2(.5f,.5f);
            second.rectTransform.anchoredPosition=new Vector2(side*.5f,-side*.5f);
            second.rectTransform.localRotation=Quaternion.Euler(0,0,180);
            const float duration=.85f;
            for (float t=0;t<duration && pulse && target.Root && layer && layer.gameObject.activeInHierarchy &&
                wave==core.CampaignBattleView.drawnWave;t+=Time.deltaTime)
            {
                float phase=t/duration;
                rect.anchoredPosition=new Vector2(target.StartX,-target.StartY);
                rect.localRotation=Quaternion.Euler(0,0,phase*150);
                rect.localScale=Vector3.one*(.55f+.95f*phase);
                pulse.color=second.color=new Color(.42f,.94f,1,1-phase*phase);
                await Frames.Next(cancel);
            }
            if (pulse) global::UnityEngine.Object.Destroy(pulse.gameObject);
        }
    }

    [Serializable] internal sealed class PetClip { public int Id; public float Idle,Attack,DisplaySize; }

    [Serializable] internal sealed class PetClips { public PetClip[] Clips; }
}
