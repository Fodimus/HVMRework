using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class DialogPortraitsPart
    {

        readonly CampaignCanvas core;
        internal DialogPortraitsPart(CampaignCanvas core) => this.core = core;
        internal         readonly Dictionary<int,DialogPortraitPose> dialogPoses=new Dictionary<int,DialogPortraitPose>();

        internal DialogPortraitPose DialogPose(int id)
        {
            if (dialogPoses.Count==0)
            {
                foreach(var pose in GameData.Read<DialogPortraitList>("BattleArena/Presentation/EpisodeBattle/DialogPortraits").Poses)
                    dialogPoses.Add(pose.UnitId,pose);
            }
            return dialogPoses.TryGetValue(id,out var found) ? found : null;
        }

        internal void BindDialogPortraits(RawImage left, RawImage right, bool boss, int allyId, int enemyId)
        {
            left.material = boss ? core.EpisodeModalPart.episodeFocus : null;
            right.material = boss ? null : core.EpisodeModalPart.episodeFocus;
            // The battlefield is paused. Each close-up runs its own original idle
            // cycle throughout the dialogue, including the listening character.
            double started = Time.unscaledTimeAsDouble;
            var ally=DialogPose(allyId);
            if (ally!=null) BindDialogPortrait(left,ally,false,started);
            else if (core.BattleFigureAnimation.figureSheets.TryGetValue((allyId,0),out var actor) && actor.idle &&
                core.BattleFigureAnimation.figureClips.TryGetValue((allyId,0),out var clip) && clip.idle>0)
            {
                // When Thunder is absent the actual first living party member speaks.
                // Frame its own animated sheet around the head and upper torso.
                float body=1f/clip.sideToHeight;
                float height=Mathf.Min(body*.70f,1f), width=Mathf.Min(height*1.3f,1f);
                float leftEdge=Mathf.Clamp(clip.footX-width/2,0,1-width);
                float top=Mathf.Clamp(clip.footY-body,0,1-height);
                left.texture=actor.idle;
                PlayDialogPortrait(left,8,clip.idle,false,started,4,new Rect(leftEdge,1-top-height,width,height), cancel: core.destroyCancellationToken).Forget();
            }
            var enemy=DialogPose(enemyId);
            if (enemy!=null) BindDialogPortrait(right,enemy,true,started);
        }

        internal void BindDialogPortrait(RawImage portrait, DialogPortraitPose pose,bool mirrored,double started)
        {
            portrait.uvRect = mirrored ? new Rect(1,0,-1,1) : new Rect(0,0,1,1);
            var sheet = core.EpisodeBattlePart.EpisodeArt("Speaker"+pose.UnitId+"Loop");
            if (!sheet) return;
            portrait.texture = sheet;
            PlayDialogPortrait(portrait,pose.Frames,pose.Seconds,mirrored,started,5,new Rect(0,0,1,1), cancel: core.destroyCancellationToken).Forget();
        }

        internal 
        static async UniTask PlayDialogPortrait(RawImage portrait, int frames, double duration,
            bool mirrored, double started,int columns,Rect crop, CancellationToken cancel)
        {
            int rows = (frames+columns-1)/columns;
            int previous = -1;
            while (portrait && portrait.isActiveAndEnabled)
            {
                double age = Time.unscaledTimeAsDouble - started;
                int frame = (int)Math.Floor((age % duration)*frames/duration);
                if (frame != previous)
                {
                    int x = frame%columns, y = frame/columns;
                    portrait.uvRect = new Rect((x+crop.x+(mirrored ? crop.width : 0))/columns,
                        (rows-1-y+crop.y)/rows, (mirrored ? -crop.width : crop.width)/columns, crop.height/rows);
                    previous = frame;
                }
                await Frames.Next(cancel);
            }
        }
    }

    [Serializable] internal sealed class DialogPortraitPose
        {
            public int UnitId, Frames;
            public float Seconds, Width, Height, RightInset;
        }

    [Serializable] internal sealed class DialogPortraitList { public DialogPortraitPose[] Poses; }
}
