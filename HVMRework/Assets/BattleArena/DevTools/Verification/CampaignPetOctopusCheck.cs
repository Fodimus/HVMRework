#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignPetOctopusCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPetOctopusCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PreparePetOctopusCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            core.CampaignPetMineCheck.PreparePetMineCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException()).Change(p=>{
                p.pets.roster.Clear();
                p.pets.roster.Add(new PetProgress {id=5105,level=50,rank=4,stars=2,connectionLevel=1,
                    skillLevels=new[]{3,4,21,0,1}});
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=50;
            });
        }

        internal IEnumerator PetOctopusScenario()
        {
            Debug.Log(CombatOctopusCheck.Run());
            var c=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(c.TryGetStage(55,out var stage),"Missing Octopus stage 55.");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Click("CityBuilding22"); yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab");
            CampaignPlayerCheck.Click("PetCollectionTab"); yield return CampaignPlayerCheck.AwaitButton("PetRoster5105"); CampaignPlayerCheck.Click("PetRoster5105");
            yield return CampaignPlayerCheck.AwaitButton("PetActive"); CampaignPlayerCheck.Click("PetActive"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().pets.activePetId==5105,"Octopus was not selected in its roster.");
            core.Capture("pet-octopus-01-selected.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            CampaignPlayerCheck.Click("CityBuilding1"); yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var session=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(session!=null && session.CompanionPart.CampaignPetId==5105 && GameObject.Find("PetCombatName")?.GetComponent<Text>()?.text=="Спрутти",
                "Normal campaign entry did not show the selected Octopus.");
            var rows=new List<string>{"tick\twave\tevent\tunit\tslot\tskill\thp_before\tdamage\thp_after\tmove_factor\tarmor_delta\tresistance_delta"};
            var marks=new HashSet<BattleFighter>();
            int pulses=0,ticks=0;
            long firstPulse=0,firstTick=0;
            int hpLabel=0;
            string failure=null;
            void Observe(BattleEvent hit)
            {
                if (hit.Actor?.UnitId!=5105 || hit.SkillId!=51051 || hit.Target==null ||
                    (hit.Kind!=BattleEventKind.PetPulse && hit.Kind!=BattleEventKind.PeriodicDamage)) return;
                var target=hit.Target;
                float loss=0;
                if (hit.Kind==BattleEventKind.PetPulse)
                {
                    pulses++; marks.Add(target);
                    if (firstPulse==0) firstPulse=session.ArenaBattle.CurrentTick;
                    if (Mathf.Abs(target.BattleSessionOctopus.OctopusMovementFactor-.4f)>.001f ||
                        Mathf.Abs(target.BattleSessionOctopus.OctopusArmorDelta+13.32f)>.02f || Mathf.Abs(target.BattleSessionOctopus.OctopusResistanceDelta+38.68f)>.02f)
                        failure="Unexpected live movement or defense modifiers.";
                }
                else
                {
                    ticks++; loss=hit.Amount; hpLabel=Mathf.CeilToInt(loss);
                    if (firstTick==0) firstTick=session.ArenaBattle.CurrentTick;
                    if (!hit.IsPeriodic || !marks.Contains(target) || loss<=0 || loss>560.87f || target.Health<0)
                        failure="Unexpected target, timing or periodic amount.";
                }
                rows.Add(FormattableString.Invariant($"{session.ArenaBattle.CurrentTick}\t{session.WaveNumber}\t{hit.Kind}\t{target.UnitId}\t{target.Slot}\t{hit.SkillId}\t{target.Health+loss:R}\t{loss:R}\t{target.Health:R}\t{target.BattleSessionOctopus.OctopusMovementFactor:R}\t{target.BattleSessionOctopus.OctopusArmorDelta:R}\t{target.BattleSessionOctopus.OctopusResistanceDelta:R}"));
            }
            session.EventRaised+=Observe;
            bool castCaptured=false,damageCaptured=false,idleFigure=false,attackingFigure=false;
            float previous=Time.timeScale;
            try
            {
                Time.timeScale=1.5f;
                float limit=Time.realtimeSinceStartup+100;
                while (session.Status==BattleStatus.Running && Time.realtimeSinceStartup<limit)
                {
                    yield return new WaitForEndOfFrame();
                    CampaignPlayerCheck.Require(failure==null,failure);
                    var figure=GameObject.Find("PetFigure");
                    if (figure)
                    {
                        foreach (var image in figure.GetComponentsInChildren<RawImage>())
                        {
                            if (!image.texture) continue;
                            if (image.texture.name=="5105-idle") idleFigure=true;
                            if (image.texture.name=="5105-atk") attackingFigure=true;
                        }
                    }
                    var pulse=GameObject.Find("PetOctopusPulse")?.GetComponent<RawImage>();
                    if (!castCaptured && pulses>0 && pulse && pulse.texture && pulse.texture.name=="OctopusPulse" &&
                        GameObject.Find("PetMovementStatus"))
                    {
                        core.Capture("pet-octopus-02-ring.png"); castCaptured=true;
                    }
                    if (!damageCaptured && ticks>0 && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(label=>label.name=="PeriodicAmount" && label.text=="−"+hpLabel && label.color.a>.4f))
                    {
                        core.Capture("pet-octopus-03-loss.png"); damageCaptured=true;
                    }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(session.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(55) && castCaptured &&
                    damageCaptured && idleFigure && attackingFigure && firstPulse==390 && firstTick==420 && pulses>=3 && ticks>=7 && failure==null &&
                    marks.All(t=>t.BattleSessionOctopus.OctopusMovementFactor==1 && t.BattleSessionOctopus.OctopusArmorDelta==0 && t.BattleSessionOctopus.OctopusResistanceDelta==0),
                    $"Missing native Octopus result: pulse={pulses}@{firstPulse}, ticks={ticks}@{firstTick}, ring={castCaptured}, HP={damageCaptured}, art={idleFigure}/{attackingFigure}.");
                core.Capture("pet-octopus-04-victory.png");
            }
            finally
            {
                session.EventRaised-=Observe;Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(core.folder,"pet-octopus-events.tsv"),rows);
            }
        }
    }
}
#endif
