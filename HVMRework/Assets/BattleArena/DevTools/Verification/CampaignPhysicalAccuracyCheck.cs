#if DEVELOPMENT_BUILD || UNITY_EDITOR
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
    internal sealed class CampaignPhysicalAccuracyCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPhysicalAccuracyCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareAccuracyPlayerCheck()
        {
            core.CampaignPetOctopusCheck.PreparePetOctopusCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException()).Change(p=>{
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=64;
                var arrow=p.Hero(2); arrow.rank=7; arrow.level=64; arrow.equipment=new[]{0,0,306,0,0,0};
                var pet=p.PlayerJourneyPetProgress.GetPet(5105); pet.rank=7; pet.level=55; pet.skillLevels=new[]{2,2,21,41,1};
            });
        }

        internal IEnumerator AccuracyPlayerScenario()
        {
            Debug.Log(PhysicalAccuracyCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero2"); CampaignPlayerCheck.Click("CollectionHero2");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var sheet=GameObject.Find("Attributes").transform;
            CampaignPlayerCheck.Require(sheet.Find("Stat8/Name").GetComponent<Text>().text=="Меткость" &&
                sheet.Find("Stat9/Name").GetComponent<Text>().text=="Уклонение" &&
                sheet.Find("Stat9/After").GetComponent<Text>().text=="25","Missing equipped dodge rating on Arrow's sheet.");
            core.Capture("accuracy-arrow-stats.png");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding22");
            CampaignPlayerCheck.Click("CityBuilding22"); yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5105"); CampaignPlayerCheck.Click("PetRoster5105"); yield return CampaignPlayerCheck.AwaitButton("PetActive"); CampaignPlayerCheck.Click("PetActive");
            yield return null; CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            var campaign=CampaignCatalog.Load(); CampaignPlayerCheck.Require(campaign.TryGetStage(55,out var stage),"Missing stage 55.");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var fight=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(fight.CompanionPart.CampaignPetId==5105 && fight.Heroes.Single(f=>f.UnitId==2).GetAttribute("DODGE")==25,
                "Dodge gear or selected Octopus did not reach the campaign.");
            var catalog=FighterCatalog.Load();
            var prior=fight.Heroes.ToDictionary(f=>f,f=>f.Health);
            var contacts=new List<string>{"tick\twave\tevent\tattacker\tdefender\tskill\thit\tdodge\tmiss_chance\tHP_before\tHP_after"};
            int misses=0,hits=0; bool invalid=false,seen=false;
            void Observe(BattleEvent e)
            {
                if (e.Target==null || !prior.TryGetValue(e.Target,out float before)) return;
                if (e.Kind==BattleEventKind.Damage || e.Kind==BattleEventKind.Heal) prior[e.Target]=e.Target.Health;
                if (e.Actor==null || !e.Actor.IsEnemy || e.IsPeriodic || (e.Kind!=BattleEventKind.Miss && e.Kind!=BattleEventKind.Damage)
                    || !catalog.TryGetSkill(e.SkillId,out var skill) || !skill.Fields.TryGetNumber("damage_type",out var type) || type!=1) return;
                float hit=e.Projectile?.HitRating??e.Actor.GetAttribute("HIT"),dodge=e.Target.GetAttribute("DODGE");
                float chance=global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(hit,dodge);
                if (e.Kind==BattleEventKind.Miss)
                {
                    misses++;
                    if (chance<=0 || hit>=0 || e.Amount!=0 || Math.Abs(before-e.Target.Health)>.01f) invalid=true;
                }
                else if (e.Amount>0) hits++;
                contacts.Add(FormattableString.Invariant($"{fight.ArenaBattle.CurrentTick}\t{fight.WaveNumber}\t{e.Kind}\t{e.Actor.UnitId}\t{e.Target.UnitId}\t{e.SkillId}\t{hit:R}\t{dodge:R}\t{chance:R}\t{before:R}\t{e.Target.Health:R}"));
            }
            fight.EventRaised+=Observe;
            float old=Time.timeScale;
            try
            {
                Time.timeScale=1.5f; float end=Time.realtimeSinceStartup+100;
                while (fight.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if (!seen && misses>0 && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(t=>t.name=="PhysicalMiss" && t.text=="Промах" && t.color.a>.6f))
                    { core.Capture("accuracy-physical-miss.png"); seen=true; }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(fight.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(55) && hits>0 && misses>0 && seen && !invalid,
                    $"Accuracy campaign: hits={hits} misses={misses} label={seen} invalid={invalid}");
                Debug.Log($"ACCURACY_STAGE55 physical hits={hits} misses={misses}, three waves and victory saved");
            }
            finally
            {
                Time.timeScale=old; fight.EventRaised-=Observe;
                File.WriteAllLines(Path.Combine(core.folder,"accuracy-stage55.tsv"),contacts);
            }
        }
    }
}
#endif
