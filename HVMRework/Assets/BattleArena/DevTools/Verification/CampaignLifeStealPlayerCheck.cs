#if DEVELOPMENT_BUILD || UNITY_EDITOR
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
    internal sealed class CampaignLifeStealPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignLifeStealPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareLifeStealPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=130;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.LifeStealStage-1).ToList();
                int[] ids={19,68,589,504,4};
                p.heroes=ids.Select(id=>new HeroProgress {unitId=id,level=95,rank=id==68?12:10,stars=5}).ToList();
                p.Hero(19).equipment=new[]{0,351,0,0,0,0};
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(ids);
                var pets=p.PlayerJourneyPetProgress.EnsurePetSystem();
                pets.roster.Add(new PetProgress {id=5168,rank=12,level=130,stars=2,connectionLevel=1});
            });
        }

        internal IEnumerator LifeStealPlayerScenario()
        {
            Debug.Log(CombatLifeStealCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Click("CityBuilding22"); yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5168"); CampaignPlayerCheck.Click("PetRoster5168"); yield return CampaignPlayerCheck.AwaitButton("PetOwners"); CampaignPlayerCheck.Click("PetOwners");
            yield return CampaignPlayerCheck.AwaitButton("PetOwner19"); CampaignPlayerCheck.Click("PetOwner19"); yield return CampaignPlayerCheck.AwaitButton("PetTrainBond");
            long scrolls=core.Saved().pets.powerScrolls;
            CampaignPlayerCheck.Click("PetTrainBond"); yield return null;
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.TryGetPetBond(19,out var trained,out var definition) && trained.id==5168 && trained.connectionLevel==2 &&
                definition.ConnectionStat=="VAMPIREV" && core.Saved().pets.powerScrolls<scrolls,"Mortik's trained owner was not persisted.");
            CampaignPlayerCheck.Click("PetCollectionTab"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero19"); CampaignPlayerCheck.Click("CollectionHero19"); yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var bond=GameObject.Find("PetBond")?.GetComponent<Text>();
            CampaignPlayerCheck.Require(bond && bond.text.Contains("Мортик") && bond.text.Contains("вампиризм +2"),"Missing owner bond on hero sheet");
            core.Capture("lifesteal-stage112-owner.png");
            CampaignPlayerCheck.Click("HeroSheetClose");yield return null;CampaignPlayerCheck.Click("Back");yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            var campaign=CampaignCatalog.Load();CampaignPlayerCheck.Require(campaign.TryGetStage(CampaignPlayerCheck.LifeStealStage,out var stage),"Missing stage 112");
            CampaignPlayerCheck.Click("CityBuilding1");yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId);CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage112");CampaignPlayerCheck.Click("Stage112");yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var lord=battle.Heroes.Single(h=>h.UnitId==19);
            CampaignPlayerCheck.Require(lord.BondPetId==5168 && lord.BondAmount==2 && Math.Abs(lord.GetAttribute("VAMPIREV")-(51+25+2+6.3f+40.3f+32))<.01f,
                "Rank, equipped helmet, Mortik, and three auras did not reach the owner.");
            var skills=FighterCatalog.Load();
            var trace=new List<string>{"tick\twave\tactor\tstruck_slot\tstruck_id\tskill\tlost_hp\tvampirev_p\trating\towner_hp_before\trestored\towner_hp_after"};
            var latest=new Dictionary<BattleFighter,(int skill,int slot,int id,float damage,float coefficient,float rating,float hp)>();
            var ownerNumbers=new HashSet<string>();
            int ownerSteals=0,allSteals=0,changedByBond=0;
            float gained=0;
            bool seen=false;
            string failure=null;
            void Observe(BattleEvent e)
            {
                if(e.Actor==null||e.Actor.IsEnemy||e.Target==null)return;
                if (e.Kind==BattleEventKind.Damage && !e.IsPeriodic && e.Target.IsEnemy && skills.TryGetSkill(e.SkillId,out var skill))
                {
                    latest[e.Actor]=(e.SkillId,e.Target.Slot,e.Target.UnitId,e.Amount,skill.Fields.Number("vampirev_p"),
                        e.Projectile?.LifeStealRating??e.Actor.GetAttribute("VAMPIREV"),e.Actor.Health);
                    return;
                }
                if(!e.IsLifeSteal)return;
                allSteals++;
                if(e.Actor!=e.Target || !latest.TryGetValue(e.Actor,out var hit) || e.SkillId!=hit.skill)
                { failure="Missing preceding damage for "+e.SkillId; return; }
                float HealAt(float rating)
                {
                    float fraction=Mathf.Clamp(rating/(300+rating)*(hit.coefficient/100),0,1);
                    float baseHeal=Mathf.Round(hit.damage*fraction);
                    float adjusted=Mathf.Round(baseHeal*Math.Max(0,1+e.Actor.GetAttribute("HEAL_MOD")));
                    return Math.Min(e.Actor.MaxHealth-hit.hp,adjusted);
                }
                float expected=HealAt(hit.rating);
                if(Math.Abs(expected-e.Amount)>.02f || Math.Abs(e.Actor.Health-hit.hp-e.Amount)>.02f || e.Amount<=0)
                { failure=$"Unexpected real heal {e.Actor.UnitId}/{e.SkillId}: expected {expected}, received {e.Amount}"; return; }
                if(e.Actor==lord)
                {
                    ownerSteals++;gained+=e.Amount;
                    ownerNumbers.Add("+"+e.Amount.ToString("0.##",System.Globalization.CultureInfo.GetCultureInfo("ru-RU"))+" HP");
                    if(Math.Abs(expected-HealAt(hit.rating-2))>=1) changedByBond++;
                }
                trace.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Actor.UnitId}\t{hit.slot}\t{hit.id}\t{e.SkillId}\t{hit.damage:R}\t{hit.coefficient:R}\t{hit.rating:R}\t{hit.hp:R}\t{e.Amount:R}\t{e.Actor.Health:R}"));
            }
            float oldSpeed=Time.timeScale;
            battle.EventRaised+=Observe;
            try
            {
                Time.timeScale=1.5f; float end=Time.realtimeSinceStartup+140;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if(!seen && ownerNumbers.Count>0 && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(t=>t.name=="LifeStealAmount" && t.color.a>.6f && ownerNumbers.Contains(t.text)))
                    { core.Capture("lifesteal-stage112-contact.png");seen=true; }
                    CampaignPlayerCheck.Require(failure==null,failure);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                var saved=core.Saved();
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && saved.completedStages.Count(i=>i==CampaignPlayerCheck.LifeStealStage)==1 &&
                    !CampaignProgress.Pending(saved) && saved.PlayerJourneyPetProgress.GetPet(5168).ownerHeroId==19 && saved.PlayerJourneyPetProgress.GetPet(5168).connectionLevel==2 &&
                    ownerSteals>0 && changedByBond>0 && seen && failure==null,
                    $"Life steal stage 112 {battle.Status}, total {allSteals}, owner {ownerSteals}, changed {changedByBond}, visible {seen}, {failure}");
                core.Capture("lifesteal-stage112-victory.png");
                Debug.Log($"LIFESTEAL_STAGE112 heals={allSteals} owner={ownerSteals} gained={gained} changed_by_bond={changedByBond} saved=1");
            }
            finally
            {
                battle.EventRaised-=Observe;Time.timeScale=oldSpeed;
                File.WriteAllLines(Path.Combine(core.folder,"lifesteal-stage112.tsv"),trace);
            }
        }
    }
}
#endif
