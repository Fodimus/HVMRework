#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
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
    internal sealed class CampaignCriticalPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCriticalPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareCriticalPlayerCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=95;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.CriticalStage-1).ToList();
                p.heroes=CampaignPlayerCheck.CriticalTeam.Select(id=>new HeroProgress {unitId=id,level=95,rank=10,stars=5}).ToList();
                p.Hero(5).trainedSkills.Add(new LearnedSkill {skillId=50,level=40});
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(CampaignPlayerCheck.CriticalTeam);
            });
        }

        internal IEnumerator CriticalPlayerScenario()
        {
            Debug.Log(CriticalContactCheck.Run());
            Debug.Log(CombatCriticalStatsCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero5"); CampaignPlayerCheck.Click("CollectionHero5");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var sheet=GameObject.Find("Attributes").transform;
            string OwnStat(int index)
            {
                var row=sheet.Find("Stat"+index);
                var value=row.Find("Before")??row.Find("After");
                return value.GetComponent<Text>().text;
            }
            var ru=CultureInfo.GetCultureInfo("ru-RU");
            CampaignPlayerCheck.Require(sheet.Find("Stat10/Name").GetComponent<Text>().text=="Рейтинг физического крита" &&
                sheet.Find("Stat11/Name").GetComponent<Text>().text=="Рейтинг магического крита","Missing critical stat labels.");
            float ownPhysical=float.Parse(OwnStat(10),ru),ownMagic=float.Parse(OwnStat(11),ru);
            CampaignPlayerCheck.Require(Math.Abs(ownPhysical-687.2f)<.02f && ownMagic==10,"Unexpected source stats on Siren's 5-star sheet.");
            core.Capture("critical-stage112-stats.png");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityBuilding1");
            var campaign=CampaignCatalog.Load(); CampaignPlayerCheck.Require(campaign.TryGetStage(CampaignPlayerCheck.CriticalStage,out var stage),"Missing stage 112.");
            CampaignPlayerCheck.Click("CityBuilding1"); yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.CriticalStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.CriticalStage); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            var start=core.Saved(); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var siren=battle.Heroes.Single(f=>f.UnitId==5);
            CampaignPlayerCheck.Require(Math.Abs(siren.GetAttribute("PHYSICAL_CRIT")-ownPhysical-601)<.02f &&
                Math.Abs(siren.GetAttribute("MAGICAL_CRIT")-ownMagic-1377)<.02f,"Roster critical bonuses failed to reach Siren.");
            CampaignPlayerCheck.Require(siren.TryGetAbility(50,out var storm) && storm.Level==40 && storm.Number("crit")==50 &&
                storm.Skill.Fields.Text("plus_attr")=="PHYSICAL_DAMAGE" && storm.Number("damage_type")==2,"Wrong storm definition.");

            var catalog=FighterCatalog.Load(); var previousHp=new Dictionary<BattleFighter,float>();
            var goldNumbers=new HashSet<int>();
            var trace=new List<string>{"tick\twave\tactor\ttarget\ttarget_slot\tskill\tdamage_type\trating\tcoefficient\tcritical\tamount\thp_before\thp_after"};
            int basic=0,basicCrit=0,storms=0,stormCrit=0;
            string invalid=null; bool seenGold=false;
            void Observe(BattleEvent e)
            {
                var target=e.Target;
                if(target==null || (e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Heal)) return;
                float before=previousHp.TryGetValue(target,out float old)?old:target.MaxHealth;
                previousHp[target]=target.Health;
                if(e.Kind!=BattleEventKind.Damage || e.Actor==null || e.Actor.IsEnemy || !target.IsEnemy ||
                    !catalog.TryGetSkill(e.SkillId,out var skill) || e.IsPeriodic || e.Amount<=0) return;
                int type=(int)skill.Fields.Number("damage_type");
                if(type!=1 && type!=2)return;
                float rating=e.Projectile?.CriticalRating??e.Actor.GetAttribute(type==1?"PHYSICAL_CRIT":"MAGICAL_CRIT");
                if(type==1 && e.SkillId==e.Actor.Definition.BasicSkillId)
                {
                    if(e.IsCritical) basicCrit++; else basic++;
                }
                if(e.Actor==siren && e.SkillId==50)
                {
                    storms++;
                    if(e.IsCritical) { stormCrit++; goldNumbers.Add(Mathf.CeilToInt(e.Amount)); }
                    float raw=(storm.Number("base_value")+storm.Number("plus_mul")*siren.GetAttribute("PHYSICAL_DAMAGE"))*
                        (e.IsCritical?BattleSession.CriticalDamageMultiplier:1);
                    float defense=Math.Max(0,target.GetAttribute("MAGIC_RESISTANCE")-siren.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
                    float expected=Math.Min(before,Math.Max(1,Mathf.Round(raw*100/(100+defense))));
                    if(Math.Abs(expected-e.Amount)>.02f || Math.Abs(before-e.Amount-target.Health)>.02f)
                        invalid=$"Storm at {battle.ArenaBattle.CurrentTick}: expected {expected}, event {e.Amount}, HP {before}->{target.Health}";
                }
                trace.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Actor.UnitId}\t{target.UnitId}\t{target.Slot}\t{e.SkillId}\t{type}\t{rating:R}\t{skill.Fields.Number("crit"):R}\t{e.IsCritical}\t{e.Amount:R}\t{before:R}\t{target.Health:R}"));
            }
            float oldSpeed=Time.timeScale;
            battle.EventRaised+=Observe;
            try
            {
                Time.timeScale=1.5f;
                float end=Time.realtimeSinceStartup+125;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if(CampaignPlayerCheck.ButtonNamed("Ultimate5")) CampaignPlayerCheck.Click("Ultimate5");
                    if(!seenGold && goldNumbers.Count!=0)
                    {
                        foreach(var t in global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None))
                        {
                            if(t.name!="CriticalDamage" || t.color.a<.6f || !t.text.StartsWith("Крит! −",StringComparison.Ordinal) ||
                                !int.TryParse(t.text.Substring(7),out int amount) || !goldNumbers.Contains(amount)) continue;
                            var rgb=(Color32)t.color;
                            if(rgb.r!=252 || rgb.g!=211 || rgb.b!=126) continue;
                            core.Capture("critical-stage112-storm.png"); seenGold=true; break;
                        }
                    }
                    CampaignPlayerCheck.Require(invalid==null,invalid);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                var saved=core.Saved();
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && saved.completedStages.Count(id=>id==CampaignPlayerCheck.CriticalStage)==1 &&
                    !CampaignProgress.Pending(saved) && saved.energy<start.energy &&
                    basic>0 && basicCrit>0 && stormCrit>0 && storms>stormCrit && seenGold && invalid==null,
                    $"Stage112 {battle.Status}, physical basic {basic}/{basicCrit}, storm {stormCrit}/{storms}, UI {seenGold}, {invalid}");
                core.Capture("critical-stage112-victory.png");
                Debug.Log($"CRITICAL_STAGE112 physical_basic_normal={basic} physical_basic_critical={basicCrit} storm_contacts={storms} storm_critical={stormCrit} hero_sheet={ownPhysical}/{ownMagic}");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=oldSpeed;
                File.WriteAllLines(Path.Combine(core.folder,"critical-stage112.tsv"),trace);
            }
        }
    }
}
#endif
