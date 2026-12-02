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
    public sealed partial class CampaignPlayerCheck
    {
        const int BypassStage = 145, Ranger = 649, RapidFire = 6490, BypassUpgrade = 6495;
        static readonly int[] BypassParty = { 1, Ranger, 45, 4, 2 };

        void PrepareUltimateBypass(int caster = Ranger)
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetStage(BypassStage, out var stage), "Missing Ranger encounter");
            ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(campaign, 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.introductoryBattleWon = true;
                p.teamLevel = p.teamRewardClaimedThrough = p.teamRewardEarnedThrough = 120;
                p.coins = InjuryStartingCoins;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.landingMap = LandingMap.Chapter;
                p.mapChapter = stage.ChapterId;
                p.mapDifficulty = 1;
                p.completedStages = Enumerable.Range(1, BypassStage - 1).ToList();
                var team = BypassParty.Select(id => id == Ranger ? caster : id).ToArray();
                p.heroes = team.Select(id => new HeroProgress { unitId = id, level = id == caster ? 85 : 120,
                    rank = id == Ranger ? 12 : id == 697 ? 11 : 15, stars = id == caster ? 3 : 6 }).ToList();
                if (caster == Ranger) p.Hero(Ranger).trainedSkills.Add(new LearnedSkill { skillId = BypassUpgrade, level = 61 });
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(team);
            });
        }

        static void CheckBypassReward(PlayerJourney p, CampaignStage stage)
        {
            long payout = stage.Waves.Sum(w => w.Enemies.Sum(e => e.Money));
            Require(p.completedStages.Contains(BypassStage) && p.BestStageStars(BypassStage) > 0 &&
                !CampaignProgress.Pending(p) && p.teamExperience == stage.ExperienceReward &&
                p.coins == InjuryStartingCoins + payout && p.Hero(Ranger).SkillLevelOverride(BypassUpgrade) == 61,
                "Ranger training, stage result or reward was lost or duplicated");
        }

        IEnumerator UltimateBypassRestoreScenario()
        {
            yield return AwaitButton("Stage" + BypassStage);
            Require(CampaignCatalog.Load().TryGetStage(BypassStage, out var stage), "Missing restored stage");
            CheckBypassReward(Saved(), stage);
        }

        IEnumerator EnchantressVolleyScenario()
        {
            yield return AwaitButton("Stage" + BypassStage); Click("Stage" + BypassStage);
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            var fight = FindFirstObjectByType<CampaignGame>().battle;
            var shots = new List<(int cast,int index,long tick,long start,bool critical,int target,float amount)>();
            int series = 0;
            long start = 0;
            void Observe(BattleEvent e)
            {
                if (e.Actor?.UnitId != 697 || e.SkillId != BattleSession.EnchantressVolley) return;
                if (e.Kind == BattleEventKind.Ultimate) { series++; start = fight.CurrentTick; }
                if (e.Kind == BattleEventKind.Damage && e.Amount > 0)
                    shots.Add((series,e.VolleyShotNumber,fight.CurrentTick,start,e.IsCritical,e.Target.UnitId,e.Amount));
            }
            fight.EventRaised += Observe;
            float speed = Time.timeScale;
            bool captured = false;
            try
            {
                Time.timeScale = 2;
                float deadline = Time.realtimeSinceStartup + 180;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (ButtonNamed("Ultimate697")) Click("Ultimate697");
                    if (!captured && shots.Any(h=>h.index == 2 && h.critical && fight.CurrentTick-h.tick < 12))
                    { Capture("volley-145-second-shot.png"); captured = true; }
                }
                int[] offsets = {33,43,53,63,73};
                Require(captured && shots.All(h=>h.index >= 1 && h.index <= 5 && h.tick-h.start == offsets[h.index-1] &&
                            (h.index % 2 != 0 || h.critical)) &&
                        shots.GroupBy(h=>h.cast).Any(s=>s.Select(h=>h.index).SequenceEqual(new[]{1,2,3,4,5})) &&
                        shots.Any(h=>h.index%2 == 1 && !h.critical), "Expected a full five-shot series with alternating forced criticals");
                Require(fight.Status == BattleStatus.Victory, "Enchantress campaign fight finished as " + fight.Status);
                yield return AwaitButton("Campaign");
            }
            finally
            {
                Time.timeScale = speed;
                fight.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(folder,"volley-145.tsv"),new[]{"cast\tshot\tcast_tick\timpact_tick\ttarget\tcritical\thp_lost"}
                    .Concat(shots.Select(h=>FormattableString.Invariant($"{h.cast}\t{h.index}\t{h.start}\t{h.tick}\t{h.target}\t{h.critical}\t{h.amount:R}"))));
            }
        }

        IEnumerator UltimateBypassScenario()
        {
            var profile = Saved();
            var campaign = CampaignCatalog.Load();
            Require(campaign.TryGetStage(BypassStage, out var stage) && profile.team.SequenceEqual(BypassParty) &&
                !profile.completedStages.Contains(BypassStage), "Expected a fresh stage 145 Ranger fixture");
            yield return AwaitButton("Stage" + BypassStage); Click("Stage" + BypassStage);
            yield return AwaitButton("StartBattle"); Click("StartBattle");
            var fight = FindFirstObjectByType<CampaignGame>().battle;
            var health = new Dictionary<BattleFighter, float>();
            var absorbed = new Dictionary<BattleFighter, (long tick, float amount)>();
            var rows = new List<string> {
                "case\ttick\twave\ttarget\tslot\tcritical\tdefense\tparent_raw\tordinary_bonus\tbypass_bonus\thp_before\thp_lost\thp_after" };
            long cast = -1, firstHit = -1;
            var firstTargets = new Dictionary<int,(int unit, bool critical, float before, float baseline)>();
            var visible = new Dictionary<string, long>();
            string observedError = null;
            int contacts = 0;
            void Observe(BattleEvent e)
            {
                if (e.Actor?.UnitId == Ranger && e.SkillId == RapidFire && e.Kind == BattleEventKind.Ultimate && cast < 0)
                    cast = fight.CurrentTick;
                if (e.Kind == BattleEventKind.Absorb && e.Actor?.UnitId == Ranger && e.SkillId == RapidFire && e.Target != null)
                    absorbed[e.Target] = (fight.CurrentTick, e.Amount);
                if (e.Target == null || !e.Target.IsEnemy ||
                    (e.Kind != BattleEventKind.Damage && e.Kind != BattleEventKind.Heal)) return;
                var t = e.Target;
                float before = health.TryGetValue(t,out var prior) ? prior : t.MaxHealth;
                health[t] = t.Health;
                if (e.Kind != BattleEventKind.Damage || e.SkillId != RapidFire || e.Actor?.UnitId != Ranger) return;
                var detail = e.UltimateModifier;
                if (detail == null || !e.Actor.TryGetAbility(RapidFire,out var manual))
                { observedError = "Missing Ranger damage components"; return; }
                float parent = 10 + (manual.Level - 1) * 25 + e.Actor.GetAttribute("PHYSICAL_DAMAGE");
                float defense = Mathf.Max(0, t.GetAttribute("PHYSICAL_ARMOR") - e.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
                float mitigation = 100f / (100 + defense), crit = e.IsCritical ? 1.5f : 1;
                float ordinary = (parent + 21010) * crit * mitigation;
                float bypass = 18100 * crit;
                float shieldLoss = absorbed.TryGetValue(t, out var absorbedAt) && absorbedAt.tick == fight.CurrentTick ? absorbedAt.amount : 0;
                absorbed.Remove(t);
                float expected = Mathf.Min(before, Mathf.Max(0, Mathf.Round(ordinary + bypass) - shieldLoss));
                if (detail.ModifierSkillId != BypassUpgrade || !detail.BypassEligible || detail.OrdinaryBonus != 21010 ||
                    detail.BypassBonus != 18100 || Mathf.Abs(parent-detail.ParentPower) > .1f ||
                    Mathf.Abs(ordinary-detail.OrdinaryAfterDefense) > .1f || Mathf.Abs(bypass-detail.BypassAfterDefense) > .1f ||
                    Mathf.Abs(before-t.Health-e.Amount) > .1f || Mathf.Abs(expected-e.Amount) > .1f)
                    observedError = "Incorrect split at tick " + fight.CurrentTick + " HP " + before + " loss " + e.Amount + " expected " + expected;
                if (firstHit < 0) firstHit = fight.CurrentTick;
                if (fight.CurrentTick == firstHit)
                    firstTargets[t.Slot] = (t.UnitId, e.IsCritical, before, Mathf.Min(before, Mathf.Round(parent*crit*mitigation)));
                contacts++;
                visible[(e.IsCritical ? "Крит! −" : "−") + Mathf.CeilToInt(e.Amount)] = fight.CurrentTick;
                rows.Add(FormattableString.Invariant($"trained\t{fight.CurrentTick}\t{fight.WaveNumber}\t{t.UnitId}\t{t.Slot}\t{e.IsCritical}\t{defense:R}\t{parent:R}\t21010\t18100\t{before:R}\t{e.Amount:R}\t{t.Health:R}"));
            }
            fight.EventRaised += Observe;
            bool captured = false;
            float speed = Time.timeScale;
            try
            {
                float deadline = Time.realtimeSinceStartup + 180;
                Time.timeScale = 1.4f;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if (ButtonNamed("Ultimate" + Ranger)) Click("Ultimate" + Ranger);
                    if (!captured && visible.Count > 0 && FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t =>
                        (t.name == "Amount" || t.name == "CriticalDamage") && t.isActiveAndEnabled && t.color.a > .5f &&
                        visible.TryGetValue(t.text,out var tick) && fight.CurrentTick - tick < 22))
                    { Capture("bypass-145-contact.png"); captured = true; Time.timeScale = 2; }
                }
                Require(observedError == null, observedError);
                Require(fight.Status == BattleStatus.Victory && captured && cast > 0 && firstTargets.Count >= 2 && contacts >= 3,
                    $"Ranger stage result {fight.Status}, cast {cast}, first contacts {firstTargets.Count}, all contacts {contacts}, captured {captured}");
                var off = new BattleSession(FighterCatalog.Load(), campaign, stage, profile.team, id=>profile.Hero(id).level,
                    id=>profile.Hero(id).equipment, id=>profile.Hero(id).rank,
                    (id,sid)=>sid == BypassUpgrade ? 0 : profile.Hero(id).SkillLevelOverride(sid), id=>profile.Hero(id).stars);
                var paired = new HashSet<int>();
                off.EventRaised += e =>
                {
                    if (off.CurrentTick != firstHit || e.Kind != BattleEventKind.Damage || e.SkillId != RapidFire || e.Actor?.UnitId != Ranger) return;
                    var t = e.Target;
                    Require(firstTargets.TryGetValue(t.Slot,out var a) && a.unit == t.UnitId && a.critical == e.IsCritical &&
                        a.baseline == e.Amount && Mathf.Abs(a.before - (t.Health + e.Amount)) < .1f && e.UltimateModifier == null,
                        "Untrained contact disagrees with control at slot " + t.Slot);
                    paired.Add(t.Slot);
                    rows.Add(FormattableString.Invariant($"untrained\t{off.CurrentTick}\t{off.WaveNumber}\t{t.UnitId}\t{t.Slot}\t{e.IsCritical}\t\t\t0\t0\t{a.before:R}\t{e.Amount:R}\t{t.Health:R}"));
                };
                while (off.CurrentTick < cast && off.Status == BattleStatus.Running) off.Tick(1f/30);
                Require(off.TryUseUltimate(Ranger), "Untrained control failed to repeat the manual cast");
                while (off.CurrentTick < firstHit && off.Status == BattleStatus.Running) off.Tick(1f/30);
                Require(paired.SetEquals(firstTargets.Keys), "Missing untrained target at first impact");
                yield return AwaitButton("Campaign"); CheckBypassReward(Saved(), stage); Capture("bypass-145-victory.png");
            }
            finally
            {
                Time.timeScale = speed;
                fight.EventRaised -= Observe;
                File.WriteAllLines(Path.Combine(folder,"bypass-145.tsv"),rows);
            }
        }
    }
}
#endif
