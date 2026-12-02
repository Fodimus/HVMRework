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
    internal sealed class CampaignScreamerPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignScreamerPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareScreamerPlayerCheck()
        {
            var catalog=CampaignCatalog.Load();
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=55;
                p.teamExperience=0; p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.heroes=CampaignPlayerCheck.PetCheckHeroes.Select(id=>new HeroProgress{unitId=id,level=35,rank=3,stars=2}).ToList();
                p.SetTeam(CampaignPlayerCheck.PetCheckHeroes); p.introductoryBattleWon=true;
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.ScreamerStage-1).ToList();
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.landingMap=LandingMap.City;
                var ledger=p.PlayerJourneyPetProgress.EnsurePetSystem();
                ledger.roster.Add(new PetProgress{id=5104,level=55,rank=7,stars=2,connectionLevel=1});
                ledger.activePetId=0;
            });
        }

        internal IEnumerator ScreamerPlayerScenario()
        {
            CampaignPlayerCheck.Require(CampaignCatalog.Load().TryGetStage(CampaignPlayerCheck.ScreamerStage,out var stage),"Missing Screamer check stage.");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Click("CityBuilding22");
            yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5104"); CampaignPlayerCheck.Click("PetRoster5104");
            yield return CampaignPlayerCheck.AwaitButton("PetActive"); CampaignPlayerCheck.Click("PetActive"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().pets.activePetId==5104 && core.Saved().PlayerJourneyPetProgress.GetPet(5104).rank==7,"Failed to choose Screamer in the pet collection.");
            core.Capture("pet-screamer-01-selected.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.ScreamerStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.ScreamerStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            var before=core.Saved();
            CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var entry=core.Saved();
            CampaignPlayerCheck.Require(CampaignProgress.Pending(entry) && entry.attempt.stageId==CampaignPlayerCheck.ScreamerStage && before.energy-entry.energy==stage.EnergyCost &&
                battle.CompanionPart.CampaignPetId==5104 && battle.Heroes.Count==5 && battle.Heroes.All(h=>h.UnitId!=5104) &&
                GameObject.Find("PetCombatName")?.GetComponent<Text>()?.text=="Скример","Incorrect entry, pet or combat HUD.");
            float aura=battle.Heroes.Single(h=>h.UnitId==8).GetAlliedAuraBonus("MAGIC_STRENGTH");
            CampaignPlayerCheck.Require(Math.Abs(aura-766.86f)<.01 && battle.Heroes.Single(h=>h.UnitId==2).GetAlliedAuraBonus("MAGIC_STRENGTH")==0,
                "Screamer did not grant the Horde-only aura.");
            int launched=0, impacts=0, direct=0, splash=0, ticks=0;
            var targetsByCast=new Dictionary<long,HashSet<BattleFighter>>();
            string failure=null;
            var log=new List<string>{"tick\twave\tevent\tskill\ttarget\tslot\thp_before\tamount\thp_after"};
            void Observe(BattleEvent e)
            {
                if (e.Actor?.UnitId!=5104 || e.Target==null) return;
                long tick=battle.ArenaBattle.CurrentTick;
                if (e.Kind==BattleEventKind.PetVolleyLaunched)
                {
                    launched++;
                    if (!targetsByCast.TryGetValue(tick,out var volley)) targetsByCast.Add(tick,volley=new HashSet<BattleFighter>());
                    if (!volley.Add(e.Target) || volley.Count>2 || e.Projectile==null) failure="Invalid volley or duplicate target.";
                }
                else if (e.Kind==BattleEventKind.PetVolleyImpact) impacts++;
                else if (e.Kind==BattleEventKind.Damage)
                {
                    if (e.SkillId==51041 && !e.IsPeriodic) direct++;
                    else if (e.SkillId==51042 && !e.IsPeriodic) splash++;
                    else if (e.SkillId==51043 && e.IsPeriodic) ticks++;
                    else failure="Unexpected Screamer damage event.";
                }
                else return;
                float hp=e.Target.Health;
                log.Add(FormattableString.Invariant($"{tick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Target.UnitId}\t{e.Target.Slot}\t{(e.Kind==BattleEventKind.Damage ? hp+e.Amount : hp):R}\t{e.Amount:R}\t{hp:R}"));
            }
            battle.EventRaised+=Observe;
            bool idleFigure=false, attackFigure=false, projectile=false, root=false, fire=false;
            float previousSpeed=Time.timeScale;
            try
            {
                Time.timeScale=1.25f;
                float end=Time.realtimeSinceStartup+130;
                while (battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    CampaignPlayerCheck.Require(failure==null,failure);
                    var figure=GameObject.Find("PetFigure")?.GetComponent<RawImage>();
                    if (figure && figure.texture)
                    {
                        idleFigure |= figure.texture.name=="5104-idle";
                        attackFigure |= figure.texture.name=="5104-atk";
                    }
                    var bomb=GameObject.Find("PetVolleyProjectile")?.GetComponent<RawImage>();
                    if (!projectile && launched>0 && bomb && bomb.texture)
                    {
                        projectile=true; core.Capture("pet-screamer-02-volley.png");
                    }
                    var status=GameObject.Find("PetMovementStatus")?.GetComponent<Text>();
                    if (!root && impacts>0 && status && !string.IsNullOrEmpty(status.text) && battle.Enemies.Any(t=>t.PetRootUntil>battle.ArenaBattle.CurrentTick))
                    {
                        root=true; core.Capture("pet-screamer-03-root.png");
                    }
                    if (!fire && ticks>0 && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.name=="PeriodicAmount" && t.color.a>.4f))
                    {
                        fire=true; core.Capture("pet-screamer-04-fire.png");
                    }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                var saved=core.Saved();
                CampaignPlayerCheck.Require(failure==null && idleFigure && attackFigure && root && projectile && fire && impacts>0 && direct>0 && splash>0 && ticks>0 &&
                    targetsByCast.Values.Any(s=>s.Count==2) && battle.Status==BattleStatus.Victory &&
                    saved.completedStages.Count(i=>i==CampaignPlayerCheck.ScreamerStage)==1 && saved.teamExperience==before.teamExperience+stage.ExperienceReward &&
                    saved.pets.activePetId==5104 && !CampaignProgress.Pending(saved),
                    $"Screamer stage={battle.Status} visual={idleFigure}/{attackFigure}/{projectile}/{root}/{fire} shots={launched}/{impacts} damage={direct}/{splash}/{ticks} {failure}");
                core.Capture("pet-screamer-05-victory.png");
                File.WriteAllText(Path.Combine(core.folder,"pet-screamer-proof.tsv"),
                    "stage\tshots\timpacts\tdirect\tsplash\tfire\thorde_magic\tgold_delta\tteam_xp_delta\tenergy_spent\n"+
                    FormattableString.Invariant($"{CampaignPlayerCheck.ScreamerStage}\t{launched}\t{impacts}\t{direct}\t{splash}\t{ticks}\t{aura:R}\t{saved.coins-before.coins}\t{saved.teamExperience-before.teamExperience}\t{before.energy-entry.energy}\n"));
            }
            finally
            {
                Time.timeScale=previousSpeed; battle.EventRaised-=Observe;
                File.WriteAllLines(Path.Combine(core.folder,"pet-screamer-hits.tsv"),log);
            }
        }
    }
}
#endif
