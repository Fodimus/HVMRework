#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Presentation;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena.Verification
{
    internal sealed class CampaignCastRosterCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCastRosterCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator CastRosterScenario()
        {
            yield return null;
            const string path = "BattleArena/Presentation/SkillActors/";
            var catalog=FighterCatalog.Load();
            var clips=JsonUtility.FromJson<global::BattleArena.Presentation.SkillFigureClips>(GameAssets.Load<TextAsset>(path+"Clips").text).clips;
            var pairs=new HashSet<(int unit,int skill)>();
            var rosterManuals=new HashSet<int>();
            var rows=new List<string>{"unit_id\tskill_id\taction\tart_seconds\tcombat_seconds\tframes\tvisible_at_32px\troster_ultimate\tdetail\towner_type\troute\tpresentation_seconds"};
            var target=RenderTexture.GetTemporary(256,128,0,RenderTextureFormat.ARGB32);
            var readback=new Texture2D(256,128,TextureFormat.RGBA32,false);
            try
            {
                foreach (var clip in clips)
                {
                    CampaignPlayerCheck.Require(pairs.Add((clip.unitId,clip.skillId)), "Duplicate animation: "+clip.skillId);
                    CampaignPlayerCheck.Require(catalog.TryGetFighter(clip.unitId,out var owner) &&
                        owner.AssignedSkills.Any(s=>s.SkillId==clip.skillId), "Unassigned cast: "+clip.skillId);
                    CampaignPlayerCheck.Require(catalog.TryGetSkill(clip.skillId,out var skill) && skill.Fields.Text("actions[1]")==clip.action,
                        "Source action does not match: "+clip.skillId);
                    bool manual=owner.UnitType==1 && skill.Fields.Flag("manual");
                    if (manual) CampaignPlayerCheck.Require(rosterManuals.Add(owner.UnitId),"Duplicate hero ultimate: "+owner.UnitId);
                    var timing=BattleTimings.Find(owner.UnitFields.Text("skelet"),clip.action.ToLowerInvariant());
                    // Masha's published action has a duration and no combat hit marker.
                    bool hasDuration = timing!=null ? timing.duration>0 :
                        clip.unitId==545 && clip.skillId==5452 && Mathf.Abs(clip.presentationDuration-4.7f)<.001f;
                    CampaignPlayerCheck.Require(hasDuration && clip.duration>0 && clip.sideToHeight>0 &&
                        clip.footX>=0 && clip.footX<=1 && clip.footY>=0 && clip.footY<=1,
                        "Authored cast duration or figure anchor mismatch: "+clip.skillId);
                    var sheet=GameAssets.Load<Texture2D>(path+clip.skillId);
                    CampaignPlayerCheck.Require(sheet && sheet.width==2048 && sheet.height==1024 && clip.columns==8 && clip.rows==4 &&
                        clip.frames==32, "Missing imported cast sheet: "+clip.skillId);
                    Texture2D detail = null;
                    var seenFrames = new bool[clip.frames];
                    var previous=RenderTexture.active;
                    try
                    {
                        ScanFrames(sheet);
                        if (clip.detailSize > 0)
                        {
                            detail = GameAssets.Load<Texture2D>(path+clip.skillId+"_detail");
                            CampaignPlayerCheck.Require(detail && detail.width==sheet.width && detail.height==sheet.height &&
                                clip.detailLeft>=0 && clip.detailTop>=0 && clip.detailLeft+clip.detailSize<=1 &&
                                clip.detailTop+clip.detailSize<=1, "Missing or misplaced caster detail: "+clip.skillId);
                            CampaignPlayerCheck.Require(ScanFrames(detail)>0, "Empty caster detail: "+clip.skillId);
                        }
                    }
                    finally
                    {
                        RenderTexture.active=previous;
                        GameAssets.Release(sheet);
                        if (detail) GameAssets.Release(detail);
                    }
                    int visible = seenFrames.Count(value=>value);
                    CampaignPlayerCheck.Require(visible>0, "All cast frames transparent in Player: "+clip.skillId);
                    float combatSeconds=timing?.duration ?? 0f;
                    float presentationSeconds=combatSeconds>0 ? combatSeconds : clip.presentationDuration;
                    string route=skill.Fields.Flag("manual") ? "manual":"automatic";
                    rows.Add(FormattableString.Invariant($"{clip.unitId}\t{clip.skillId}\t{clip.action}\t{clip.duration:R}\t{combatSeconds:R}\t{clip.frames}\t{visible}\t{(manual?1:0)}\t{(clip.detailSize>0?1:0)}\t{owner.UnitType}\t{route}\t{presentationSeconds:R}"));
                    if (pairs.Count%8==0) yield return null;

                    int ScanFrames(Texture2D texture)
                    {
                        Graphics.Blit(texture,target);
                        RenderTexture.active=target;
                        readback.ReadPixels(new Rect(0,0,256,128),0,0);
                        var pixels=readback.GetPixels32();
                        int present=0;
                        for (int frame=0;frame<clip.frames;frame++)
                        {
                            int x=frame%clip.columns*32, y=frame/clip.columns*32;
                            bool found=false;
                            for (int row=0;row<32 && !found;row++)
                                for (int col=0;col<32;col++)
                                    if (pixels[(y+row)*256+x+col].a>16) {found=true;break;}
                            if (found) { seenFrames[frame]=true; present++; }
                        }
                        return present;
                    }
                }
                var heroes=catalog.Fighters.Where(f=>f.UnitType==1).Select(f=>f.UnitId);
                CampaignPlayerCheck.Require(rosterManuals.SetEquals(heroes),"Missing hero ultimate textures in Player.");
                var expected=new HashSet<(int,int)>();
                foreach (var unit in catalog.Fighters)
                {
                    var actor=new BattleFighter(catalog,unit,1,1000,1,true,false,0,1,1,null,
                        default(CampaignRankStats),_=>true,fighterRank:1000);
                    if (actor.ManualSkill!=null && actor.ManualSkill.Fields.Text("actions[1]").Length>0)
                        expected.Add((unit.UnitId,actor.UltimateSkillId));
                    foreach (var learned in actor.AutomaticAbilities)
                        if (learned.Skill.Fields.Text("actions[1]").Length>0)
                            expected.Add((unit.UnitId,learned.SkillId));
                }
                CampaignPlayerCheck.Require(expected.SetEquals(pairs),"Cast manifest differs from executable manual/automatic assignments: "+
                    string.Join(",",expected.Except(pairs))+" / "+string.Join(",",pairs.Except(expected)));
                Directory.CreateDirectory(core.folder);
                File.WriteAllLines(Path.Combine(core.folder,"cast-roster.tsv"),rows);
                Debug.Log($"CAST_ROSTER_OK {rosterManuals.Count} hero ultimates; {pairs.Count} sheets, {clips.Sum(c=>c.frames)} frames");
            }
            finally { global::UnityEngine.Object.Destroy(readback); RenderTexture.ReleaseTemporary(target); }
        }
    }
}
#endif
