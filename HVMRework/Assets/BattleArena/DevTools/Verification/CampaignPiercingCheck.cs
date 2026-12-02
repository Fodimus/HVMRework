#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignPiercingCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPiercingCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PreparePiercingCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            if (!catalog.TryGetStage(CampaignPlayerCheck.PiercingStage,out var stage)) throw new InvalidOperationException("Missing stage 109.");
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=95;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.introductoryBattleWon=true; p.landingMap=LandingMap.Chapter;
                p.mapChapter=stage.ChapterId; p.mapDifficulty=1;
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.PiercingStage-1).ToList();
                p.heroes=CampaignPlayerCheck.PiercingParty.Select(id=>new HeroProgress {unitId=id,level=90,rank=7,stars=5}).ToList();
                p.SetTeam(CampaignPlayerCheck.PiercingParty);
            });
            var progress=ProfileStores.OpenProgress(catalog,core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            progress.HeroRecruitment.PurchaseHero(4,0);
        }

        internal IEnumerator PiercingScenario()
        {
            CombatPiercingCheck.Run();
            var catalog=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetStage(CampaignPlayerCheck.PiercingStage,out var stage),"Missing piercing campaign stage.");
            CampaignPlayerCheck.Require(core.Saved().Hero(4)!=null && core.Saved().claimedCampaignQuests.Contains(40001),"Raven introduction unfinished.");
            yield return core.CampaignDungeonCheck.DungeonPress("Stage"+CampaignPlayerCheck.PiercingStage);
            yield return core.CampaignDungeonCheck.DungeonPress("StartBattle");
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(battle!=null && battle.Heroes.Select(h=>h.UnitId).SequenceEqual(CampaignPlayerCheck.PiercingParty),"Unexpected piercing test party.");
            var shots=new Dictionary<BattleProjectile,PiercingFlightRecord>();
            var visible=new HashSet<int>();
            var launchArt=new HashSet<int>();
            var contacts=new HashSet<int>();
            var rows=new List<string>{"tick\twave\tskill\tevent\tlaunch_tick\ttarget\tslot\tx\ty\taim_displacement\thealth_before\tamount\thealth_after\tcast_sheet"};
            bool movingAim=false, multipleContacts=false;
            string failure=null;

            void Observe(BattleEvent e)
            {
                var shot=e.Projectile;
                if (shot==null || e.Actor.IsEnemy || !shot.BattleSessionPiercing.IsPiercing) return;
                if (e.Kind!=BattleEventKind.ProjectileLaunched && e.Kind!=BattleEventKind.Damage) return;
                string sheet="";
                if (e.Kind==BattleEventKind.ProjectileLaunched)
                {
                    shots.Add(shot,new PiercingFlightRecord {InitialAim=new Vector2(e.Target.PositionX,e.Target.PositionY)});
                    int index=Array.IndexOf(CampaignPlayerCheck.PiercingParty,e.Actor.UnitId);
                    var figure=GameObject.Find("Ally"+index)?.transform.Find("Actor/AnimatedFigure")?.GetComponent<RawImage>();
                    if(figure && figure.isActiveAndEnabled && figure.texture)
                    {
                        sheet=figure.texture.name;
                        if(sheet==shot.SkillId.ToString()) launchArt.Add(shot.SkillId);
                    }
                }
                if (!shots.TryGetValue(shot,out var record)) { failure="Damage without observed release."; return; }
                float drift=Vector2.Distance(record.InitialAim,new Vector2(shot.Target.PositionX,shot.Target.PositionY));
                float after=e.Target.Health, before=after;
                if(e.Kind==BattleEventKind.Damage)
                {
                    if (battle.ArenaBattle.CurrentTick<=shot.LaunchTick || !record.Contacts.Add(e.Target) ||
                        e.Target.CombatEnemySide==shot.Actor.CombatEnemySide || e.Amount<=0)
                        failure="Invalid or duplicate piercing contact.";
                    before+=e.Amount; contacts.Add(shot.SkillId);
                    multipleContacts|=record.Contacts.Count>=2;
                    movingAim|=drift>.1f;
                }
                rows.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{shot.SkillId}\t{e.Kind}\t{shot.LaunchTick}\t{e.Target.UnitId}\t{e.Target.Slot}\t{shot.X:R}\t{shot.Y:R}\t{drift:R}\t{before:R}\t{e.Amount:R}\t{after:R}\t{sheet}"));
            }

            battle.EventRaised+=Observe;
            float speed=Time.timeScale;
            try
            {
                Time.timeScale=1;
                float deadline=Time.realtimeSinceStartup+150;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    foreach(var shot in battle.ProjectilesPartComponent.Projectiles)
                    {
                        if(shot.Actor.IsEnemy || !shot.BattleSessionPiercing.IsPiercing ||
                            visible.Contains(shot.SkillId) || !shots.TryGetValue(shot,out var record)) continue;
                        string asset="Projectile"+shot.SkillId;
                        var sprite=GameObject.Find(asset)?.GetComponent<RawImage>();
                        if(!sprite || !sprite.isActiveAndEnabled || !sprite.texture || sprite.texture.name!=asset ||
                            sprite.uvRect.width!=.25f || sprite.uvRect.height!=(shot.SkillId==5612 ? 0.125f : 0.25f)) continue;
                        var center=sprite.rectTransform.anchoredPosition;
                        if(!record.FirstRendered.HasValue) { record.FirstRendered=center; continue; }
                        if(shot.AgeTicks<(shot.SkillId==5612?20:2) || Vector2.Distance(center,record.FirstRendered.Value)<4) continue;
                        core.Capture("piercing-"+shot.SkillId+"-stage109.png");
                        visible.Add(shot.SkillId);
                        Debug.Log($"PIERCING_VISIBLE skill={shot.SkillId} wave={battle.WaveNumber} tick={battle.ArenaBattle.CurrentTick} sheet={sprite.texture.name} center={center}");
                    }
                    if(visible.Count==3 && launchArt.Count==3) Time.timeScale=3;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=speed;
                File.WriteAllLines(Path.Combine(core.folder,"piercing-stage109.tsv"),rows);
            }
            CampaignPlayerCheck.Require(failure==null && visible.Count==3 && launchArt.Count==3 && contacts.Count==3 && multipleContacts && movingAim &&
                battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.PiercingStage),
                $"Piercing campaign {battle.Status}, art {string.Join(",",visible)}, release sheets {string.Join(",",launchArt)}, skills {string.Join(",",contacts)}, multiple {multipleContacts}, moving aim {movingAim}. {failure}");
        }
    }

    internal 
        sealed class PiercingFlightRecord
        {
            public Vector2 InitialAim;
            public Vector2? FirstRendered;
            public readonly HashSet<BattleFighter> Contacts=new HashSet<BattleFighter>();
        }
}
#endif
