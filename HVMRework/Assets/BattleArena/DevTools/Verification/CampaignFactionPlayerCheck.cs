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
    internal sealed class CampaignFactionPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignFactionPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareFactionPlayerCheck()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            var store = ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(CampaignCatalog.Load(), 100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p =>
            {
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 96;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages = Enumerable.Range(1, CampaignPlayerCheck.FactionStage - 1).ToList();
                p.heroes = CampaignPlayerCheck.FactionTeam.Select(id => new HeroProgress
                    { unitId = id, level = 92, rank = id == 56 ? 12 : 8, stars = 4 }).ToList();
                if (!p.claimedCampaignQuests.Contains(40001)) p.claimedCampaignQuests.Add(40001);
                p.SetTeam(CampaignPlayerCheck.FactionTeam);
            });
        }

        internal IEnumerator FactionPlayerScenario()
        {
            Debug.Log(FactionAuraCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero56"); CampaignPlayerCheck.Click("CollectionHero56");
            yield return CampaignPlayerCheck.AwaitButton("InspectSkill565");
            CampaignPlayerCheck.Require(GameObject.Find("HeroTags").GetComponent<Text>().text == "Роботы", "Champion faction in collection");
            CampaignPlayerCheck.Click("InspectSkill565"); yield return null;
            string Cell(int index, string key) => GameObject.Find("Parameter" + index).transform.Find(key).GetComponent<Text>().text;
            CampaignPlayerCheck.Require(Cell(0,"Name") == "Броня · Роботы" && Cell(1,"Name") == "Броня · остальные" &&
                Cell(0,"AtLevel") == "170" && Cell(1,"AtLevel") == "73" &&
                Cell(0,"AtNext") == "172,8" && Cell(1,"AtNext") == "74,2", "Champion skill levels 61 and 62");
            yield return new WaitForEndOfFrame();
            core.Capture("faction-champion-skill.png");
            CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            var catalog = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(catalog.TryGetStage(CampaignPlayerCheck.FactionStage, out var stage), "Stage 112 exists");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter" + stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter" + stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage" + CampaignPlayerCheck.FactionStage); CampaignPlayerCheck.Click("Stage" + CampaignPlayerCheck.FactionStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(() => global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle != null, 12);
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            var champion = fight.Heroes.Single(h => h.UnitId == 56);
            const string armorStat = "PHYSICAL_ARMOR";
            foreach (var hero in fight.Heroes)
            {
                float expected = hero.UnitId == 14 || hero.UnitId == 56 ? 170 : 73;
                CampaignPlayerCheck.Require(Math.Abs(hero.GetAlliedAuraBonus(armorStat) - expected) < .01f, "Champion bonus on " + hero.Name);
            }
            var previous = fight.Heroes.ToDictionary(h => h, h => h.Health);
            var rows = new List<string> { "tick\twave\tattacker\ttarget\tskill\tcritical\tarmor_bonus\tarmor\tdamage_without_bonus\tdamage\thp_before\thp_after" };
            var recipients = new HashSet<int>();
            var fighters = FighterCatalog.Load();
            string error = null;
            long lastHit = -100;
            string hitLabel = null;
            void Track(BattleEvent e)
            {
                var target = e.Target;
                if (target == null || !previous.TryGetValue(target, out float before)) return;
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal) previous[target] = target.Health;
                if (e.Kind != BattleEventKind.Damage || e.IsPeriodic || e.Amount <= 0 || !champion.IsAlive ||
                    !target.IsAlive || e.Actor == null || !e.Actor.IsEnemy || e.SkillId != e.Actor.Definition.BasicSkillId ||
                    !fighters.TryGetSkill(e.SkillId, out var skill) || skill.Fields.Number("damage_type") != 1) return;
                var actor = e.Actor;
                float power = e.Projectile?.Power ?? (skill.Fields.Number("base_value") +
                    skill.Fields.Number("plus_mul") * actor.GetAttribute(skill.Fields.Text("plus_attr")));
                if (e.IsCritical) power *= BattleSession.CriticalDamageMultiplier;
                float penetration = e.Projectile?.Penetration ?? actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION");
                float armor = target.GetAttribute(armorStat);
                float bonus = target.GetAlliedAuraBonus(armorStat);
                float Damage(float defense) => Mathf.Max(1, Mathf.Round(power * actor.PhysicalDamageMultiplier * 100 /
                    (100 + Mathf.Max(0, defense - penetration))));
                // Only count unshielded, non-lethal contacts; these have an observable armor-only difference.
                if (Math.Abs(Damage(armor) - e.Amount) > .02f || Damage(armor - bonus) <= e.Amount) return;
                if (Math.Abs(before - target.Health - e.Amount) > .02f) error = "HP trace differs from the damage event";
                recipients.Add(target.UnitId);
                rows.Add(FormattableString.Invariant($"{fight.ArenaBattle.CurrentTick}\t{fight.WaveNumber}\t{actor.UnitId}\t{target.UnitId}\t{e.SkillId}\t{e.IsCritical}\t{bonus:R}\t{armor:R}\t{Damage(armor-bonus):R}\t{e.Amount:R}\t{before:R}\t{target.Health:R}"));
                if (target.UnitId == 14)
                {
                    lastHit = fight.ArenaBattle.CurrentTick;
                    hitLabel = (e.IsCritical ? "Крит! −" : "−") + Mathf.CeilToInt(e.Amount);
                }
            }
            fight.EventRaised += Track;
            float previousSpeed = Time.timeScale;
            bool captured = false;
            try
            {
                Time.timeScale = 2;
                float deadline = Time.realtimeSinceStartup + 140;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < deadline)
                {
                    yield return new WaitForEndOfFrame();
                    foreach (int id in CampaignPlayerCheck.FactionTeam) if (CampaignPlayerCheck.ButtonNamed("Ultimate" + id)) CampaignPlayerCheck.Click("Ultimate" + id);
                    if (!captured && fight.ArenaBattle.CurrentTick - lastHit < 35 && hitLabel != null &&
                        global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t =>
                            (t.name == "Amount" || t.name == "CriticalDamage") && t.color.a > .6f && t.text == hitLabel))
                    {
                        core.Capture("faction-stage112-hit.png");
                        captured = true;
                    }
                }
                CampaignPlayerCheck.Require(fight.Status == BattleStatus.Victory && error == null && captured &&
                    recipients.Any(id => id == 14 || id == 56) && recipients.Any(id => id != 14 && id != 56),
                    $"Stage 112 faction armor: {fight.Status}; recipients {string.Join(",",recipients)}; {error}");
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(CampaignPlayerCheck.FactionStage), "Saved faction stage victory");
                Debug.Log($"FACTION_CAMPAIGN_OK {rows.Count-1} basic hits; recipients {string.Join(",",recipients)}");
            }
            finally
            {
                fight.EventRaised -= Track;
                Time.timeScale = previousSpeed;
                File.WriteAllLines(Path.Combine(core.folder, "faction-stage112.tsv"), rows);
            }
        }
    }
}
#endif
