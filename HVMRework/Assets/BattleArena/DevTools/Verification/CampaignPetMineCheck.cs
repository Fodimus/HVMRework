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
    internal sealed class CampaignPetMineCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPetMineCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PreparePetMineCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"pet-mine-entry.json"))) return;
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=30;
                p.teamExperience=0; p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.heroes=CampaignPlayerCheck.PetCheckHeroes.Select(id=>new HeroProgress {unitId=id,level=30,stars=2,rank=3}).ToList();
                p.SetTeam(CampaignPlayerCheck.PetCheckHeroes);
                p.introductoryBattleWon=true;
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.MineStage-1).ToList();
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.landingMap=LandingMap.City;
                var ledger=p.PlayerJourneyPetProgress.EnsurePetSystem();
                var pet=p.PlayerJourneyPetProgress.GetPet(BombardierMine.PetId);
                if (pet==null)
                {
                    pet=new PetProgress {id=BombardierMine.PetId,stars=2,connectionLevel=1};
                    ledger.roster.Add(pet);
                }
                pet.level=10; pet.rank=2;
                ledger.activePetId=0;
            });
        }

        internal IEnumerator PetMineScenario()
        {
            bool starting=core.checkMode=="pet-bombardier";
            var path=Path.Combine(core.folder,"pet-mine-entry.json");
            var proof=starting ? new MineProof() : JsonUtility.FromJson<MineProof>(File.ReadAllText(path));
            if (core.checkMode=="pet-bombardier-restore")
            {
                yield return null;
                var after=core.Saved();
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(after) && after.completedStages.Count(id=>id==CampaignPlayerCheck.MineStage)==1 &&
                    after.pets.activePetId==BombardierMine.PetId && after.pets.revision==proof.petRevision &&
                    after.coins==proof.goldAfter && after.teamExperience==proof.xpAfter,
                    "A restart duplicated the campaign reward or lost the selected companion.");
                yield break;
            }
            var catalog=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetStage(CampaignPlayerCheck.MineStage,out var stage),"Missing pet test campaign stage.");
            if (starting)
            {
                yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Click("CityBuilding22"); yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab");
                CampaignPlayerCheck.Click("PetCollectionTab"); yield return CampaignPlayerCheck.AwaitButton("PetRoster5110"); CampaignPlayerCheck.Click("PetRoster5110");
                yield return CampaignPlayerCheck.AwaitButton("PetActive"); CampaignPlayerCheck.Click("PetActive"); yield return null;
                CampaignPlayerCheck.Require(core.Saved().pets.activePetId==5110 && core.Saved().PlayerJourneyPetProgress.GetPet(5110).rank==2,"The roster did not select Bombardier.");
                core.Capture("pet-mine-01-selected.png");
                CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
                CampaignPlayerCheck.Click("CityBuilding1"); yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId);
                CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId); yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55");
                yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                int before=core.Saved().energy;
                proof.xpBefore=core.Saved().teamExperience;
                CampaignPlayerCheck.Click("StartBattle");
                var entered=core.Saved();
                CampaignPlayerCheck.Require(CampaignProgress.Pending(entered) && entered.attempt.stageId==CampaignPlayerCheck.MineStage &&
                    before-entered.energy==stage.EnergyCost,"Companion battle did not charge the single entry cost.");
                proof.energyAtEntry=entered.energy; proof.token=entered.attempt.token; proof.petRevision=entered.pets.revision;
                File.WriteAllText(path,JsonUtility.ToJson(proof,true));
            }
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle!=null && battle.CompanionPart.CampaignPetId==5110 && battle.Heroes.Count==5 &&
                battle.Heroes.All(h=>h.UnitId!=5110) && core.Saved().attempt.token==proof.token &&
                core.Saved().energy==proof.energyAtEntry && GameObject.Find("PetCombatPanel") &&
                GameObject.Find("PetCombatName")?.GetComponent<Text>()?.text=="Бомбардир",
                "Five heroes, Russian companion name, HUD or pending ticket missing.");
            var log=new List<string>{"tick\twave\tevent\tskill\ttarget_id\ttarget_slot\trole\thp_before\tdamage\thp_after"};
            var hp=new Dictionary<BattleFighter,float>();
            int armed=0,exploded=0,primary=0,support=0,lastArmedTick=-1,lastBoomTick=-1;
            bool seenMarker=false,seenBurst=false;
            string diagnosis=null;
            void Observe(BattleEvent e)
            {
                if (e.Actor?.UnitId!=5110 || e.Target==null) return;
                int tick=Mathf.RoundToInt(battle.ElapsedSeconds*BattleSession.ArenaTicksPerSecond);
                var target=e.Target;
                int role=(int)target.Definition.UnitFields.Number("role");
                if (e.Kind==BattleEventKind.PetMineArmed)
                {
                    if (armed==0 && tick!=480) diagnosis="First two-star charge missed tick 480.";
                    lastArmedTick=tick; armed++;
                }
                else if (e.Kind==BattleEventKind.PetMineExploded)
                {
                    if (tick-lastArmedTick!=90) diagnosis="Mine did not explode three seconds after arming.";
                    exploded++; lastBoomTick=tick; hp.Clear();
                    foreach (var fighter in battle.Enemies) hp[fighter]=fighter.Health;
                }
                else if (e.Kind!=BattleEventKind.Damage) return;
                float before=target.Health;
                if (e.Kind==BattleEventKind.Damage)
                {
                    if (!hp.TryGetValue(target,out before) || tick!=lastBoomTick || !target.IsEnemy ||
                        e.Amount<=0 || Mathf.Abs((before-target.Health)-e.Amount)>.05f)
                        diagnosis="Companion impact does not match current target HP loss.";
                    if (e.SkillId==51101) primary++;
                    else if (e.SkillId==51102 && role==2) support++;
                    else diagnosis="Unexpected skill or non-tank recipient of support.";
                    hp[target]=target.Health;
                }
                log.Add(FormattableString.Invariant($"{tick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{target.UnitId}\t{target.Slot}\t{role}\t{before:R}\t{e.Amount:R}\t{target.Health:R}"));
            }
            battle.EventRaised+=Observe;
            float old=Time.timeScale;
            try
            {
                Time.timeScale=1.5f;
                float timeout=Time.realtimeSinceStartup+120;
                while (battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<timeout)
                {
                    yield return new WaitForEndOfFrame();
                    CampaignPlayerCheck.Require(diagnosis==null,diagnosis);
                    var marker=GameObject.Find("PetMineMarker");
                    if (!seenMarker && battle.CompanionPart.HasArmedMine && marker &&
                        marker.transform.Find("Icon")?.GetComponent<RawImage>()?.texture &&
                        GameObject.Find("PetCombatClock")?.GetComponent<Text>()?.text.StartsWith("До взрыва",StringComparison.Ordinal)==true)
                    {
                        seenMarker=true; core.Capture(starting ? "pet-mine-02-armed.png" : "pet-mine-03-restarted.png");
                        if (starting) break; // Exit the process with a live, already charged stage ticket.
                    }
                    var blast=GameObject.Find("PetMineBlast")?.GetComponent<RawImage>();
                    if (!seenBurst && primary>0 && !battle.CompanionPart.HasArmedMine && !marker && blast && blast.texture &&
                        Mathf.Abs(blast.uvRect.y-1f/3f)<.001f &&
                        GameObject.Find("PetCombatClock")?.GetComponent<Text>()?.text.StartsWith("До выстрела",StringComparison.Ordinal)==true)
                    {
                        seenBurst=true; core.Capture("pet-mine-04-impact.png");
                    }
                }
                CampaignPlayerCheck.Require(seenMarker && armed>0,"The moving mine target and arming countdown were not shown.");
                if (starting)
                    CampaignPlayerCheck.Require(CampaignProgress.Pending(core.Saved()) && core.Saved().attempt.token==proof.token && exploded==0,
                        "The process did not stop with the first live mine and its original stage ticket.");
                else
                {
                    yield return CampaignPlayerCheck.AwaitButton("Campaign");
                    var after=core.Saved();
                    CampaignPlayerCheck.Require(diagnosis==null && battle.Status==BattleStatus.Victory && seenBurst && exploded>=2 &&
                        primary>=3 && support>0 && after.completedStages.Count(id=>id==CampaignPlayerCheck.MineStage)==1 &&
                        !CampaignProgress.Pending(after) && after.teamExperience==proof.xpBefore+stage.ExperienceReward &&
                        after.pets.activePetId==5110 && after.pets.revision==proof.petRevision,
                        "Incomplete restarted battle: "+diagnosis+" primary="+primary+" tank="+support+" explosions="+exploded);
                    proof.xpAfter=after.teamExperience; proof.goldAfter=after.coins; proof.energyAfter=after.energy;
                    File.WriteAllText(path,JsonUtility.ToJson(proof,true));
                    core.Capture("pet-mine-05-victory.png");
                }
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=old;
                File.WriteAllLines(Path.Combine(core.folder,core.checkMode+"-hits.tsv"),log);
            }
        }
    }

    [Serializable] internal sealed class MineProof
        {
            public string token;
            public int energyAtEntry,energyAfter;
            public long xpBefore,xpAfter,goldAfter,petRevision;
        }
}
#endif
