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
    internal sealed class CampaignHealingPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHealingPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareHealingPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=76;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.HealingStage-1).ToList();
                p.heroes=CampaignPlayerCheck.HealingTeam.Select(id=>new HeroProgress{unitId=id,level=76,rank=7,stars=3}).ToList();
                p.Hero(45).trainedSkills.Add(new LearnedSkill{skillId=450,level=22});
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(CampaignPlayerCheck.HealingTeam);
            });
        }

        internal IEnumerator HealingPlayerScenario()
        {
            Debug.Log(HealingBonusCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero45"); CampaignPlayerCheck.Click("CollectionHero45");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats");
            yield return CampaignPlayerCheck.AwaitButton("StatsRecovery"); CampaignPlayerCheck.Click("StatsRecovery"); yield return null;
            var panel=GameObject.Find("Attributes").transform;
            string Value(int index)=>panel.Find("ResourceStat"+index+"/After").GetComponent<Text>().text;
            CampaignPlayerCheck.Require(Value(0)=="785" && Value(1)=="457" && Value(5)=="50","Priestess resource stats");
            core.Capture("healing-priestess-stats.png");
            CampaignPlayerCheck.Click("StatsGeneral"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("Attributes").transform.Find("Stat0/Name").GetComponent<Text>().text=="Здоровье","general tab restored");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            CampaignCatalog.Load().TryGetStage(CampaignPlayerCheck.HealingStage,out var stage);
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.HealingStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.HealingStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var actor=battle.Heroes.Single(x=>x.UnitId==45);
            CampaignPlayerCheck.Require(actor.TryGetAbility(450,out var skill) && skill.Level==22 && actor.GetAttribute("HEAL")==80,
                "5454 not added to the Priestess");
            var health=battle.Heroes.ToDictionary(x=>x,x=>x.Health);
            var trace=new List<string>{"tick\twave\thealer\ttarget\tskill\toutgoing_bonus_hp\tincoming_bonus\theal_before_cap\tHP_before\tHP_after\trestored"};
            var labels=new HashSet<string>();
            int pulses=0,uncapped=0;
            string error=null; bool visible=false;
            void Observe(BattleEvent e)
            {
                if (e.Target==null || !health.TryGetValue(e.Target,out float before)) return;
                if(e.Kind==BattleEventKind.Heal || e.Kind==BattleEventKind.Damage) health[e.Target]=e.Target.Health;
                if(e.Kind!=BattleEventKind.Heal || e.Actor!=actor || e.SkillId!=450 || e.Amount<=0) return;
                float outgoing=actor.GetAttribute("HEAL"), incoming=e.Target.GetAttribute("HEAL_MOD");
                float basePower=skill.Number("base_value")+skill.Number("plus_mul")*actor.GetAttribute("MAGIC_STRENGTH");
                float power=Mathf.Round(Mathf.Max(0,basePower+outgoing));
                float adjusted=Mathf.Round(power*Mathf.Max(0,1+incoming));
                if (Mathf.Abs(Math.Min(adjusted,e.Target.MaxHealth-before)-e.Amount)>.02f ||
                    Mathf.Abs(e.Target.Health-before-e.Amount)>.02f) error="Priestess healing and HP do not match";
                pulses++;
                if (e.Target.Health<e.Target.MaxHealth) { uncapped++; labels.Add("+"+Mathf.CeilToInt(e.Amount)); }
                trace.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t45\t{e.Target.UnitId}\t450\t{outgoing:R}\t{incoming:R}\t{adjusted:R}\t{before:R}\t{e.Target.Health:R}\t{e.Amount:R}"));
            }
            float prior=Time.timeScale; battle.EventRaised+=Observe;
            try
            {
                Time.timeScale=3;float end=Time.realtimeSinceStartup+150;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    foreach(int id in CampaignPlayerCheck.HealingTeam) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    if(!visible && global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>t.name=="Amount" && t.color.a>.6f && labels.Contains(t.text)))
                    { core.Capture("healing-priestess-pulse.png"); visible=true; }
                    CampaignPlayerCheck.Require(error==null,error);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.HealingStage) &&
                    pulses>0 && uncapped>0 && visible && error==null,$"Healing stage {battle.Status} pulses={pulses} uncapped={uncapped} visible={visible} {error}");
                Debug.Log($"HEALING_STAGE112 heals={pulses} uncapped={uncapped} saved=true");
            }
            finally
            {
                Time.timeScale=prior; battle.EventRaised-=Observe;
                File.WriteAllLines(Path.Combine(core.folder,"healing-stage112.tsv"),trace);
            }
        }
    }
}
#endif
