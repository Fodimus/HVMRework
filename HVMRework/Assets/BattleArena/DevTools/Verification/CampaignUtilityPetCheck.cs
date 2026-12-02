#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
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
    internal sealed class CampaignUtilityPetCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignUtilityPetCheck(CampaignPlayerCheck core) => this.core = core;
        internal bool UtilityPetScenario => core.checkMode is "pet-lucky-penetration" or "pet-kotsume-penetration";
        internal bool CheckPhysicalPenetration => core.checkMode == "pet-lucky-penetration";
        internal int UtilityPetId => CheckPhysicalPenetration ? 5159 : 5160;

        internal void PrepareUtilityPetCampaign()
        {
            if (File.Exists(Path.Combine(core.folder, "campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(CampaignCatalog.Load(), 100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.teamLevel = p.teamRewardEarnedThrough = p.teamRewardClaimedThrough = 95;
                p.energy = 100;
                p.energyUpdatedAt = DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.introductoryBattleWon = true;
                p.landingMap = LandingMap.City;
                p.completedStages = Enumerable.Range(1, CampaignPlayerCheck.UtilityPetStage - 1).ToList();
                p.claimedCampaignQuests.Add(40001);
                p.heroes = CampaignPlayerCheck.UtilityParty.Select(id => new HeroProgress { unitId=id, level=90, rank=7, stars=5 }).ToList();
                p.SetTeam(CampaignPlayerCheck.UtilityParty);
                var ledger = p.PlayerJourneyPetProgress.EnsurePetSystem();
                ledger.roster.Add(new PetProgress { id=UtilityPetId, rank=7, level=65, stars=2, connectionLevel=1 });
                ledger.powerScrolls = 500000;
            });
        }

        internal IEnumerator UtilityPetCampaign()
        {
            int id = UtilityPetId;
            bool physical = CheckPhysicalPenetration;
            string attribute = physical ? "PHYSICAL_ARMOR_PENETRATION" : "IGNORE_MAGIC_RESISTANCE";
            string label = physical ? "Пробивание брони" : "Игнорирование сопротивления магии";
            string battleLabel = physical ? label : "Пробивание магзащиты";
            var fighters = FighterCatalog.Load();
            var campaign = CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetStage(CampaignPlayerCheck.UtilityPetStage, out var stage), "Missing utility pet QA stage");
            CampaignPlayerCheck.Require(fighters.TryGetFighter(id, out var definition), "Missing pet fighter");
            var pet = PetCatalog.Load().Get(id);
            var loadout = core.Saved().PlayerJourneyPetProgress.GetPet(id).BattleLoadout(pet);
            float petAttribute = loadout.Attribute(definition, physical ? "SPIRIT" : "QUICKNESS");
            float Expected(int level) => 10 + (level - 1) * (physical ? .3f : 1f) + petAttribute * (physical ? .02f : .05f);
            string Number(float n) => n.ToString("0.##", CultureInfo.GetCultureInfo("ru-RU"));
            string SkillRow() => GameObject.Find("PetSkill3").transform.Find("Description").GetComponent<Text>().text;

            yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding22");
            yield return core.CampaignDungeonCheck.DungeonPress("PetCollectionTab");
            yield return core.CampaignDungeonCheck.DungeonPress("PetRoster" + id);
            yield return core.CampaignDungeonCheck.DungeonPress("PetSkills");
            CampaignPlayerCheck.Require(SkillRow().Contains(label + " · Охотники") && SkillRow().Contains("+" + Number(Expected(41))) &&
                SkillRow().Contains("+" + Number(Expected(42))), "Source attribute or preview absent: " + SkillRow());
            yield return core.CampaignDungeonCheck.DungeonPress("PetSkillTrain3");
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.GetPet(id).SkillLevel(pet, 3) == 42 && SkillRow().Contains("+" + Number(Expected(43))),
                "Fourth slot was not trained");
            GameObject.Find("PetSkillsList").GetComponent<ScrollRect>().verticalNormalizedPosition = 0;
            yield return new WaitForEndOfFrame();
            core.Capture(core.checkMode + "-skill.png");
            yield return core.CampaignDungeonCheck.DungeonPress("Back");
            yield return core.CampaignDungeonCheck.DungeonPress("PetActive");
            yield return core.CampaignDungeonCheck.DungeonPress("Back");
            yield return core.CampaignDungeonCheck.DungeonPress("Back");
            yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding1");
            yield return core.CampaignDungeonCheck.DungeonPress("WorldChapter" + stage.ChapterId);
            yield return core.CampaignDungeonCheck.DungeonPress("Stage" + CampaignPlayerCheck.UtilityPetStage);
            var profile = core.Saved();
            var control = new BattleSession(fighters, campaign, stage, profile.team, h => profile.Hero(h).level,
                h => profile.Hero(h).equipment, h => profile.Hero(h).rank, (h, s) => profile.Hero(h).SkillLevelOverride(s),
                h => profile.Hero(h).stars);
            var initialPenetration = control.Heroes.ToDictionary(h => h.UnitId, h => h.GetAttribute(attribute));

            void Record(BattleSession session, List<PenetrationHit> recorded, BattleEvent e)
            {
                if (e.Kind != BattleEventKind.Damage || e.IsPeriodic || e.Amount <= 0 || e.Actor == null || e.Actor.IsEnemy ||
                    e.Target == null || !e.Target.IsEnemy || !e.Target.IsAlive || !global::BattleArena.Combat.TargetingPart.HasUnitTag(e.Actor, "hunter") ||
                    !fighters.TryGetSkill(e.SkillId, out var source) || source.Fields.Number("damage_type") != (physical ? 1 : 2)) return;
                recorded.Add(new PenetrationHit {Tick=session.ArenaBattle.CurrentTick, Wave=session.WaveNumber, Actor=e.Actor.UnitId,
                    Target=e.Target.UnitId, Slot=e.Target.Slot, Skill=e.SkillId, Critical=e.IsCritical, Damage=e.Amount,
                    Penetration=e.Projectile?.Penetration ?? e.Actor.GetAttribute(attribute), HealthAfter=e.Target.Health});
            }
            var controls = new List<PenetrationHit>();
            control.EventRaised += e => Record(control, controls, e);
            while (control.Status == BattleStatus.Running && control.ArenaBattle.CurrentTick < 12000) control.Tick(1f / 30);
            CampaignPlayerCheck.Require(control.Status == BattleStatus.Victory, "Stage without the pet did not finish in victory");
            var baseline = controls.ToLookup(hit => hit.Key);
            yield return core.CampaignDungeonCheck.DungeonPress("StartBattle");
            var fight = global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            float bonus = Expected(42);
            CampaignPlayerCheck.Require(fight != null && fight.CompanionPart.CampaignPetId == id && fight.CompanionPart.PetAuraSkillId(false) == id * 10 + 4 &&
                Math.Abs(fight.CompanionPart.PetAuraStrength(false) - bonus) < .002f, "Wrong companion or aura strength");
            foreach (var ally in fight.Heroes)
            {
                float allowed = global::BattleArena.Combat.TargetingPart.HasUnitTag(ally, "hunter") ? bonus : 0;
                CampaignPlayerCheck.Require(Math.Abs(ally.GetAttribute(attribute) - initialPenetration[ally.UnitId] - allowed) < .002f,
                    "Wrong penetration recipient " + ally.Name);
            }
            var hits = new List<PenetrationHit>();
            void Observe(BattleEvent e) => Record(fight, hits, e);
            fight.EventRaised += Observe;
            float speed = Time.timeScale;
            bool captured = false;
            try
            {
                Time.timeScale = 3;
                float end = Time.realtimeSinceStartup + 100;
                while (fight.Status == BattleStatus.Running && Time.realtimeSinceStartup < end)
                {
                    yield return new WaitForEndOfFrame();
                    if (captured || !hits.Any(a => baseline[a.Key].Any(b => a.Damage > b.Damage &&
                        Math.Abs(a.Penetration - b.Penetration - bonus) < .002f))) continue;
                    var figure = GameObject.Find("PetFigure")?.GetComponent<RawImage>();
                    string status = GameObject.Find("PetCombatClock")?.GetComponent<Text>()?.text;
                    if (!figure || figure.texture?.name != id + "-idle" || status == null ||
                        !status.Contains(battleLabel) || !status.Contains("Охотники")) continue;
                    core.Capture(core.checkMode + "-battle.png");
                    captured = true;
                }
            }
            finally { fight.EventRaised -= Observe; Time.timeScale = speed; }
            var rows = new List<string> { "tick\twave\tactor\tskill\ttarget\tslot\tcritical\tpenetration_without\tpenetration_with\tdamage_without\tdamage_with\thp_after_without\thp_after_with" };
            foreach (var a in hits)
            foreach (var b in baseline[a.Key])
            {
                if (a.Damage <= b.Damage || Math.Abs(a.Penetration - b.Penetration - bonus) >= .002f) continue;
                rows.Add(FormattableString.Invariant($"{a.Tick}\t{a.Wave}\t{a.Actor}\t{a.Skill}\t{a.Target}\t{a.Slot}\t{a.Critical}\t{b.Penetration:R}\t{a.Penetration:R}\t{b.Damage:R}\t{a.Damage:R}\t{b.HealthAfter:R}\t{a.HealthAfter:R}"));
            }
            File.WriteAllLines(Path.Combine(core.folder, core.checkMode + ".tsv"), rows);
            CampaignPlayerCheck.Require(captured && rows.Count > 1 && fight.Status == BattleStatus.Victory,
                $"Utility pet {id}, matched {rows.Count-1}, visible {captured}, result {fight.Status}");
            yield return CampaignPlayerCheck.AwaitButton("Campaign");
            CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(CampaignPlayerCheck.UtilityPetStage) && !CampaignProgress.Pending(core.Saved()),
                "Victory did not persist");
            core.Capture(core.checkMode + "-victory.png");
            Debug.Log(FormattableString.Invariant($"UTILITY_PET_OK {id} stage {CampaignPlayerCheck.UtilityPetStage} aura {bonus:R} matched {rows.Count-1}"));
        }
    }

    internal 
        sealed class PenetrationHit
        {
            public long Tick;
            public int Wave, Actor, Target, Slot, Skill;
            public bool Critical;
            public float Penetration, Damage, HealthAfter;
            public (long,int,int,int,int,int,bool) Key => (Tick,Wave,Actor,Target,Slot,Skill,Critical);
        }
}
#endif
