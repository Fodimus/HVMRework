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
    internal sealed class CampaignAlliancePlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignAlliancePlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareAlliancePlayerCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(CampaignCatalog.Load(), 100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 95;
                p.energy = 100;
                p.coins = 500000;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages = Enumerable.Range(1, CampaignPlayerCheck.AllianceStage-1).ToList();
                p.heroes = CampaignPlayerCheck.AllianceTeam.Select(id => new HeroProgress { unitId = id, level = 86, rank = 7, stars = 4 }).ToList();
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(CampaignPlayerCheck.AllianceTeam);
            });
        }

        internal IEnumerator AlliancePlayerScenario()
        {
            Debug.Log(AllianceAuraCheck.Run());
            const string pierceKey = "IGNORE_MAGIC_RESISTANCE";
            const string magicKey = "MAGIC_STRENGTH";
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero35"); CampaignPlayerCheck.Click("CollectionHero35");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var penetrationRow = GameObject.Find("Stat13").transform;
            CampaignPlayerCheck.Require(penetrationRow.Find("Name").GetComponent<Text>().text == "Игнорирование сопротивления магии",
                "Personal penetration on hero sheet");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;
            CampaignPlayerCheck.Click("InspectSkill354"); yield return null;
            string Cell(string key) => GameObject.Find("Parameter0").transform.Find(key).GetComponent<Text>().text;
            CampaignPlayerCheck.Require(Cell("Name") == "Игнорирование сопротивления магии · все союзники" &&
                Cell("AtLevel") == "32,8" && Cell("AtNext") == "33,6", "Lily's unlock and next level");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            CampaignPlayerCheck.Require(CampaignCatalog.Load().TryGetStage(CampaignPlayerCheck.AllianceStage, out var stage), "Stage 112");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter" + stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter" + stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Skills"); CampaignPlayerCheck.Click("Skills");
            yield return CampaignPlayerCheck.AwaitButton("SkillHero35"); CampaignPlayerCheck.Click("SkillHero35"); yield return null;
            var initial = core.Saved();
            var rules = SkillProgressionRules.Load();
            CampaignPlayerCheck.Require(rules.TryGetUpgrade(35,3,86,7,-1,out var quote) && quote.CurrentLevel == 41 && quote.NextLevel == 42,
                "Lily's training quote");
            yield return CampaignPlayerCheck.AwaitButton("Train3"); CampaignPlayerCheck.Click("Train3"); yield return null;
            var trained = core.Saved();
            CampaignPlayerCheck.Require(trained.Hero(35).SkillLevelOverride(354) == 42 && trained.coins == initial.coins - quote.GoldCost &&
                trained.skillPoints == initial.skillPoints - quote.SkillPointCost, "Saved rank-seven skill training");
            CampaignPlayerCheck.Click("Skill3"); yield return null;
            CampaignPlayerCheck.Require(Cell("AtLevel") == "33,6" && Cell("AtNext") == "34,4", "Trained Lily's card");
            yield return new WaitForEndOfFrame(); core.Capture("alliance-lily-skill.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.AllianceStage); CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.AllianceStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(() => global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle != null, 12);
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            foreach (var hero in fight.Heroes)
            {
                float expectedMagic = hero.UnitId == 645 || hero.UnitId == 516 ? 656 : 246;
                CampaignPlayerCheck.Require(Math.Abs(hero.GetAlliedAuraBonus(pierceKey) - 33.6f) < .01f &&
                    Math.Abs(hero.GetAlliedAuraBonus(magicKey) - expectedMagic) < .01f, "Allied auras on " + hero.Name);
            }
            var health = new Dictionary<BattleFighter,float>();
            var launched = new Dictionary<BattleProjectile,(float pierce, float magic)>();
            var labels = new Dictionary<int,(string label, long tick)>();
            var images = new HashSet<int>();
            var counts = new Dictionary<int,int> { {5163,0}, {5472,0} };
            var rows = new List<string> {
                "tick\twave\tcaster\torigin_slot\ttarget_slot\ttarget\tskill\tcritical\tlaunch_tick\tmagic_aura\tpenetration_aura\tpenetration\tresistance\tdamage_without_penetration_aura\tdamage_without_magic_auras\tdamage\thp_before\thp_after"
            };
            void Record(BattleEvent e)
            {
                if (e.Kind == BattleEventKind.ProjectileLaunched && e.SkillId == 5472 && !e.Actor.IsEnemy)
                    launched[e.Projectile] = (e.Actor.GetAlliedAuraBonus(pierceKey),e.Actor.GetAlliedAuraBonus(magicKey));
                if (e.Target == null || !e.Target.IsEnemy ||
                    (e.Kind != BattleEventKind.Damage && e.Kind != BattleEventKind.Heal)) return;
                var target = e.Target;
                float before = health.TryGetValue(target, out float old) ? old : target.MaxHealth;
                health[target] = target.Health;
                if (e.Kind != BattleEventKind.Damage || e.IsPeriodic || e.Actor == null || e.Actor.IsEnemy ||
                    !target.IsAlive || e.Amount <= 0 || !counts.ContainsKey(e.SkillId)) return;
                var actor = e.Actor;
                CampaignPlayerCheck.Require(actor.TryGetAbility(e.SkillId, out var ability), "Resolved spell from actor");
                bool shot = e.SkillId == 5472;
                CampaignPlayerCheck.Require(shot ? e.Projectile != null && launched.ContainsKey(e.Projectile) : e.BeamOrigin != null,
                    "Beam origin and projectile release must be observed");
                float magicAura = shot ? launched[e.Projectile].magic : actor.GetAlliedAuraBonus(magicKey);
                float penetrationAura = shot ? launched[e.Projectile].pierce : actor.GetAlliedAuraBonus(pierceKey);
                if (magicAura <= 0 || penetrationAura <= 0) return;
                float pierce = e.Projectile?.Penetration ?? actor.GetAttribute(pierceKey);
                float coefficient = ability.Number("plus_mul");
                float power = e.Projectile?.Power ?? (ability.Number("base_value") + coefficient * actor.GetAttribute(magicKey));
                float resistance = target.GetAttribute("MAGIC_RESISTANCE");
                float Amount(float raw, float penetration) => Mathf.Max(1, Mathf.Round(raw *
                    (e.IsCritical ? BattleSession.CriticalDamageMultiplier : 1) * 100 / (100 + Mathf.Max(0, resistance - penetration))));
                float full = Amount(power, pierce);
                float withoutPierce = Amount(power, pierce - penetrationAura);
                float withoutMagic = Amount(power - coefficient * magicAura, pierce);
                CampaignPlayerCheck.Require(Math.Abs(full - e.Amount) < .02f && Math.Abs(before - target.Health - e.Amount) < .02f,
                    $"Spell {e.SkillId} on {target.Name}, {full} expected, {e.Amount} actual, {before-target.Health} HP lost");
                if (withoutPierce >= full || withoutMagic >= full) return;
                counts[e.SkillId]++;
                labels[e.SkillId] = ((e.IsCritical ? "Крит! −" : "−") + Mathf.CeilToInt(e.Amount), fight.ArenaBattle.CurrentTick);
                rows.Add(FormattableString.Invariant($"{fight.ArenaBattle.CurrentTick}\t{fight.WaveNumber}\t{actor.UnitId}\t{e.BeamOrigin?.Slot ?? 0}\t{target.Slot}\t{target.UnitId}\t{e.SkillId}\t{e.IsCritical}\t{e.Projectile?.LaunchTick ?? 0}\t{magicAura:R}\t{penetrationAura:R}\t{pierce:R}\t{resistance:R}\t{withoutPierce:R}\t{withoutMagic:R}\t{e.Amount:R}\t{before:R}\t{target.Health:R}"));
            }
            fight.EventRaised += Record;
            float previousSpeed = Time.timeScale;
            try
            {
                Time.timeScale = 1.75f;
                float deadline = Time.realtimeSinceStartup + 150;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    foreach (int id in CampaignPlayerCheck.AllianceTeam) if (CampaignPlayerCheck.ButtonNamed("Ultimate" + id)) CampaignPlayerCheck.Click("Ultimate" + id);
                    if (images.Count == 2 || labels.Count == 0) continue;
                    var floats = global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None);
                    foreach (var entry in labels)
                        if (!images.Contains(entry.Key) && fight.ArenaBattle.CurrentTick - entry.Value.tick < 40 &&
                            floats.Any(t => (t.name == "Amount" || t.name == "CriticalDamage") &&
                                t.color.a > .6f && t.text == entry.Value.label))
                        {
                            images.Add(entry.Key);
                            core.Capture(entry.Key == 5163 ? "alliance-merlin-hit.png" : "alliance-voodoo-hit.png");
                        }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(fight.Status == BattleStatus.Victory && counts.Values.All(n => n > 0) && images.Count == 2 &&
                    core.Saved().completedStages.Contains(CampaignPlayerCheck.AllianceStage) && core.Saved().Hero(35).SkillLevelOverride(354) == 42,
                    $"Alliance stage {fight.Status}, Merlin {counts[5163]}, Voodoo {counts[5472]}, captures {images.Count}");
                Debug.Log($"ALLIANCE_CAMPAIGN_OK training={quote.GoldCost} gold, Merlin={counts[5163]}, Voodoo={counts[5472]}");
            }
            finally
            {
                Time.timeScale = previousSpeed;
                fight.EventRaised -= Record;
                File.WriteAllLines(Path.Combine(core.folder, "alliance-stage112.tsv"), rows);
            }
        }
    }
}
#endif
