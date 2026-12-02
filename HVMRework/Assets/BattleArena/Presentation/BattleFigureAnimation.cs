using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Collections;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class BattleFigureAnimation
    {

        readonly CampaignView core;
        internal BattleFigureAnimation(CampaignView core) => this.core = core;

        internal Dictionary<(int unitId, int form), FigureClip> figureClips;
        internal readonly Dictionary<int, Dictionary<int, SkillFigureClip>> skillFigureClips = new();
        internal readonly Dictionary<int, List<SkillFigureClip>> skillSheetOwners = new();
        internal readonly Dictionary<(int unitId, int form), (Texture2D idle, Texture2D attack)> figureSheets = new();
        internal readonly List<(int unitId, int form)> retiredFigures = new();
        internal readonly List<FigureAnimation> windowFigures = new();

        internal void ReleaseUnusedFigureSheets(bool all)
        {
            if (figureSheets.Count == 0) return;
            retiredFigures.Clear();
            foreach (var pair in figureSheets)
            {
                var key = pair.Key;
                if (windowFigures.Exists(figure => figure.Uses(key.unitId, key.form)) ||
                    core.CastPreviewPart.castPreview?.Uses(key.unitId, key.form) == true) continue;
                if (!all && (core.CampaignBattleView.allied.Exists(t => t.Id == key.unitId && t.FigureForm == key.form) ||
                    core.CampaignBattleView.hostile.Exists(t => t.Id == key.unitId && t.FigureForm == key.form))) continue;
                retiredFigures.Add(key);
            }
            foreach (var id in retiredFigures)
            {
                var sheet = figureSheets[id];
                if (sheet.idle) GameAssets.Release(sheet.idle);
                if (sheet.attack) GameAssets.Release(sheet.attack);
                if (id.form==0) { core.ActorMotionPart.ReleaseMotion(id.unitId,false); core.ActorMotionPart.ReleaseMotion(id.unitId,true); }
                if (id.form==0) ReleaseSkillSheets(id.unitId);
                figureSheets.Remove(id);
            }
        }

        internal void ReleaseSkillSheets(int unitId)
        {
            if (!skillFigureClips.TryGetValue(unitId, out var casts)) return;
            foreach (var cast in casts.Values)
            {
                var outer = cast.sheet;
                var center = cast.detailSheet;
                cast.sheet = cast.detailSheet = null;
                // Forest Guards can share a single original skill texture.
                if (skillSheetOwners[cast.skillId].Exists(other => other.sheet)) continue;
                if (outer) GameAssets.Release(outer);
                if (center) GameAssets.Release(center);
            }
        }

        internal void EnsureFigureCatalog()
        {
            if (figureClips == null)
            {
                figureClips = new Dictionary<(int, int), FigureClip>();
                core.ActorMotionPart.ReadMotionClips();
                foreach (string folder in new[] { "Actors", "HydraForms" })
                {
                    var manifest = GameData.ReadOptional<FigureClips>("BattleArena/Presentation/" + folder + "/Clips");
                    if (manifest != null)
                        foreach (var clip in manifest.actors)
                            figureClips.Add((clip.unitId, clip.form), clip);
                }
                var skills = GameData.ReadOptional<SkillFigureClips>("BattleArena/Presentation/SkillActors/Clips");
                if (skills != null)
                    foreach (var clip in skills.clips)
                    {
                        if (!skillFigureClips.TryGetValue(clip.unitId, out var bySkill))
                            skillFigureClips.Add(clip.unitId, bySkill=new Dictionary<int, SkillFigureClip>());
                        bySkill.Add(clip.skillId, clip);
                        if (!skillSheetOwners.TryGetValue(clip.skillId,out var owners))
                            skillSheetOwners.Add(clip.skillId,owners=new List<SkillFigureClip>());
                        owners.Add(clip);
                    }
            }
        }

        internal FigureAnimation Figure(RectTransform parent, int unitId, int form, bool mirror, float x,
            float foot, float height, float phase, bool firstEpisodeLook=false)
        {
            EnsureFigureCatalog();
            var key = (unitId, form);
            if (!figureClips.TryGetValue(key, out var entry)) return null;
            Dictionary<int, SkillFigureClip> casts = null;
            if (form == 0) skillFigureClips.TryGetValue(unitId, out casts);
            if (!figureSheets.TryGetValue(key, out var sheets))
            {
                string path = form == 0 ? "BattleArena/Presentation/Actors/" + unitId :
                    "BattleArena/Presentation/HydraForms/" + unitId + "_" + form;
                sheets = (GameAssets.Load<Texture2D>(path + "_idle"), GameAssets.Load<Texture2D>(path + "_atk"));
                figureSheets.Add(key, sheets);
            }
            var (idle, attack) = sheets;
            if (!idle || !attack) return null;
            float side = height * entry.sideToHeight;
            float left = x - (mirror ? 1 - entry.footX : entry.footX) * side;
            var image = CampaignView.Picture(parent, "AnimatedFigure", left, foot - entry.footY * side, side, side, idle);
            if (!core.ActorMotionPart.motionClips.TryGetValue((unitId,firstEpisodeLook), out var motions) && firstEpisodeLook)
                core.ActorMotionPart.motionClips.TryGetValue((unitId,false),out motions);
            return new FigureAnimation(image, idle, attack, entry, casts, mirror, phase, x, foot, height,
                core, form == 0 ? motions : null);
        }

        internal void Update()
        {
            if (core.screenType != "Battle")
            {
                if(core.screenType=="ArenaResult" && core.GameWindowsPart.HasWindow("Battle")) return;
                for (int i = windowFigures.Count - 1; i >= 0; i--)
                {
                    var figure = windowFigures[i];
                    if (figure.IsVisible) figure.Tick(core.ActorMotionPart.FigureTime);
                    else windowFigures.RemoveAt(i);
                }
                if (core.CastPreviewPart.castPreview != null) core.CastPreviewPart.castPreview.Tick(core.ActorMotionPart.FigureTime);
                if (figureSheets.Count > windowFigures.Count + (core.CastPreviewPart.castPreview == null ? 0 : 1)) ReleaseUnusedFigureSheets(true);
                if (core.CampaignBattleView.loadedField && core.screenType != "Result") core.CampaignBattleView.ReleaseField();
                return;
            }
            if (!core.ActorMotionPart.waveTravelling) core.CampaignBattleView.ArrangeFormation();
            float now = core.ActorMotionPart.FigureTime;
            foreach (var token in core.CampaignBattleView.allied) token.Figure?.Tick(now);
            foreach (var token in core.CampaignBattleView.hostile) token.Figure?.Tick(now);
        }
    }

    [Serializable]
        internal sealed class FigureClip
        {
            public int unitId, form;
            public float idle, attack, sideToHeight, footX, footY;
        }

    [Serializable]
        internal sealed class FigureClips { public FigureClip[] actors; }

    [Serializable]
        internal class SkillFigureClip
        {
            public int unitId, skillId, frames, columns, rows;
            public string action;
            public float duration, sideToHeight, footX, footY, presentationDuration;
            public float detailLeft, detailTop, detailSize;
            [NonSerialized] public Texture2D sheet, detailSheet;
        }

    [Serializable]
        internal sealed class SkillFigureClips { public SkillFigureClip[] clips; }

    internal sealed class FigureAnimation
        {
            internal readonly RawImage image;
            internal RawImage detailImage;
            internal readonly Texture2D idleSheet, attackSheet;
            internal readonly FigureClip clip;
            internal readonly Dictionary<int, SkillFigureClip> skills;
            internal SkillFigureClip skill;
            internal readonly bool mirror;
            internal readonly float phase, x, foot, height;
            internal float attackStarted = float.NegativeInfinity;
            internal float actionDuration;
            internal float flashUntil;
            internal int lastFrame = -1;
            internal bool playingSkill, alive = true;
            internal             readonly CampaignView view;
            internal             readonly Dictionary<string,MotionClip> motions;
            internal MotionClip reaction;
            internal int previewRepeats;
            internal float reactionStarted, strideStarted, sampledAt, lastMovement=float.NegativeInfinity;
            internal Vector2 sampledPosition;
            internal bool positionKnown, moving, travelling, cheering;
            public bool IsVisible => image && image.isActiveAndEnabled;
            public int UnitId => clip.unitId;
            public bool Uses(int id, int form) => IsVisible && clip.unitId == id && clip.form == form;

            public FigureAnimation(RawImage image, Texture2D idle, Texture2D attack,
                FigureClip clip, Dictionary<int, SkillFigureClip> skills, bool mirror, float phase,
                float x, float foot, float height, CampaignView view, Dictionary<string, MotionClip> motions)
            {
                this.image = image;
                idleSheet = idle;
                attackSheet = attack;
                this.clip = clip;
                this.skills = skills;
                this.mirror = mirror;
                this.phase = phase;
                this.x = x;
                this.foot = foot;
                this.height = height;
                this.view = view;
                this.motions = motions;
                Tick(view.ActorMotionPart.FigureTime);
            }

            public void StartAction(int skillId, float castSeconds, string action = null)
            {
                if (!alive) return;
                if (string.IsNullOrEmpty(action) && skills != null && skills.TryGetValue(skillId,out var assigned))
                    action = assigned.action;
                skill = CampaignViewActorMotion.Motion(action);
                reaction = null;
                travelling = false;
                cheering = false;
                if (skill == null && skills != null && skills.TryGetValue(skillId, out skill) && !skill.sheet)
                {
                    skill.sheet = GameAssets.Load<Texture2D>("BattleArena/Presentation/SkillActors/" + skillId);
                    if (skill.detailSize > 0)
                        skill.detailSheet = GameAssets.Load<Texture2D>("BattleArena/Presentation/SkillActors/" + skillId + "_detail");
                }
                if ((skill == null || !skill.sheet) && motions != null)
                {
                    if (string.IsNullOrEmpty(action) && motions.TryGetValue("atk",out var basic) && basic.basicSkill == skillId)
                        action = "atk";
                    skill = CampaignViewActorMotion.Motion(action);
                }
                playingSkill = skill != null && skill.sheet;
                actionDuration = castSeconds > 0 ? castSeconds :
                    playingSkill ? (skill.presentationDuration>0 ? skill.presentationDuration : skill.duration) : clip.attack;
                attackStarted = view.ActorMotionPart.FigureTime;
                Tick(attackStarted);
            }

            public void CancelAction() { attackStarted = float.NegativeInfinity; Tick(view.ActorMotionPart.FigureTime); }
            public void Hurt()
            {
                if (!alive) return;
                float now = view.ActorMotionPart.FigureTime;
                if (now >= attackStarted + actionDuration && (reaction == null || now >= reactionStarted + reaction.duration))
                    CampaignViewActorMotion.PlayReaction("damaged");
                flashUntil = now + .14f;
            }
            public void SetAlive(bool value)
            {
                if (alive == value) return;
                alive = value;
                reaction = null;
                cheering = false;
                travelling = false;
                if (!alive) CampaignViewActorMotion.PlayReaction("death");
                CancelAction();
            }

            public void Tick(float now)
            {
                float age = now - attackStarted;
                bool attacking = alive && !view.EpisodeModalPart.episodeDialogPose && age >= 0 && age < actionDuration;
                SkillFigureClip pose = attacking ? (playingSkill ? skill : null) : CampaignViewActorMotion.PoseAt(now, out age);
                if (view.EpisodeModalPart.episodeDialogPose && alive && motions!=null)
                {
                    pose=CampaignViewActorMotion.Motion("idle");
                    if (pose!=null) age=Mathf.Repeat(now+phase,pose.duration);
                }
                var texture = pose != null ? pose.sheet : attacking ? attackSheet : idleSheet;
                int columns = pose?.columns ?? 4, rows = pose?.rows ?? 2;
                int frames = pose?.frames ?? 8;
                int frame = pose != null || attacking
                    ? Mathf.Clamp(Mathf.FloorToInt(frames * age / (attacking ? actionDuration : pose.duration)),0,frames-1)
                    : !alive ? 0
                    : Mathf.FloorToInt(8 * Mathf.Repeat(now + phase, clip.idle) / clip.idle);
                image.color = !alive && pose == null ? new Color32(95, 101, 114, 125)
                    : alive && !view.EpisodeModalPart.episodeDialogPose && now < flashUntil ? new Color32(255, 162, 129, 255) : Color.white;
                bool detailed = pose != null && pose.detailSheet;
                if (detailImage)
                {
                    detailImage.enabled = detailed;
                    detailImage.color = image.color;
                }
                if (frame == lastFrame && image.texture == texture) return;
                if (image.texture != texture)
                {
                    float side = height * (pose?.sideToHeight ?? clip.sideToHeight);
                    float anchorX = pose?.footX ?? clip.footX;
                    float anchorY = pose?.footY ?? clip.footY;
                    image.rectTransform.sizeDelta = new Vector2(side, side);
                    image.rectTransform.anchoredPosition = new Vector2(
                        x - (mirror ? 1 - anchorX : anchorX) * side, anchorY * side - foot);
                    image.texture = texture;
                    if (detailed)
                    {
                        if (!detailImage)
                            detailImage = CampaignView.Picture(image.rectTransform, "CasterDetail", 0, 0, 1, 1, pose.detailSheet);
                        detailImage.enabled = true;
                        detailImage.texture = pose.detailSheet;
                        detailImage.color = image.color;
                        detailImage.rectTransform.anchoredPosition = new Vector2(
                            (mirror ? 1 - pose.detailLeft - pose.detailSize : pose.detailLeft) * side,
                            -pose.detailTop * side);
                        detailImage.rectTransform.sizeDelta = Vector2.one * (pose.detailSize * side);
                    }
                }
                lastFrame = frame;
                // Inset half a texel to avoid a neighbour bleeding into the edge.
                float w = 1f / columns - 1f / texture.width, h = 1f / rows - 1f / texture.height;
                float u = (float)(frame % columns) / columns + .5f / texture.width;
                float v = (float)(rows - 1 - frame / columns) / rows + .5f / texture.height;
                image.uvRect = new Rect(mirror ? u + w : u, v, mirror ? -w : w, h);
                if (detailed) detailImage.uvRect = image.uvRect;
            }
[System.NonSerialized] CampaignViewActorMotion campaignViewActorMotionComponent;
internal CampaignViewActorMotion CampaignViewActorMotion => campaignViewActorMotionComponent ??= new CampaignViewActorMotion(this);
        }
}
