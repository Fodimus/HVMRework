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

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        (int Id, int Hero, string Group, string Stat, string PetStat, float Base, float Step, float Factor) TaggedTestPet => checkMode switch
        {
            "pet-cat-aura" => (5132, 2, "Эльфы", "PHYSICAL_DAMAGE", "INGENUITY", 10, 13, .02f),
            "pet-fly-aura" => (5134, 4, "Нечисть", "MAGIC_STRENGTH", "SPIRIT", 100, 10, .08f),
            "pet-pixie-aura" => (5113, 42, "Эльфы", "MAGIC_RESISTANCE", "SPIRIT", 100, 20, .05f),
            "pet-bowie-aura" => (5115, 14, "Роботы", "PHYSICAL_ARMOR", "QUICKNESS", 30, 1.5f, .03f),
            _ => throw new InvalidOperationException("Unknown pet scenario "+checkMode)
        };

        void PrepareTaggedPetCampaign()
        {
            if (File.Exists(Path.Combine(folder, "campaign-v1.json"))) return;
            PreparePetMineCheck();
            ProfileStores.OpenJourney(folder, () => throw new InvalidDataException()).Change(profile =>
            {
                profile.teamLevel = profile.teamRewardEarnedThrough = profile.teamRewardClaimedThrough = 65;
                profile.pets.roster.Clear();
                var test=TaggedTestPet;
                profile.pets.roster.Add(new PetProgress { id=test.Id, level=65, stars=2,
                    rank=7, connectionLevel=1 });
                profile.pets.powerScrolls=500000;
                if (test.Stat is "MAGIC_RESISTANCE" or "PHYSICAL_ARMOR")
                {
                    int[] team={test.Hero, 2, 4, 9, 45};
                    profile.heroes=team.Select(id=>new HeroProgress {unitId=id,level=35,rank=3,stars=2}).ToList();
                    profile.SetTeam(team);
                }
            });
        }

        IEnumerator TaggedPetCampaign()
        {
            var test=TaggedTestPet;
            int petId=test.Id, beneficiary=test.Hero;
            string attribute=test.Stat, group=test.Group;
            bool defensive=attribute is "PHYSICAL_ARMOR" or "MAGIC_RESISTANCE";
            bool physical=attribute is "PHYSICAL_DAMAGE" or "PHYSICAL_ARMOR";
            var fighters=FighterCatalog.Load();
            Require(fighters.TryGetFighter(petId,out var petDefinition),"Missing pet in fighter catalog");
            var petRules=PetCatalog.Load().Get(petId);
            var loadout=Saved().GetPet(petId).BattleLoadout(petRules);
            float Expected(int level) => test.Base+test.Step*(level-1)+test.Factor*loadout.Attribute(petDefinition,test.PetStat);
            string Number(float value) => value.ToString("0.##",CultureInfo.GetCultureInfo("ru-RU"));
            string RowText() => GameObject.Find("PetSkill3").transform.Find("Description").GetComponent<Text>().text;
            yield return AwaitButton("CityBuilding22"); Click("CityBuilding22");
            yield return AwaitButton("PetCollectionTab"); Click("PetCollectionTab");
            yield return AwaitButton("PetRoster"+petId); Click("PetRoster"+petId);
            yield return AwaitButton("PetSkills"); Click("PetSkills"); yield return null;
            Require(RowText().Contains(group) && RowText().Contains("+"+Number(Expected(41))) &&
                RowText().Contains("+"+Number(Expected(42))), "Missing initial and next aura powers: "+RowText());
            for (int i=0;i<petRules.SkillIds.Length;i++)
            {
                var texture=GameObject.Find("PetSkill"+i).transform.Find("Icon").GetComponent<RawImage>().texture;
                string icon=Path.GetFileNameWithoutExtension(petDefinition.AssignedSkills[i].IconPath);
                Require(texture && texture.name==icon && texture.width>0 && texture.height>0, "Missing pet skill icon "+icon);
            }
            Click("PetSkillTrain3"); yield return null;
            Require(Saved().GetPet(petId).SkillLevel(petRules,3)==42 && RowText().Contains("+"+Number(Expected(43))),
                "Training did not persist or did not update the preview");
            GameObject.Find("PetSkillsList").GetComponent<ScrollRect>().verticalNormalizedPosition=0;
            yield return new WaitForEndOfFrame();
            Capture(checkMode+"-skill.png");
            Click("Back"); yield return AwaitButton("PetActive"); Click("PetActive"); yield return null;
            Click("Back"); yield return null; Click("Back"); yield return AwaitButton("CityBuilding1"); Click("CityBuilding1");
            Require(CampaignCatalog.Load().TryGetStage(55,out var stage),"Stage 55 absent");
            yield return AwaitButton("WorldChapter"+stage.ChapterId); Click("WorldChapter"+stage.ChapterId);
            yield return AwaitButton("Stage55"); Click("Stage55"); yield return AwaitButton("StartBattle"); Click("StartBattle");
            var fight=FindFirstObjectByType<CampaignGame>().CampaignCombatEnergyCheck.CombatCheckBattle;
            float bonus=Expected(42);
            Require(fight.CampaignPetId==petId && fight.PetAuraSkillId(false)==petId*10+4 &&
                Math.Abs(fight.PetAuraStrength(false)-bonus)<.002f,"Selected pet or aura power lost at battle entry");
            Require(fighters.TryGetSkill(petId*10+4,out var auraSkill),"Missing fourth-slot skill");
            foreach (var ally in fight.Heroes)
            {
                bool tagged=BattleSession.HasUnitTag(ally,auraSkill.Fields.Text("aura_tag"));
                Require(Math.Abs(ally.GetAlliedAuraBonus(attribute)-(tagged ? bonus : 0))<.002f,"Wrong recipient "+ally.Name);
            }
            var rows=new List<string>{"tick\twave\tactor\ttarget\tskill\tcritical\taura\tdamage_without_pet\tdamage_with_pet\thp_after\thp_before"};
            var previousHealth=fight.Heroes.ToDictionary(h=>h,h=>h.Health);
            void Observe(BattleEvent e)
            {
                if (e.Target==null) return;
                bool tracked=previousHealth.TryGetValue(e.Target,out float before);
                if (tracked && (e.Kind is BattleEventKind.Heal or BattleEventKind.Damage)) previousHealth[e.Target]=e.Target.Health;
                if (e.Kind!=BattleEventKind.Damage || e.Amount<=0 || e.IsPeriodic || e.Actor==null || !e.Target.IsAlive ||
                    !fighters.TryGetSkill(e.SkillId,out var skill) || skill.Fields.Number("damage_type")!=(physical ? 1 : 2)) return;
                if (defensive)
                {
                    if (!tracked || !e.Actor.IsEnemy || e.Target.UnitId!=beneficiary ||
                        e.SkillId!=e.Actor.Definition.BasicSkillId || Math.Abs(before-e.Target.Health-e.Amount)>.01f) return;
                }
                else if (e.Actor.UnitId!=beneficiary || !e.Target.IsEnemy || skill.Fields.Text("plus_attr")!=attribute) return;
                e.Actor.TryGetAbility(e.SkillId,out var ability);
                float coeff=ability?.Number("plus_mul") ?? skill.Fields.Number("plus_mul");
                float power=e.Projectile?.Power ?? (ability?.Number("base_value") ?? skill.Fields.Number("base_value"))
                    +coeff*e.Actor.GetAttribute(skill.Fields.Text("plus_attr"));
                float penetration=e.Projectile?.Penetration ?? e.Actor.GetAttribute(physical ? "PHYSICAL_ARMOR_PENETRATION" : "IGNORE_MAGIC_RESISTANCE");
                float defense=e.Target.GetAttribute(physical ? "PHYSICAL_ARMOR" : "MAGIC_RESISTANCE");
                float damageScale=(physical ? e.Actor.PhysicalDamageMultiplier : 1)*(e.IsCritical ? BattleSession.CriticalDamageMultiplier : 1);
                float Damage(float raw,float armor) => Mathf.Max(1,Mathf.Round(raw*damageScale*100/(100+Mathf.Max(0,armor-penetration))));
                float without=defensive ? Mathf.Min(before,Damage(power,defense-bonus)) : Damage(power-coeff*bonus,defense);
                if (Math.Abs(Damage(power,defense)-e.Amount)>.01f || (defensive ? without<=e.Amount : without>=e.Amount)) return;
                rows.Add(FormattableString.Invariant($"{fight.CurrentTick}\t{fight.WaveNumber}\t{e.Actor.UnitId}\t{e.Target.UnitId}\t{e.SkillId}\t{e.IsCritical}\t{bonus:R}\t{without:R}\t{e.Amount:R}\t{e.Target.Health:R}\t{(tracked ? before : e.Target.Health+e.Amount):R}"));
            }
            fight.EventRaised+=Observe;
            float speed=Time.timeScale;
            bool captured=false;
            try
            {
                Time.timeScale=2;
                float end=Time.realtimeSinceStartup+125;
                while (fight.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if (!captured && rows.Count>1 && GameObject.Find("PetFigure")?.GetComponent<RawImage>()?.texture?.name==petId+"-idle" &&
                        GameObject.Find("PetCombatClock")?.GetComponent<Text>()?.text.Contains(group)==true)
                    {
                        Capture(checkMode+"-battle.png"); captured=true;
                    }
                    if (ButtonNamed("Ultimate"+beneficiary)) Click("Ultimate"+beneficiary);
                }
                yield return AwaitButton("Campaign");
                Require(captured && rows.Count>1 && fight.Status==BattleStatus.Victory && Saved().completedStages.Contains(55),
                    $"Pet {petId}: state={fight.Status} contacts={rows.Count-1} art={captured}");
                Debug.Log($"TAGGED_CAMPAIGN_OK {petId} aura {bonus:R}, {rows.Count-1} verified hits");
            }
            finally
            {
                fight.EventRaised-=Observe;
                Time.timeScale=speed;
                File.WriteAllLines(Path.Combine(folder,checkMode+"-hits.tsv"),rows);
            }
        }
    }
}
#endif
