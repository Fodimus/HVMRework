#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Presentation;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena.Verification
{
    internal sealed class CampaignArtRosterCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignArtRosterCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator ArtRosterScenario()
        {
            Application.runInBackground=true;
            yield return CampaignPlayerCheck.AwaitButton("Arena");
            const string root="BattleArena/Presentation/Actors/";
            var metadata=GameAssets.Load<TextAsset>(root+"Clips");
            CampaignPlayerCheck.Require(metadata,"Missing battle figure manifest in Player.");
            var clips=JsonUtility.FromJson<global::BattleArena.Presentation.FigureClips>(metadata.text).actors;
            var catalog=FighterCatalog.Load();
            CampaignPlayerCheck.Require(clips.Length==477 && clips.Select(c=>c.unitId).OrderBy(id=>id)
                .SequenceEqual(catalog.Fighters.Select(f=>f.UnitId).OrderBy(id=>id)),
                "Figure IDs differ from the complete fighter catalog.");
            var verifiedIcons=new HashSet<string>();
            int assignments=0, portraits=0;
            foreach (var unit in catalog.Fighters)
            {
                var portrait=unit.LoadPortrait();
                CampaignPlayerCheck.Require(portrait && portrait.width>0 && portrait.height>0,"Missing portrait for "+unit.UnitId);
                GameAssets.Release(portrait);
                foreach (var assignment in unit.AssignedSkills)
                {
                    string name=Path.GetFileNameWithoutExtension(assignment.IconPath);
                    CampaignPlayerCheck.Require(!string.IsNullOrEmpty(name) && name==assignment.Fields.Text("icon"),
                        "Wrong native icon assignment "+unit.UnitId+"/"+assignment.SkillId);
                    assignments++;
                    if (!verifiedIcons.Add(name)) continue;
                    var texture=GameAssets.Load<Texture2D>("BattleArena/SkillIcons/"+name);
                    CampaignPlayerCheck.Require(texture && texture.width>0 && texture.height>0,"Missing skill texture "+name);
                    GameAssets.Release(texture);
                }
                if (++portraits%8==0) yield return null;
            }
            CampaignPlayerCheck.Require(portraits==477 && assignments==2405 && verifiedIcons.Count==1841,"Incomplete art catalog");
            var game=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>();
            foreach (int id in new[]{562,1018,562})
            {
                CampaignPlayerCheck.Require(catalog.TryGetFighter(id,out var unit),"Missing shared-ability unit "+id);
                var slot=unit.AssignedSkills.Single(s=>s.SkillId==5625);
                var icon=game.CampaignSkillDetails.AssignedSkillIcon(slot);
                CampaignPlayerCheck.Require(icon && icon.name==(id==562 ? "5625" : "10001"),"Shared skill displayed another fighter's icon");
            }
            Debug.Log($"BATTLE_PORTRAITS_VERIFIED {portraits} portraits, {verifiedIcons.Count} icons, {assignments} assignments");
            int count=0;
            foreach(var clip in clips)
            {
                CampaignPlayerCheck.Require(clip.idle>0 && clip.attack>0 && clip.sideToHeight>0 &&
                    clip.footX>=0 && clip.footX<=1 && clip.footY>=0 && clip.footY<=1,
                    "Invalid clip dimensions for "+clip.unitId);
                foreach(string suffix in new[]{"_idle","_atk"})
                {
                    var texture=GameAssets.Load<Texture2D>(root+clip.unitId+suffix);
                    CampaignPlayerCheck.Require(texture && texture.width==1024 && texture.height==512,"Missing battle animation "+clip.unitId+suffix);
                    GameAssets.Release(texture);
                }
                if(++count%8==0) yield return null;
            }
            Debug.Log("BATTLE_FIGURES_VERIFIED "+count+" fighters / "+count*2+" sheets / "+count*16+" frames");
        }
    }
}
#endif
