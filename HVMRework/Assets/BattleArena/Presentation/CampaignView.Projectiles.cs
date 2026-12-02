using System;
using System.Collections;
using BattleArena.Combat;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class ProjectilesPart
    {

        readonly CampaignView core;
        internal ProjectilesPart(CampaignView core) => this.core = core;
        internal         static ProjectileClips projectileClips;

        internal 
        static ProjectileClip ReadProjectileClip(int skillId)
        {
            if (projectileClips == null)
            {
                projectileClips = GameData.Read<ProjectileClips>("BattleArena/Presentation/Effects/ProjectileClips");
            }
            return Array.Find(projectileClips.clips, entry => entry.skillId == skillId);
        }

        internal FlightGraphic CreateFlightGraphic(RectTransform parent,int id,ProjectileClip clip,float width)
        {
            int columns=clip?.columns>0?clip.columns:4,rows=clip?.rows>0?clip.rows:4;
            var layers=clip?.blendLayers;
            var textures=new Texture2D[layers?.Length??0];
            var materials=new Material[textures.Length];
            bool layered=textures.Length>0;
            for(int i=0;i<textures.Length;i++)
            {
                textures[i]=core.Art("Effects/"+layers[i].texture);
                materials[i]=GameAssets.Load<Material>("BattleArena/Presentation/Effects/Materials/"+layers[i].mode);
                if (!textures[i] || !materials[i] || !materials[i].shader || !materials[i].shader.isSupported) layered=false;
            }
            var texture=layered?textures[0]:(clip!=null?core.Art("Effects/Projectile"+(clip.textureSkillId>0?clip.textureSkillId:id)):null);
            if (!texture) width=10;
            float height=texture?width*(texture.height/(float)rows)/(texture.width/(float)columns):width;
            var root=CampaignView.Picture(parent,"Projectile"+id,0,0,width,height,texture?texture:Texture2D.whiteTexture);
            if (!texture) root.color=CampaignView.Gold;
            root.rectTransform.pivot=new Vector2(clip?.pivotX>0?clip.pivotX:.5f,.5f);
            var result=new FlightGraphic {Root=root,Images=new[]{root},Columns=texture?columns:1,Rows=texture?rows:1,
                Frames=texture?(clip.frames>0?clip.frames:columns*rows):1,
                LoopTicks=Mathf.Max(1,Mathf.RoundToInt((clip?.seconds??0)*BattleSession.ArenaTicksPerSecond)),
                Hold=clip?.holdLastFrame==true};
            if (layered)
            {
                root.enabled=false;
                result.Images=new RawImage[layers.Length];
                for(int i=0;i<layers.Length;i++)
                {
                    var image=CampaignView.Picture(root.rectTransform,$"Layer{i:D2}_{layers[i].mode}",0,0,width,height,textures[i]);
                    CampaignView.Stretch(image.rectTransform);
                    image.material=materials[i];
                    result.Images[i]=image;
                }
            }
            result.SetFrame(0);
            return result;
        }

        internal 
        static void FaceFlight(RectTransform rect,Vector2 direction)
        {
            if (direction.sqrMagnitude<.0001f) return;
            float facing=direction.x<0?-1:1;
            rect.localScale=new Vector3(facing,1,1);
            float angle=Mathf.Atan2(direction.y,Mathf.Abs(direction.x))*Mathf.Rad2Deg;
            rect.localRotation=Quaternion.Euler(0,0,facing*angle);
        }

        public void ShowProjectile(BattleProjectile flight, bool actorAllied, int actorIndex, bool targetAllied, int targetIndex)
        {
            if (flight == null || core.screenType != "Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled) return;
            var actors = actorAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            var targets = targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (actorIndex < 0 || actorIndex >= actors.Count || targetIndex < 0 || targetIndex >= targets.Count) return;
            if (flight.BattleSessionEpisodeProjectiles.IsEpisodeFireArrow && core.EpisodeBattlePart.episodeHud)
            {
                PlayEpisodeFireArrow(flight,actors[actorIndex], cancel: core.destroyCancellationToken).Forget();
                return;
            }
            PlayProjectile(flight, actors[actorIndex], targets[targetIndex], ReadProjectileClip(flight.SkillId), cancel: core.destroyCancellationToken).Forget();
        }

        internal Vector2 EpisodeWorldGround(float x,float y)
        {
            float h=core.screen.rect.height;
            // Fit each formation to its own reference shot. The second wave places the
            // caster and archer behind two infantry. Project the ground effects through
            // this same transform so a landed arrow stays attached to its impact point.
            float origin=core.CampaignBattleView.drawnWave==2 ? 90 : 0;
            float span=core.CampaignBattleView.drawnWave==2 ? 445 : core.CampaignBattleView.drawnWave==3 ? 420 : 355;
            return new Vector2(CampaignView.Width*.5f+(x-origin)*h/span, -h*.63f+y*h/520f);
        }

        internal async UniTask PlayEpisodeFireArrow(BattleProjectile flight,BattleToken source, CancellationToken cancel)
        {
            var clip=ReadProjectileClip(flight.SkillId);
            var layer=core.CampaignBattleView.effects;
            int wave=core.CampaignBattleView.drawnWave;
            var graphic=CreateFlightGraphic(layer,flight.SkillId,clip,source.BodyHeight*clip.size);
            var rect=graphic.Root.rectTransform;
            var start=EpisodeWorldGround(flight.BattleSessionPiercing.LaunchX,flight.BattleSessionPiercing.LaunchY);
            float speed=flight.Ability.Number("tile_speed_xy"),zSpeed=flight.Ability.Number("tile_speed_z");
            float gravity=flight.Ability.Number("tile_gravity");
            while (flight.IsFlying && rect && layer && core.screenType=="Battle" && core.CampaignBattleView.drawnWave==wave)
            {
                float h=core.screen.rect.height;
                var p=EpisodeWorldGround(flight.X,flight.Y);
                rect.anchoredPosition=p+Vector2.up*(flight.Height*h/320f);
                // Project the analytical tangent as well as the actual position. This
                // preserves the bow orientation through the apex and on a frozen frame.
                float t=flight.AgeTicks/(float)BattleSession.ArenaTicksPerSecond;
                var forward=new Vector2(flight.BattleSessionPiercing.DirectionX*h/355f,flight.BattleSessionPiercing.DirectionY*h/520f)*speed;
                if(forward.sqrMagnitude<.0001f && t>0) forward=(p-start)/t;
                FaceFlight(rect,forward+Vector2.up*((zSpeed+gravity*t)*h/320f));
                graphic.SetAge(flight.AgeTicks);
                await Frames.Next(cancel);
            }
            if(rect) CampaignBattleView.Drop(rect);
            if(flight.BattleSessionEpisodeProjectiles.EpisodeFireArrowLanded && core.CampaignBattleView.drawnWave==wave && core.screenType=="Battle" && core.CampaignBattleView.companionLayer)
                await PlayEpisodeFlame(flight.X,flight.Y,wave, cancel: cancel);
        }

        internal async UniTask PlayEpisodeFlame(float worldX,float worldY,int wave, CancellationToken cancel)
        {
            const float seconds=.8666f;
            var sheet=core.Art("Effects/BlendLayers/Impact10008-layer00-additive");
            if(!sheet) return;
            float size=core.screen.rect.height*.82f;
            // z=-300 in the published point effect: below the fighters, at the
            // actual landing coordinates, even if nobody occupied the blast radius.
            var fire=CampaignView.Picture(core.CampaignBattleView.companionLayer,"Impact10008",0,0,size,size,sheet);
            fire.rectTransform.pivot=new Vector2(.5f,.5f);
            fire.rectTransform.anchoredPosition=EpisodeWorldGround(worldX,worldY);
            fire.material=GameAssets.Load<Material>("BattleArena/Presentation/Effects/Materials/additive");
            float start=core.ActorMotionPart.FigureTime;
            while(fire && core.screenType=="Battle" && core.CampaignBattleView.drawnWave==wave && core.ActorMotionPart.FigureTime-start<seconds)
            {
                int i=Mathf.Clamp((int)((core.ActorMotionPart.FigureTime-start)*16/seconds),0,15);
                fire.uvRect=new Rect(i%4/4f,(3-i/4)/4f,.25f,.25f);
                await Frames.Next(cancel);
            }
            if(fire) CampaignBattleView.Drop(fire.rectTransform);
        }

        internal async UniTask PlayProjectile(BattleProjectile flight, BattleToken source, BattleToken target, ProjectileClip clip, CancellationToken cancel)
        {
            var layer = core.CampaignBattleView.effects;
            int wave = core.CampaignBattleView.drawnWave;
            var start = new Vector2(source.StartX, -source.StartY);
            var aim = new Vector2(target.StartX, -target.StartY);
            if (clip?.heightAboveFoot>0)
            {
                float lift=source.BodyHeight*clip.heightAboveFoot;
                start.y=-source.Foot+lift;
                aim.y=-target.Foot+lift;
            }
            // Each token is staggered separately for readability. Anchor the rendered
            // ray to both visible centres at release, then leave its direction fixed.
            float aimDistance = Vector2.Distance(new Vector2(flight.BattleSessionPiercing.LaunchX,flight.BattleSessionPiercing.LaunchY),
                new Vector2(flight.Target.PositionX,flight.Target.PositionY));
            Vector2 projectedDirection = flight.BattleSessionPiercing.IsPiercing && aimDistance > .001f
                ? (aim-start)/aimDistance
                : new Vector2(flight.BattleSessionPiercing.DirectionX*1.38f,flight.BattleSessionPiercing.DirectionY*1.8f);
            var graphic=CreateFlightGraphic(layer,flight.SkillId,clip,clip!=null?source.BodyHeight*clip.size:10);
            var rect=graphic.Root.rectTransform;
            Vector2 previous=start;
            if (clip?.directional==true && !string.IsNullOrEmpty(clip.primaryRendering)) FaceFlight(rect,aim-start);
            while (flight.IsFlying && rect && (flight.BattleSessionPiercing.IsPiercing || target.Root) && layer && layer.gameObject.activeInHierarchy && wave == core.CampaignBattleView.drawnWave)
            {
                if (flight.BattleSessionPiercing.IsPiercing)
                {
                    rect.anchoredPosition = start + projectedDirection * (flight.Progress * flight.BattleSessionPiercing.FlightRange);
                    if (clip != null && clip.directional)
                    {
                        FaceFlight(rect,projectedDirection);
                    }
                }
                else
                {
                    var end = new Vector2(target.StartX, -target.StartY);
                    rect.anchoredPosition = Vector2.Lerp(start, end, flight.Progress) + Vector2.up * (flight.Height * .5f);
                    if (clip != null && clip.directional)
                    {
                        if (!string.IsNullOrEmpty(clip.primaryRendering)) FaceFlight(rect,rect.anchoredPosition-previous);
                        else rect.localScale=new Vector3(end.x<start.x?-1:1,1,1);
                    }
                }
                previous=rect.anchoredPosition;
                graphic.SetAge(flight.AgeTicks);
                await Frames.Next(cancel);
            }
            if (rect) global::UnityEngine.Object.Destroy(rect.gameObject);
        }

        public void ShowProjectileDamage(bool targetAllied, int index, float amount, bool critical=false)
        {
            var targets = targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (core.screenType != "Battle" || !core.CampaignBattleView.effects || index < 0 || index >= targets.Count || amount <= 0) return;
            var target = targets[index];
            float y=core.EpisodeBattlePart.episodeHud ? target.Foot-target.BodyHeight : target.StartY;
            core.CampaignBattleView.FloatDamage(core.CampaignBattleView.effects, new Vector2(target.StartX, y), amount, critical, cancel: core.destroyCancellationToken).Forget();
        }
    }

    [Serializable] internal sealed class ProjectileClip
        {
            public int skillId, textureSkillId;
            public int columns, rows, frames;
            public float seconds, size, pivotX, heightAboveFoot;
            public bool directional, holdLastFrame;
            public string primaryRendering;
            public BlendLayer[] blendLayers;
        }

    [Serializable] internal sealed class BlendLayer { public string mode,texture; }

    [Serializable] internal sealed class ProjectileClips { public ProjectileClip[] clips; }

    internal 
        sealed class FlightGraphic
        {
            public RawImage Root;
            public RawImage[] Images;
            public int Columns,Rows,Frames,LoopTicks;
            public bool Hold;

            public void SetAge(int age)
            {
                int elapsed=Hold?Mathf.Min(age,LoopTicks-1):age%LoopTicks;
                SetFrame(elapsed*Frames/LoopTicks);
            }

            public void SetFrame(int frame)
            {
                var uv=new Rect((float)(frame%Columns)/Columns,(float)(Rows-1-frame/Columns)/Rows,1f/Columns,1f/Rows);
                foreach(var image in Images) image.uvRect=uv;
            }
        }
}
