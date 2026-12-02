using System.Collections;
using System;
using System.Collections.Generic;
using UnityEngine;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class MerlinBeamPart
    {

        readonly CampaignCanvas core;
        internal MerlinBeamPart(CampaignCanvas core) => this.core = core;

        internal 
        static readonly BeamClip MerlinClip = new BeamClip {
            Frames=8, Columns=1, Rows=8, Duration=.2f, Width=1, Height=.15f, OriginY=.5f, EndX=1, EndY=.5f
        };
        internal Dictionary<int,BeamClip> singleLinkBeams;

        internal bool TryGetSingleLinkBeam(int skillId, out BeamClip clip)
        {
            if (singleLinkBeams==null)
            {
                singleLinkBeams=new Dictionary<int,BeamClip>();
                var beams=GameData.ReadOptional<BeamClips>("BattleArena/Presentation/Effects/SingleLink/Clips");
                if (beams != null)
                    foreach (var entry in beams.Entries)
                        if (entry.Frames>0 && entry.Rows>0 && entry.Columns>0 && entry.Frames<=entry.Rows*entry.Columns &&
                            entry.Duration>0 && entry.Width>0 && entry.Height>0 && !string.IsNullOrEmpty(entry.Sheet))
                            singleLinkBeams[entry.SkillId]=entry;
            }
            if (!singleLinkBeams.TryGetValue(skillId,out clip)) return false;
            if (!clip.Texture) clip.Texture=GameAssets.Load<Texture2D>(clip.Sheet);
            return clip.Texture;
        }

        public bool HasSingleLinkBeam(int skillId) => TryGetSingleLinkBeam(skillId,out _);

        public void ShowSingleLinkBeam(int skillId, bool originAllied, int originIndex, bool targetAllied, int targetIndex)
        {
            if (core.screenType!="Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled || !TryGetSingleLinkBeam(skillId,out var clip)) return;
            var sources=originAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            var targets=targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (originIndex<0 || originIndex>=sources.Count || targetIndex<0 || targetIndex>=targets.Count) return;
            var source=sources[originIndex];
            var target=targets[targetIndex];
            if (source!=target) PlayBeam(source,target,clip.Texture,clip, cancel: core.destroyCancellationToken).Forget();
        }

        public void ShowSingleLinkAmount(bool targetAllied, int index, float amount, bool healing, bool critical)
        {
            var targets=targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (core.screenType!="Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled || index<0 || index>=targets.Count || amount<=0) return;
            var fighter=targets[index];
            var at=new Vector2(fighter.StartX,fighter.StartY);
            if (healing) core.CampaignBattleView.FloatAmount(core.CampaignBattleView.effects,at,"+"+Mathf.CeilToInt(amount),CampaignCanvas.HealthGreen,29, cancel: core.destroyCancellationToken).Forget();
            else core.CampaignBattleView.FloatDamage(core.CampaignBattleView.effects,at,amount,critical, cancel: core.destroyCancellationToken).Forget();
        }

        public void ShowMerlinBeam(bool originAllied, int originIndex, bool targetAllied, int targetIndex, float amount, bool critical=false)
        {
            if (core.screenType != "Battle" || !core.CampaignBattleView.effects || !core.isActiveAndEnabled) return;
            var sources = originAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            var targets = targetAllied ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (originIndex < 0 || originIndex >= sources.Count || targetIndex < 0 || targetIndex >= targets.Count) return;
            var sheet = core.Art("Effects/MerlinBeam5163");
            var origin = sources[originIndex];
            var target = targets[targetIndex];
            if (sheet) PlayBeam(origin, target, sheet, MerlinClip, cancel: core.destroyCancellationToken).Forget();
            if (amount > 0)
                core.CampaignBattleView.FloatDamage(core.CampaignBattleView.effects, new Vector2(target.StartX, target.StartY), amount, critical, cancel: core.destroyCancellationToken).Forget();
        }

        internal async UniTask PlayBeam(BattleToken origin, BattleToken target, Texture2D sheet, BeamClip clip, CancellationToken cancel)
        {
            var layer = core.CampaignBattleView.effects;
            int wave = core.CampaignBattleView.drawnWave;
            var localAxis = new Vector2((clip.EndX-clip.OriginX)*clip.Width,(clip.EndY-clip.OriginY)*clip.Height);
            if (localAxis.sqrMagnitude<.0001f) return;
            float axisLength=localAxis.magnitude;
            float axisAngle=Mathf.Atan2(localAxis.y,localAxis.x)*Mathf.Rad2Deg;
            var beam = UiWidgets.Picture(layer, sheet.name, 0, 0, 1, 1, sheet);
            var tr = beam.rectTransform;
            tr.pivot = new Vector2(clip.OriginX,clip.OriginY);
            for (float elapsed = 0; elapsed < clip.Duration; elapsed += Time.deltaTime)
            {
                if (!beam || !layer || !layer.gameObject.activeInHierarchy || core.CampaignBattleView.drawnWave != wave || !origin.Root || !target.Root)
                    break;
                var from = new Vector2(origin.StartX, -origin.StartY);
                var to = new Vector2(target.StartX, -target.StartY);
                var delta = to - from;
                float scale = delta.magnitude/axisLength;
                tr.anchoredPosition = from;
                float height=clip==MerlinClip ? Mathf.Clamp(scale*clip.Height,36,86) : scale*clip.Height;
                tr.sizeDelta = new Vector2(scale*clip.Width,height);
                tr.localRotation = Quaternion.Euler(0, 0, Mathf.Atan2(delta.y,delta.x)*Mathf.Rad2Deg-axisAngle);
                int frame=Mathf.Min(clip.Frames-1,(int)(elapsed*clip.Frames/clip.Duration));
                int row=frame/clip.Columns;
                int column=frame%clip.Columns;
                beam.uvRect=new Rect((float)column/clip.Columns,1-(row+1f)/clip.Rows,1f/clip.Columns,1f/clip.Rows);
                await Frames.Next(cancel);
            }
            if (beam) global::UnityEngine.Object.Destroy(beam.gameObject);
        }
    }

    [Serializable]
internal         sealed class BeamClip
        {
            public int SkillId=0, Frames=0, Columns=0, Rows=0;
            public string Sheet="", Effect="";
            public float Duration=0, Width=0, Height=0, OriginX=0, OriginY=0, EndX=0, EndY=0;
            [NonSerialized] public Texture2D Texture;
        }

    [Serializable]
internal         sealed class BeamClips { public BeamClip[] Entries=Array.Empty<BeamClip>(); }
}
