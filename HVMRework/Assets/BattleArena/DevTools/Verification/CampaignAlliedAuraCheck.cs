#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignAlliedAuraCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignAlliedAuraCheck(CampaignPlayerCheck core) => this.core = core;

        internal 
        static ArenaMember AlliedAuraMember(int unit)
        {
            var skills = new List<ArenaSkillLevel>();
            if (unit != 4) skills.Add(new ArenaSkillLevel { SkillId=unit*10+4, Level=41 });
            if (unit == 18) skills.Add(new ArenaSkillLevel { SkillId=182, Level=1 });
            return new ArenaMember { UnitId=unit, Rank=unit==4 ? 1 : 7, Level=42,
                Stars=(unit==571 || unit==592 || unit==615 || unit==623 || unit==633) ? 3 : 1,
                Skills=skills.ToArray() };
        }

        internal void PrepareAlliedAuraCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException("Missing campaign fixture.")).Change(p=>
            {
                foreach (int unit in CampaignPlayerCheck.AlliedAuraTeam)
                {
                    var member=AlliedAuraMember(unit);
                    var hero = new HeroProgress { unitId=unit, stars=member.Stars, rank=member.Rank, level=member.Level,
                        trainedSkills=member.Skills.Select(s=>new LearnedSkill { skillId=s.SkillId, level=s.Level }).ToList() };
                    p.heroes.RemoveAll(h=>h.unitId==unit);
                    p.heroes.Add(hero);
                }
                for (int id=39; id<55; id++) p.completedStages.Add(id);
                p.SetTeam(CampaignPlayerCheck.AlliedAuraTeam);
            });
        }

        internal 
        static ArenaParty AlliedAuraParty(params int[] units) =>
            new ArenaParty { Members=units.Select(AlliedAuraMember).ToArray() };

        internal void CompareAlliedAuraVersions(List<string> comparisons)
        {
            var catalog=FighterCatalog.Load();
            var other=AlliedAuraParty(4);
            foreach (var aura in CampaignPlayerCheck.AlliedAuraCases)
            {
                var party=AlliedAuraParty(aura.unit,4);
                var old=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,party,other,315, rulesVersion:4);
                var next=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,party,other,315, rulesVersion:5);
                CampaignPlayerCheck.Require(next.Heroes[0].TryGetAbility(aura.unit*10+4,out var skill) && skill.Level==41,
                    "Missing learned aura "+aura.unit);
                for (int i=0;i<2;i++)
                {
                    float previous=old.Heroes[i].GetAttribute(aura.attribute);
                    float actual=next.Heroes[i].GetAttribute(aura.attribute);
                    CampaignPlayerCheck.Require(Mathf.Abs(actual-previous-aura.bonus)<.005f, $"Incorrect version delta for aura {aura.unit} on seat {i}.");
                    comparisons.Add(FormattableString.Invariant(
                        $"{aura.unit*10+4}\t{next.Heroes[i].UnitId}\t{aura.attribute}\t{previous:R}\t{actual:R}\t{aura.bonus:R}"));
                }
                CampaignPlayerCheck.Require(Mathf.Abs(next.Enemies[0].GetAttribute(aura.attribute)-old.Enemies[0].GetAttribute(aura.attribute))<.005f,
                    "An opponent received allied aura "+aura.unit);
            }
        }

        internal IEnumerator RunAlliedAuraCheck()
        {
            Application.runInBackground=true;
            var comparisons=new List<string> { "skill\trecipient\tattribute\tv4\tv5\tbonus" };
            CompareAlliedAuraVersions(comparisons);
            File.WriteAllLines(Path.Combine(core.folder,"allied-aura-versions.tsv"),comparisons);
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            for (int page=0; page<24 && !CampaignPlayerCheck.ButtonNamed("Stage55") && CampaignPlayerCheck.ButtonNamed("NextChapter"); page++)
            {
                CampaignPlayerCheck.Click("NextChapter");
                yield return null;
            }
            yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle!=null && !battle.ArenaBattle.IsArena && core.Saved().attempt?.stageId==55 &&
                battle.Heroes.Select(h=>h.UnitId).SequenceEqual(CampaignPlayerCheck.AlliedAuraTeam), "Wrong native campaign or allies.");
            var old=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),AlliedAuraParty(CampaignPlayerCheck.AlliedAuraTeam),AlliedAuraParty(4),
                315,rulesVersion:4).Heroes.ToDictionary(h=>h.UnitId);
            foreach (var hero in battle.Heroes)
                foreach (var aura in CampaignPlayerCheck.AlliedAuraCases.Where(a=>CampaignPlayerCheck.AlliedAuraTeam.Contains(a.unit)))
                    CampaignPlayerCheck.Require(Mathf.Abs(hero.GetAttribute(aura.attribute)-old[hero.UnitId].GetAttribute(aura.attribute)-aura.bonus)<.005f,
                        $"Campaign bonus {aura.attribute} on {hero.UnitId}.");

            var hits=new List<string> { "tick\twave\tskill\tactor\ttarget\tbasePower\tauraPower\tbaseDefense\tauraDefense\tv4Prediction\tv5Prediction\tactual" };
            bool physical=false, magical=false, armorProtection=false, captured=false;
            string failure=null;
            void Observe(BattleEvent e)
            {
                if (e.Kind!=BattleEventKind.Damage || !e.Target.IsAlive || e.Target.PhysicalShield>0 ||
                    battle.Heroes.Any(h=>!h.IsAlive)) return;
                float basePower, auraPower, baseDefense, auraDefense;
                bool spell=e.SkillId==182 && e.Actor.UnitId==18 && !e.Actor.IsEnemy;
                bool incoming=e.Actor.IsEnemy && !e.Target.IsEnemy;
                if (incoming)
                {
                    if (e.SkillId!=e.Actor.Definition.BasicSkillId || !FighterCatalog.Load().TryGetSkill(e.SkillId,out var basic) ||
                        basic.Fields.Number("damage_type")!=1 || basic.Fields.Text("plus_attr")!=CampaignPlayerCheck.AuraAttack) return;
                    float power=basic.Fields.Number("base_value")+basic.Fields.Number("plus_mul")*e.Actor.GetAttribute(CampaignPlayerCheck.AuraAttack);
                    basePower=auraPower=power*e.Actor.PhysicalDamageMultiplier;
                    baseDefense=old[e.Target.UnitId].GetAttribute(CampaignPlayerCheck.AuraArmor)-e.Actor.GetAttribute(CampaignPlayerCheck.AuraPenetration);
                    auraDefense=baseDefense+42;
                }
                else if (spell)
                {
                    basePower=200 + .8f*old[18].GetAttribute(CampaignPlayerCheck.AuraMagic);
                    auraPower=200 + .8f*(old[18].GetAttribute(CampaignPlayerCheck.AuraMagic)+403);
                    baseDefense=auraDefense=e.Target.GetAttribute(CampaignPlayerCheck.AuraResistance)-e.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
                }
                else
                {
                    if (e.Actor.IsEnemy || !e.Target.IsEnemy || (e.SkillId!=5711 && e.SkillId!=181 && e.SkillId!=221)) return;
                    basePower=old[e.Actor.UnitId].GetAttribute(CampaignPlayerCheck.AuraAttack);
                    auraPower=basePower+241;
                    baseDefense=e.Target.GetAttribute(CampaignPlayerCheck.AuraArmor)-old[e.Actor.UnitId].GetAttribute(CampaignPlayerCheck.AuraPenetration);
                    auraDefense=baseDefense-32.8f;
                }
                float before=MitigatedAuraHit(basePower,baseDefense), expected=MitigatedAuraHit(auraPower,auraDefense);
                if (before==expected) return;
                hits.Add(FormattableString.Invariant(
                    $"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.SkillId}\t{e.Actor.UnitId}\t{e.Target.UnitId}\t{basePower:R}\t{auraPower:R}\t{baseDefense:R}\t{auraDefense:R}\t{before}\t{expected}\t{e.Amount:R}"));
                if (Mathf.Abs(e.Amount-expected)>.01f) failure=$"Allied aura hit {e.SkillId} expected {expected}, got {e.Amount}.";
                else if (incoming) armorProtection=true;
                else if (spell) magical=true;
                else physical=true;
            }
            battle.EventRaised+=Observe;
            float previousSpeed=Time.timeScale;
            try
            {
                Time.timeScale=3;
                float deadline=Time.realtimeSinceStartup+90;
                while (battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    CampaignPlayerCheck.Require(failure==null,failure);
                    if (!captured && physical && magical)
                    {
                        yield return new WaitForEndOfFrame(); core.Capture("allied-aura-01-hit.png"); captured=true;
                    }
                    yield return null;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(failure==null && physical && magical && armorProtection && captured &&
                    battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(55) && !CampaignProgress.Pending(core.Saved()),
                    failure ?? $"Missing observed strike or saved victory (physical={physical}, magic={magical}, armor={armorProtection}).");
                yield return new WaitForEndOfFrame(); core.Capture("allied-aura-02-victory.png");
                Debug.Log($"ALLIED_AURA_CAMPAIGN stage=55 sources=13 types=5 physical={physical} magic={magical} armor={armorProtection} hits={hits.Count-1}");
            }
            finally
            {
                battle.EventRaised-=Observe;
                Time.timeScale=previousSpeed;
                File.WriteAllLines(Path.Combine(core.folder,"allied-aura-hits.tsv"),hits);
            }
        }

        internal 
        static float MitigatedAuraHit(float power,float defense) =>
            Mathf.Max(1,Mathf.Round(power*100/(100+Mathf.Max(0,defense))));
    }
}
#endif
