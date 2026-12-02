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
    public sealed partial class CampaignPlayerCheck
    {
        const int WoundsStage = 122;
        const long WoundsStartingGold = 250000;
        static readonly int[] WoundsParty = { 4, 1, 2, 45, 8 };

        void PrepareRavenWoundsPlayer()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var store = ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(CampaignCatalog.Load(), 100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 95;
                p.coins = WoundsStartingGold;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages = Enumerable.Range(1, WoundsStage - 1).ToList();
                p.heroes = WoundsParty.Select(id => new HeroProgress { unitId = id,
                    level = 95, rank = id == 4 ? 12 : 10, stars = 5 }).ToList();
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(WoundsParty);
            });
        }

        sealed class RavenContact
        {
            public long Tick;
            public int Wave, Cast, Slot, Unit;
            public float Magic, Bonus, BeforeHp, Expected, Damage, AfterHp, HitEnergy, Burn, EndEnergy;
            public bool Critical;

            public string Row(string mode) => FormattableString.Invariant(
                $"{mode}\t{Cast}\t{Tick}\t{Wave}\t{Slot}\t{Unit}\t{Critical}\t{Magic:R}\t{Bonus:R}\t{BeforeHp:R}\t{Expected:R}\t{Damage:R}\t{AfterHp:R}\t{HitEnergy:R}\t{Burn:R}\t{EndEnergy:R}");
        }

        sealed class WoundsObserver
        {
            readonly BattleSession battle;
            readonly BattleFighter raven;
            readonly BattleAbility ultimate;
            readonly bool trained;
            readonly Dictionary<BattleFighter,float> health = new Dictionary<BattleFighter,float>();
            public readonly List<RavenContact> Hits = new List<RavenContact>();
            public readonly List<long> CastTicks = new List<long>();
            public string Failure;

            public WoundsObserver(BattleSession battle, bool trained)
            {
                this.battle = battle;
                this.trained = trained;
                raven = battle.Heroes.Single(h => h.UnitId == 4);
                Require(raven.TryGetAbility(40,out ultimate) &&
                    raven.TryGetAbility(45,out var wounds) == trained && (!trained || wounds.Level == 62),
                    "Unexpected Raven skills at battle entry");
                foreach (var enemy in battle.Enemies) health[enemy]=enemy.Health;
            }

            public void Observe(BattleEvent e)
            {
                if (e.Actor == raven && e.Kind == BattleEventKind.Ultimate && e.SkillId == 40)
                    CastTicks.Add(battle.CurrentTick);
                var target = e.Target;
                if (target == null || !target.IsEnemy) return;
                float before = health.TryGetValue(target,out var prior) ? prior : target.MaxHealth;
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal) health[target] = target.Health;
                if (e.Actor != raven) return;
                if (e.Kind == BattleEventKind.Damage && e.SkillId == 45)
                    Failure = "Wounds emitted a separate damage hit";
                if (e.Kind == BattleEventKind.Damage && e.SkillId == 40)
                {
                    float magic = raven.GetAttribute("MAGIC_STRENGTH");
                    float bonus = trained ? 1415 + magic : 0;
                    float raw = ultimate.Number("base_value") + .8f * magic + bonus;
                    float mitigation = Math.Max(0,target.Resistance-raven.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
                    if (e.IsCritical) raw *= BattleSession.CriticalDamageMultiplier;
                    float expected = Math.Min(before,Mathf.Max(1,Mathf.Round(raw*100/(100+mitigation))));
                    if (Math.Abs(BattleSession.RavenWoundsPower(raven)-bonus)>.02f ||
                        Math.Abs(expected-e.Amount)>.03f || Math.Abs(before-e.Amount-target.Health)>.03f)
                        Failure = $"Wrong ultimate contact at {battle.CurrentTick}: expected {expected} / {e.Amount}, HP {before} → {target.Health}";
                    Hits.Add(new RavenContact { Tick=battle.CurrentTick, Wave=battle.WaveNumber, Cast=CastTicks.Count,
                        Slot=target.Slot, Unit=target.UnitId, Critical=e.IsCritical, Magic=magic, Bonus=bonus,
                        BeforeHp=before, Expected=expected, Damage=e.Amount, AfterHp=target.Health,
                        HitEnergy=target.Energy, EndEnergy=target.Energy });
                }
                if (e.Kind != BattleEventKind.Energy || e.SkillId != 45) return;
                var hit=Hits.LastOrDefault(h=>h.Tick==battle.CurrentTick && h.Wave==battle.WaveNumber && h.Slot==target.Slot);
                if (!trained || hit==null || hit.Burn>0 || hit.AfterHp<=0 || e.Amount>=0 ||
                    Math.Abs(-e.Amount-Math.Min(200,hit.HitEnergy))>.01f ||
                    Math.Abs(hit.HitEnergy+e.Amount-target.Energy)>.01f)
                {
                    Failure = "Energy change did not follow the matching surviving contact at " + battle.CurrentTick;
                    return;
                }
                hit.Burn=-e.Amount;
                hit.EndEnergy=target.Energy;
            }
        }

        static void VerifyWoundsCard(int level)
        {
            string Cell(int i,string key) => GameObject.Find("Parameter"+i).transform.Find(key).GetComponent<Text>().text;
            Require(SkillDetailText("SkillName")=="Энергетические раны" && SkillDetailText("SkillState").Contains(level.ToString()) &&
                SkillDetailText("Opening").Contains("Ранг открытия 12") && SkillDetailText("Description").Contains("Правило порта") &&
                SkillDetailText("Attribute").Contains("Магическая сила × 1") &&
                Cell(0,"Name")=="Добавочный урон ультимейта" && Cell(0,"Base")=="500" && Cell(0,"Step")=="+15" &&
                Cell(0,"AtLevel")==((level-1)*15+500).ToString() && Cell(0,"AtNext")==(level*15+500).ToString() &&
                Cell(1,"AtLevel")=="200" && Cell(2,"AtLevel")=="20","Unexpected Raven wound card at "+level);
        }

        IEnumerator RavenWoundsPlayerScenario()
        {
            bool restore = checkMode=="combat-raven-wounds-restore";
            var campaign=CampaignCatalog.Load();
            Require(campaign.TryGetStage(WoundsStage,out var stage),"Missing test stage");
            var fighters=FighterCatalog.Load();
            Require(fighters.TryGetFighter(4,out var definition),"Raven is missing");
            int slot=Enumerable.Range(0,definition.AssignedSkills.Count).Single(i=>definition.AssignedSkills[i].SkillId==45);
            var skillRules=SkillProgressionRules.Load();
            Require(skillRules.TryGetUpgrade(4,slot,95,12,61,out var quote) && quote.CanIncrease && quote.GoldCost==61500,
                "Unexpected Raven training price");
            yield return AwaitButton("CityHeroes"); Click("CityHeroes");
            yield return AwaitButton("CollectionHero4"); Click("CollectionHero4");
            yield return AwaitButton("InspectSkill45"); Click("InspectSkill45"); yield return null;
            VerifyWoundsCard(restore ? 62 : 61);
            var payout=stage.Waves.Sum(w=>w.Enemies.Sum(e=>e.Money));
            if (restore)
            {
                var restored=Saved();
                Require(restored.completedStages.Contains(WoundsStage) && !CampaignProgress.Pending(restored) &&
                    restored.Hero(4).SkillLevelOverride(45)==62 && restored.coins==WoundsStartingGold-quote.GoldCost+payout &&
                    restored.teamExperience==stage.ExperienceReward,"Training or campaign settlement lost or duplicated after restart");
                yield return new WaitForEndOfFrame(); Capture("raven-wounds-122-restored.png");
                yield break;
            }
            yield return new WaitForEndOfFrame(); Capture("raven-wounds-122-skill.png");
            Click("Back"); yield return null; Click("Back"); yield return AwaitButton("CityBuilding1"); Click("CityBuilding1");
            yield return AwaitButton("WorldChapter"+stage.ChapterId); Click("WorldChapter"+stage.ChapterId);
            yield return AwaitButton("Skills"); Click("Skills"); yield return AwaitButton("SkillHero4"); Click("SkillHero4");
            yield return AwaitButton("Train"+slot);
            var before=Saved(); Click("Train"+slot); yield return null;
            var trainedProfile=Saved();
            Require(trainedProfile.Hero(4).SkillLevelOverride(45)==62 && before.coins-trainedProfile.coins==quote.GoldCost &&
                before.skillPoints-trainedProfile.skillPoints==1,"Training was not paid once");
            Click("Skill"+slot); yield return null; VerifyWoundsCard(62);
            Click("Back"); yield return null; Click("Back"); yield return AwaitButton("Stage"+WoundsStage); Click("Stage"+WoundsStage);
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            yield return ArenaWait(()=>FindFirstObjectByType<CampaignGame>()?.battle!=null,12);
            var fight=FindFirstObjectByType<CampaignGame>().battle;
            var live=new WoundsObserver(fight,true);
            var comparison=new BattleSession(fighters,campaign,stage,trainedProfile.team,h=>trainedProfile.Hero(h).level,
                h=>trainedProfile.Hero(h).equipment,h=>trainedProfile.Hero(h).rank,
                (h,s)=>h==4 && s==45 ? 0 : trainedProfile.Hero(h).SkillLevelOverride(s),h=>trainedProfile.Hero(h).stars);
            var off=new WoundsObserver(comparison,false);
            comparison.EventRaised+=off.Observe;
            fight.EventRaised+=live.Observe;
            bool captured=false;
            float normalSpeed=Time.timeScale;
            try
            {
                Time.timeScale=2;
                float deadline=Time.realtimeSinceStartup+150;
                while (fight.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (ButtonNamed("Ultimate4")) Click("Ultimate4");
                    if (!captured && live.Hits.Any(h=>h.Burn>=199.99f) && FindObjectsByType<Text>(FindObjectsSortMode.None)
                        .Any(t=>t.name=="Amount" && t.text=="−200 эн." && t.color.a>.6f))
                    { Capture("raven-wounds-122-burn.png"); captured=true; }
                    Require(live.Failure==null,live.Failure);
                }
                Require(fight.Status==BattleStatus.Victory && live.CastTicks.Count>0 && live.Hits.Any(h=>h.Burn>0) &&
                    live.Hits.Any(h=>h.AfterHp>0 && h.HitEnergy>0 && h.Burn==0) && captured,
                    $"Raven {fight.Status}: casts {live.CastTicks.Count}, hits {live.Hits.Count}, burns {live.Hits.Count(h=>h.Burn>0)}, captured {captured}");
                long first=live.CastTicks[0];
                while (comparison.CurrentTick<first && comparison.Status==BattleStatus.Running) comparison.Tick(1f/30);
                Require(comparison.CurrentTick==first && comparison.TryUseUltimate(4),"Control could not repeat the actual first cast");
                while (comparison.CurrentTick<first+60 && comparison.Status==BattleStatus.Running) comparison.Tick(1f/30);
                var paired=from hit in live.Hits where hit.Cast==1 && hit.AfterHp>0
                    join reference in off.Hits on (hit.Tick,hit.Slot,hit.Unit) equals (reference.Tick,reference.Slot,reference.Unit)
                    where Math.Abs(reference.BeforeHp-hit.BeforeHp)<.03f && reference.Critical==hit.Critical &&
                        reference.Damage<hit.Damage && reference.AfterHp>hit.AfterHp && reference.Burn==0
                    select hit;
                Require(off.Failure==null && paired.Any(),"Missing same-tick, same-target, same-HP untrained control: "+off.Failure);
                yield return AwaitButton("Campaign");
                var won=Saved();
                Require(!CampaignProgress.Pending(won) && won.completedStages.Contains(WoundsStage) && won.teamExperience==stage.ExperienceReward &&
                    won.coins==trainedProfile.coins+payout && won.Hero(4).SkillLevelOverride(45)==62,
                    "Victory did not preserve training and settle normal stage payouts");
                Capture("raven-wounds-122-victory.png");
                Debug.Log($"RAVEN_WOUNDS_CAMPAIGN hits={live.Hits.Count} burns={live.Hits.Count(h=>h.Burn>0)} matchedControls={paired.Count()} gold={payout} teamXP={stage.ExperienceReward}");
                Click("Campaign"); yield return AwaitButton("WorldMap"); Click("WorldMap");
                yield return AwaitButton("Back"); Click("Back"); yield return AwaitButton("CityHeroes");
            }
            finally
            {
                fight.EventRaised-=live.Observe;
                comparison.EventRaised-=off.Observe;
                Time.timeScale=normalSpeed;
                File.WriteAllLines(Path.Combine(folder,"raven-wounds-122.tsv"),
                    new[]{"mode\tcast\ttick\twave\tslot\ttarget\tcritical\tmagic\tbonus\thp_before\texpected\tdamage\thp_after\tenergy_after_hit\tburn\tenergy_after_burn"}
                    .Concat(live.Hits.Select(h=>h.Row("campaign"))).Concat(off.Hits.Select(h=>h.Row("without45"))));
            }
        }
    }
}
#endif
