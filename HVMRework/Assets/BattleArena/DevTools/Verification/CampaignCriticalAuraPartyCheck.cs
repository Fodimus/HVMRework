#if UNITY_EDITOR || DEVELOPMENT_BUILD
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
    internal sealed class CampaignCriticalAuraPartyCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCriticalAuraPartyCheck(CampaignPlayerCheck core) => this.core = core;
        internal int RitualStage => PhysicalPetCheck ? 105 : 107;
        internal bool PhysicalPetCheck => core.checkMode=="combat-jetti";
        internal int CriticalPetId => PhysicalPetCheck ? 5130 : 5144;

        internal void PrepareCriticalAuraParty()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=95;
                p.coins=300000; p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.introductoryBattleWon=true; p.landingMap=LandingMap.City;
                p.completedStages=Enumerable.Range(1,RitualStage-1).ToList();
                p.claimedCampaignQuests.Add(40001);
                p.heroes=CampaignPlayerCheck.RitualTeam.Select(id=>new HeroProgress {unitId=id,rank=9,level=90,stars=5}).ToList();
                p.SetTeam(CampaignPlayerCheck.RitualTeam);
                var pets=p.PlayerJourneyPetProgress.EnsurePetSystem();
                pets.roster.Add(new PetProgress {id=CriticalPetId,stars=2,level=65,rank=7,connectionLevel=1});
                pets.activePetId=0; pets.powerScrolls=500000;
            });
        }

        internal 
        static void RecordPartyContact(BattleSession battle,FighterCatalog catalog,List<SkillContact> rows,int beneficiary,BattleEvent e)
        {
            if (e.Actor==null || e.Target==null || e.Actor.IsEnemy || e.Amount<=0) return;
            bool energy=e.Kind==BattleEventKind.Energy && e.SkillId==34 && e.Actor==e.Target;
            if (!energy && (e.Kind!=BattleEventKind.Damage || e.IsPeriodic ||
                (e.Actor.UnitId!=beneficiary && e.SkillId!=52 && e.SkillId!=212))) return;
            catalog.TryGetSkill(e.SkillId,out var definition);
            float after=energy ? e.Target.Energy : e.Target.Health;
            rows.Add(new SkillContact {Tick=battle.ArenaBattle.CurrentTick,Wave=battle.WaveNumber,Actor=e.Actor.UnitId,Skill=e.SkillId,
                Target=e.Target.UnitId,Slot=e.Target.Slot,Energy=energy,Critical=e.IsCritical,After=after,Amount=e.Amount,
                Before=energy ? after-e.Amount : after+e.Amount,Rating=energy?0:e.Actor.GetAttribute(
                    definition.Fields.Number("damage_type")==2 ? "MAGICAL_CRIT" : "PHYSICAL_CRIT")});
        }

        internal string RitualWallet(PlayerJourney p)=>string.Join("/",p.teamLevel,p.teamExperience,p.coins,p.energy,p.pets.activePetId,
            p.PlayerJourneyPetProgress.GetPet(p.pets.activePetId).SkillLevel(PetCatalog.Load().Get(p.pets.activePetId),3),p.Hero(3).SkillLevelOverride(34),
            p.completedStages.Count(n=>n==RitualStage));

        internal IEnumerator CriticalAuraPartyScenario()
        {
            var campaign=CampaignCatalog.Load();
            var catalog=FighterCatalog.Load();
            string wallet=Path.Combine(core.folder,"ritual-wallet.txt");
            if (core.checkMode=="combat-flipper-restore")
            {
                yield return null;
                CampaignPlayerCheck.Require(File.ReadAllText(wallet)==RitualWallet(core.Saved()) && !CampaignProgress.Pending(core.Saved()),
                    "Campaign payout, skill or pet training changed on restart");
                yield break;
            }
            int pet=CriticalPetId, beneficiary=PhysicalPetCheck?14:5;
            CampaignPlayerCheck.Require(campaign.TryGetStage(RitualStage,out var stage) && catalog.TryGetFighter(pet,out _),"Missing campaign content");
            yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding22"); yield return core.CampaignDungeonCheck.DungeonPress("PetCollectionTab");
            yield return core.CampaignDungeonCheck.DungeonPress("PetRoster"+pet); yield return core.CampaignDungeonCheck.DungeonPress("PetSkills");
            yield return core.CampaignDungeonCheck.DungeonPress("PetSkillTrain3");
            CampaignPlayerCheck.Require(core.Saved().PlayerJourneyPetProgress.GetPet(pet).SkillLevel(PetCatalog.Load().Get(pet),3)==42,"Fourth-slot pet training");
            var scroll=GameObject.Find("PetSkillsList").GetComponent<ScrollRect>();
            scroll.verticalNormalizedPosition=0;
            yield return new WaitForEndOfFrame(); core.Capture(core.checkMode+"-pet.png");
            yield return core.CampaignDungeonCheck.DungeonPress("Back"); yield return core.CampaignDungeonCheck.DungeonPress("PetActive"); yield return core.CampaignDungeonCheck.DungeonPress("Back");
            yield return core.CampaignDungeonCheck.DungeonPress("Back"); yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding1");
            yield return core.CampaignDungeonCheck.DungeonPress("WorldChapter"+stage.ChapterId); yield return core.CampaignDungeonCheck.DungeonPress("Skills");
            yield return core.CampaignDungeonCheck.DungeonPress("SkillHero3");
            var before=core.Saved();
            CampaignPlayerCheck.Require(SkillProgressionRules.Load().TryGetUpgrade(3,3,90,9,41,out var quote) && quote.CanIncrease,"Flame's training quote");
            yield return core.CampaignDungeonCheck.DungeonPress("Train3");
            var profile=core.Saved();
            CampaignPlayerCheck.Require(profile.Hero(3).SkillLevelOverride(34)==42 && before.coins-profile.coins==quote.GoldCost &&
                before.skillPoints-profile.skillPoints==1,"Ritual training cost");
            yield return core.CampaignDungeonCheck.DungeonPress("Skill3");
            var cell=GameObject.Find("Parameter0").transform;
            CampaignPlayerCheck.Require(cell.Find("Name").GetComponent<Text>().text=="Энергия за атаку" &&
                cell.Find("AtLevel").GetComponent<Text>().text=="21","Ritual card didn't reflect level 42");
            yield return new WaitForEndOfFrame(); core.Capture(core.checkMode+"-ritual.png");
            yield return core.CampaignDungeonCheck.DungeonPress("Back"); yield return core.CampaignDungeonCheck.DungeonPress("Back"); yield return core.CampaignDungeonCheck.DungeonPress("Stage"+RitualStage);
            yield return core.CampaignDungeonCheck.DungeonPress("StartBattle");
            var fight=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(fight!=null && fight.CompanionPart.PetAuraSkillId(false)==pet*10+4 && fight.CompanionPart.CampaignPetId==pet,"Selected companion missing");
            var plain=new BattleSession(catalog,campaign,stage,profile.team,id=>profile.Hero(id).level,id=>profile.Hero(id).equipment,
                id=>profile.Hero(id).rank,(id,skill)=>profile.Hero(id).SkillLevelOverride(skill),id=>profile.Hero(id).stars);
            var contacts=new List<SkillContact>(); var controls=new List<SkillContact>();
            plain.EventRaised+=e=>RecordPartyContact(plain,catalog,controls,beneficiary,e);
            while (plain.Status==BattleStatus.Running && plain.ArenaBattle.CurrentTick<12000) plain.Tick(1f/30);
            CampaignPlayerCheck.Require(plain.Status!=BattleStatus.Running,"Combat control timed out");
            BattleEvent owlLink=default;
            void Observe(BattleEvent e)
            {
                RecordPartyContact(fight,catalog,contacts,beneficiary,e);
                if (e.Kind==BattleEventKind.SingleLinkContact && e.SkillId==212 && !e.Actor.IsEnemy) owlLink=e;
            }
            fight.EventRaised+=Observe;
            bool captured=false, capturedBeam=false;
            float speed=Time.timeScale;
            try
            {
                Time.timeScale=1;
                float end=Time.realtimeSinceStartup+110;
                while (fight.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if (!capturedBeam && owlLink.Target!=null && VisibleOwlBeam(owlLink))
                    {
                        core.Capture(core.checkMode+"-beam.png");
                        capturedBeam=true;
                        Time.timeScale=4;
                    }
                    if (!captured && contacts.Any(r=>r.Skill==52) && contacts.Any(r=>r.Skill==34) &&
                        GameObject.Find("PetFigure")?.GetComponent<RawImage>()?.texture?.name==pet+"-idle")
                    { core.Capture(core.checkMode+"-battle.png"); captured=true; }
                }
            }
            finally { fight.EventRaised-=Observe; Time.timeScale=speed; }
            File.WriteAllLines(Path.Combine(core.folder,core.checkMode+".tsv"),new[]{"mode\ttick\twave\tactor\tskill\ttarget\tslot\teffect\tcritical\trating\tbefore\tamount\tafter"}
                .Concat(contacts.Select(r=>r.Row("campaign"))).Concat(controls.Select(r=>r.Row("without_pet"))));
            var paired=from a in contacts where a.Actor==beneficiary && a.Critical && a.After>0
                join b in controls on (a.Tick,a.Wave,a.Skill,a.Target,a.Slot) equals (b.Tick,b.Wave,b.Skill,b.Target,b.Slot)
                where !b.Critical && b.After>0 && a.Amount>b.Amount && a.Rating>b.Rating select a;
            CampaignPlayerCheck.Require(captured && capturedBeam && fight.Status==BattleStatus.Victory && contacts.Count(c=>c.Skill==52)>=4 &&
                contacts.Any(c=>c.Skill==212) && contacts.Any(c=>c.Energy && Math.Abs(c.Amount-21)<.01f) && paired.Any(),
                $"Stage {RitualStage} {fight.Status}; pet {captured}, beam {capturedBeam}, Siren {contacts.Count(c=>c.Skill==52)}, Hunter {contacts.Count(c=>c.Skill==212)}, ritual {contacts.Count(c=>c.Energy)}, paired crits {paired.Count()}");
            yield return CampaignPlayerCheck.AwaitButton("Campaign");
            var result=core.Saved();
            CampaignPlayerCheck.Require(result.completedStages.Contains(RitualStage) && !CampaignProgress.Pending(result) && result.pets.activePetId==pet &&
                result.teamExperience==profile.teamExperience+stage.ExperienceReward,"Campaign reward or pet selection missing");
            File.WriteAllText(wallet,RitualWallet(result));
            core.Capture(core.checkMode+"-victory.png");
        }

        internal 
        static bool VisibleOwlBeam(BattleEvent link)
        {
            const string effect="animation_Owl_laser";
            var image=GameObject.Find(effect)?.GetComponent<RawImage>();
            if (!image || !image.texture || image.texture.name!=effect || image.uvRect.width!=.5f ||
                image.uvRect.height!=.25f || image.uvRect.y>.5f) return false;
            var from=CampaignMerlinBeamCheck.BeamFighterCenter(link.Actor);
            var to=CampaignMerlinBeamCheck.BeamFighterCenter(link.Target);
            if (!from.HasValue || !to.HasValue) return false;
            var rect=image.rectTransform;
            // Normalized endpoint of the source artwork in its baked frame.
            float endDistance=(.9978094f-rect.pivot.x)*rect.sizeDelta.x;
            var end=rect.anchoredPosition+(Vector2)(rect.localRotation*Vector3.right)*endDistance;
            return endDistance>35 && Vector2.Distance(from.Value,rect.anchoredPosition)<8 && Vector2.Distance(to.Value,end)<8;
        }
    }

    internal 
        sealed class SkillContact
        {
            public long Tick;
            public int Wave,Actor,Skill,Target,Slot;
            public bool Critical,Energy;
            public float Before,After,Amount,Rating;

            public string Row(string mode)=>FormattableString.Invariant(
                $"{mode}\t{Tick}\t{Wave}\t{Actor}\t{Skill}\t{Target}\t{Slot}\t{(Energy?"energy":"damage")}\t{Critical}\t{Rating:R}\t{Before:R}\t{Amount:R}\t{After:R}");
        }
}
#endif
