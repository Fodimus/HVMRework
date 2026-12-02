#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using BattleArena.Combat;
using BattleArena.Presentation;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignFirstEpisodePoseTrace
    {

        readonly CampaignPlayerCheck core;
        internal CampaignFirstEpisodePoseTrace(CampaignPlayerCheck core) => this.core = core;
        // This trace observes the same texture and UV rectangle drawn into the Player's canvas.
        // Recording carries on through wave travel and the victory hold, while combat ticks stop.
        internal IEnumerator TraceFirstEpisodePoses(BattleSession session)
        {
            var view=global::UnityEngine.Object.FindFirstObjectByType<CampaignCanvas>();
            var field=GameObject.Find("Combatants")?.transform;
            if (!field) yield break;
            var previous=new Dictionary<RawImage,(Texture texture,Rect uv,bool frozen)>();
            var runeFrames=new Dictionary<RawImage,Rect>();
            var plateLayer=GameObject.Find("CombatantStatus")?.transform;
            bool savedKill=false,savedRune=false;
            bool savedFlight=false,savedLanding=false;
            var groundLayer=GameObject.Find("Companions")?.transform;
            using var log=new StreamWriter(Path.Combine(core.folder,"first-episode-poses.tsv"));
            using var statuses=new StreamWriter(Path.Combine(core.folder,"first-episode-statuses.tsv"));
            log.WriteLine("wall_s\ttick\twave\tactor\tsheet\tu\tv\tfloor_x\tfloor_y\tfrozen");
            statuses.WriteLine("wall_s\ttick\twave\tactor\tstatus\tframe");
            float start=Time.unscaledTime;
            float flush=start;
            float sampleAt=start;
            while(field && field.gameObject.activeInHierarchy)
            {
                bool heartbeat=Time.unscaledTime>=sampleAt;
                if (heartbeat) sampleAt=Time.unscaledTime+.35f;
                int visibleRunes=0,oldestRuneFrame=0;
                foreach(Transform node in field)
                {
                    if(!node.gameObject.activeInHierarchy) continue;
                    var rune=node.Find("LichHasteRune")?.GetComponent<RawImage>();
                    if(rune && rune.isActiveAndEnabled && rune.texture)
                    {
                        visibleRunes++;
                        var uv=rune.uvRect;
                        int frame=Mathf.RoundToInt(uv.x*8)+(10-Mathf.RoundToInt(uv.y*11))*8;
                        oldestRuneFrame=Mathf.Max(oldestRuneFrame,frame);
                        if(!runeFrames.TryGetValue(rune,out var oldRune) || oldRune!=uv)
                        {
                            runeFrames[rune]=uv;
                            statuses.WriteLine(FormattableString.Invariant(
                                $"{Time.unscaledTime-start:F3}\t{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t{node.name}\tLichHasteRune\t{frame}"));
                        }
                    }
                    var figure=node.Find("Actor/AnimatedFigure")?.GetComponent<RawImage>();
                    if(!figure || !figure.isActiveAndEnabled || !figure.texture) continue;
                    var state=(figure.texture,figure.uvRect,view.EpisodeBattlePart.EpisodeFrozen);
                    if(previous.TryGetValue(figure,out var last) && last==state && !heartbeat && !view.EpisodeBattlePart.EpisodeFrozen) continue;
                    previous[figure]=state;
                    var rect=(RectTransform)node;
                    var pos=rect.anchoredPosition;
                    float footX=pos.x+rect.rect.width*.5f,footY=-pos.y+rect.rect.height-4;
                    log.WriteLine(FormattableString.Invariant(
                        $"{Time.unscaledTime-start:F3}\t{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t{node.name}\t{figure.texture.name}\t{figure.uvRect.x:F6}\t{figure.uvRect.y:F6}\t{footX:F2}\t{footY:F2}\t{view.EpisodeBattlePart.EpisodeFrozen}"));
                }
                if(!savedRune && visibleRunes>=2 && oldestRuneFrame>=8 && oldestRuneFrame<72)
                {
                    ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,"episode-wave-2-lich.png"));
                    savedRune=true;
                }
                if(!savedFlight)
                    foreach(var shot in session.ProjectilesPartComponent.Projectiles)
                    {
                        if(!shot.BattleSessionEpisodeProjectiles.IsEpisodeFireArrow || shot.AgeTicks<13 || shot.AgeTicks>23) continue;
                        var visual=GameObject.Find("Feedback/Projectile10008")?.transform;
                        if(!visual) visual=GameObject.Find("Projectile10008")?.transform;
                        if(!visual || !visual.Find("Layer01_additive")) continue;
                        ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,"episode-skeleton-arrow.png"));
                        statuses.WriteLine(FormattableString.Invariant(
                            $"{Time.unscaledTime-start:F3}\t{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t108\tProjectile10008\t{shot.AgeTicks}"));
                        savedFlight=true;
                        break;
                    }
                if(!savedLanding && groundLayer)
                {
                    var impact=groundLayer.Find("Impact10008")?.GetComponent<RawImage>();
                    if(impact && impact.isActiveAndEnabled && impact.texture && impact.uvRect.width<.3f &&
                       impact.uvRect.y>=.5f && Mathf.RoundToInt(impact.uvRect.x*4)>=1)
                    {
                        ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,"episode-skeleton-fire.png"));
                        statuses.WriteLine(FormattableString.Invariant(
                            $"{Time.unscaledTime-start:F3}\t{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t108\tImpact10008\t{Mathf.RoundToInt(impact.uvRect.x*4)}"));
                        savedLanding=true;
                    }
                }
                if(!savedKill && plateLayer && session.WaveNumber==1)
                    foreach(Transform plate in plateLayer)
                    {
                        var word=plate.Find("EpisodeKill")?.GetComponent<Text>();
                        if (!word || !word.isActiveAndEnabled || word.text!="Убийство") continue;
                        statuses.WriteLine(FormattableString.Invariant(
                            $"{Time.unscaledTime-start:F3}\t{session.ArenaBattle.CurrentTick}\t1\t{plate.name}\tEpisodeKill\t"));
                        ScreenCapture.CaptureScreenshot(Path.Combine(core.folder,"episode-first-kill.png"));
                        savedKill=true;
                        break;
                    }
                if(Time.unscaledTime-flush>=1) { log.Flush();statuses.Flush();flush=Time.unscaledTime; }
                yield return new WaitForEndOfFrame();
            }
        }
    }
}
#endif
