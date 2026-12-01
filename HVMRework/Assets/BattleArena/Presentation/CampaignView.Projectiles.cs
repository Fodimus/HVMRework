using System;
using System.Collections;
using BattleArena.Combat;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        [Serializable] sealed class ProjectileClip
        {
            public int skillId, textureSkillId;
            public int columns, rows, frames;
            public float seconds, size, pivotX, heightAboveFoot;
            public bool directional, holdLastFrame;
            public string primaryRendering;
            public BlendLayer[] blendLayers;
        }

        [Serializable] sealed class BlendLayer { public string mode,texture; }
        [Serializable] sealed class ProjectileClips { public ProjectileClip[] clips; }
        static ProjectileClips projectileClips;

        static ProjectileClip ReadProjectileClip(int skillId)
        {
            if (projectileClips == null)
            {
                var asset = Resources.Load<TextAsset>("BattleArena/Presentation/Effects/ProjectileClips");
                projectileClips = JsonUtility.FromJson<ProjectileClips>(asset.text);
            }
            return Array.Find(projectileClips.clips, entry => entry.skillId == skillId);
        }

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

        FlightGraphic CreateFlightGraphic(RectTransform parent,int id,ProjectileClip clip,float width)
        {
            int columns=clip?.columns>0?clip.columns:4,rows=clip?.rows>0?clip.rows:4;
            var layers=clip?.blendLayers;
            var textures=new Texture2D[layers?.Length??0];
            var materials=new Material[textures.Length];
            bool layered=textures.Length>0;
            for(int i=0;i<textures.Length;i++)
            {
                textures[i]=Art("Effects/"+layers[i].texture);
                materials[i]=Resources.Load<Material>("BattleArena/Presentation/Effects/Materials/"+layers[i].mode);
                if (!textures[i] || !materials[i] || !materials[i].shader || !materials[i].shader.isSupported) layered=false;
            }
            var texture=layered?textures[0]:(clip!=null?Art("Effects/Projectile"+(clip.textureSkillId>0?clip.textureSkillId:id)):null);
            if (!texture) width=10;
            float height=texture?width*(texture.height/(float)rows)/(texture.width/(float)columns):width;
            var root=Picture(parent,"Projectile"+id,0,0,width,height,texture?texture:Texture2D.whiteTexture);
            if (!texture) root.color=Gold;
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
                    var image=Picture(root.rectTransform,$"Layer{i:D2}_{layers[i].mode}",0,0,width,height,textures[i]);
                    Stretch(image.rectTransform);
                    image.material=materials[i];
                    result.Images[i]=image;
                }
            }
            result.SetFrame(0);
            return result;
        }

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
            if (flight == null || screenType != "Battle" || !effects || !isActiveAndEnabled) return;
            var actors = actorAllied ? allied : hostile;
            var targets = targetAllied ? allied : hostile;
            if (actorIndex < 0 || actorIndex >= actors.Count || targetIndex < 0 || targetIndex >= targets.Count) return;
            if (flight.IsEpisodeFireArrow && episodeHud)
            {
                StartCoroutine(PlayEpisodeFireArrow(flight,actors[actorIndex]));
                return;
            }
            StartCoroutine(PlayProjectile(flight, actors[actorIndex], targets[targetIndex], ReadProjectileClip(flight.SkillId)));
        }

        Vector2 EpisodeWorldGround(float x,float y)
        {
            float h=screen.rect.height;
            // Fit each formation to its own reference shot. The second wave places the
            // caster and archer behind two infantry. Project the ground effects through
            // this same transform so a landed arrow stays attached to its impact point.
            float origin=drawnWave==2 ? 90 : 0;
            float span=drawnWave==2 ? 445 : drawnWave==3 ? 420 : 355;
            return new Vector2(Width*.5f+(x-origin)*h/span, -h*.63f+y*h/520f);
        }

        IEnumerator PlayEpisodeFireArrow(BattleProjectile flight,BattleToken source)
        {
            var clip=ReadProjectileClip(flight.SkillId);
            var layer=effects;
            int wave=drawnWave;
            var graphic=CreateFlightGraphic(layer,flight.SkillId,clip,source.BodyHeight*clip.size);
            var rect=graphic.Root.rectTransform;
            var start=EpisodeWorldGround(flight.LaunchX,flight.LaunchY);
            float speed=flight.Ability.Number("tile_speed_xy"),zSpeed=flight.Ability.Number("tile_speed_z");
            float gravity=flight.Ability.Number("tile_gravity");
            while (flight.IsFlying && rect && layer && screenType=="Battle" && drawnWave==wave)
            {
                float h=screen.rect.height;
                var p=EpisodeWorldGround(flight.X,flight.Y);
                rect.anchoredPosition=p+Vector2.up*(flight.Height*h/320f);
                // Project the analytical tangent as well as the actual position. This
                // preserves the bow orientation through the apex and on a frozen frame.
                float t=flight.AgeTicks/(float)BattleSession.ArenaTicksPerSecond;
                var forward=new Vector2(flight.DirectionX*h/355f,flight.DirectionY*h/520f)*speed;
                if(forward.sqrMagnitude<.0001f && t>0) forward=(p-start)/t;
                FaceFlight(rect,forward+Vector2.up*((zSpeed+gravity*t)*h/320f));
                graphic.SetAge(flight.AgeTicks);
                yield return null;
            }
            if(rect) Drop(rect);
            if(flight.EpisodeFireArrowLanded && drawnWave==wave && screenType=="Battle" && companionLayer)
                yield return PlayEpisodeFlame(flight.X,flight.Y,wave);
        }

        IEnumerator PlayEpisodeFlame(float worldX,float worldY,int wave)
        {
            const float seconds=.8666f;
            var sheet=Art("Effects/BlendLayers/Impact10008-layer00-additive");
            if(!sheet) yield break;
            float size=screen.rect.height*.82f;
            // z=-300 in the published point effect: below the fighters, at the
            // actual landing coordinates, even if nobody occupied the blast radius.
            var fire=Picture(companionLayer,"Impact10008",0,0,size,size,sheet);
            fire.rectTransform.pivot=new Vector2(.5f,.5f);
            fire.rectTransform.anchoredPosition=EpisodeWorldGround(worldX,worldY);
            fire.material=Resources.Load<Material>("BattleArena/Presentation/Effects/Materials/additive");
            float start=FigureTime;
            while(fire && screenType=="Battle" && drawnWave==wave && FigureTime-start<seconds)
            {
                int i=Mathf.Clamp((int)((FigureTime-start)*16/seconds),0,15);
                fire.uvRect=new Rect(i%4/4f,(3-i/4)/4f,.25f,.25f);
                yield return null;
            }
            if(fire) Drop(fire.rectTransform);
        }

        IEnumerator PlayProjectile(BattleProjectile flight, BattleToken source, BattleToken target, ProjectileClip clip)
        {
            var layer = effects;
            int wave = drawnWave;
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
            float aimDistance = Vector2.Distance(new Vector2(flight.LaunchX,flight.LaunchY),
                new Vector2(flight.Target.PositionX,flight.Target.PositionY));
            Vector2 projectedDirection = flight.IsPiercing && aimDistance > .001f
                ? (aim-start)/aimDistance
                : new Vector2(flight.DirectionX*1.38f,flight.DirectionY*1.8f);
            var graphic=CreateFlightGraphic(layer,flight.SkillId,clip,clip!=null?source.BodyHeight*clip.size:10);
            var rect=graphic.Root.rectTransform;
            Vector2 previous=start;
            if (clip?.directional==true && !string.IsNullOrEmpty(clip.primaryRendering)) FaceFlight(rect,aim-start);
            while (flight.IsFlying && rect && (flight.IsPiercing || target.Root) && layer && layer.gameObject.activeInHierarchy && wave == drawnWave)
            {
                if (flight.IsPiercing)
                {
                    rect.anchoredPosition = start + projectedDirection * (flight.Progress * flight.FlightRange);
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
                yield return null;
            }
            if (rect) Destroy(rect.gameObject);
        }

        public void ShowProjectileDamage(bool targetAllied, int index, float amount, bool critical=false)
        {
            var targets = targetAllied ? allied : hostile;
            if (screenType != "Battle" || !effects || index < 0 || index >= targets.Count || amount <= 0) return;
            var target = targets[index];
            float y=episodeHud ? target.Foot-target.BodyHeight : target.StartY;
            StartCoroutine(FloatDamage(effects, new Vector2(target.StartX, y), amount, critical));
        }
    }
}
