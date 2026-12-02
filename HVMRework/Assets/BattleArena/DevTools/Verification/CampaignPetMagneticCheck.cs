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
    internal sealed class CampaignPetMagneticCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignPetMagneticCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareMagneticCheck()
        {
            core.CampaignPetMineCheck.PreparePetMineCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException()).Change(p=>{
                var pet=p.PlayerJourneyPetProgress.GetPet(5110);
                pet.level=55; pet.rank=7; pet.skillLevels=new[]{2,2,21,41,1};
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=55;
                p.heroes.Add(new HeroProgress{unitId=15,level=30,stars=2,rank=3});
                p.SetTeam(new[]{1,2,15,8,45});
            });
        }

        internal IEnumerator MagneticScenario()
        {
            Debug.Log(PetModifierCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding22"); CampaignPlayerCheck.Click("CityBuilding22");
            yield return CampaignPlayerCheck.AwaitButton("PetCollectionTab"); CampaignPlayerCheck.Click("PetCollectionTab");
            yield return CampaignPlayerCheck.AwaitButton("PetRoster5110"); CampaignPlayerCheck.Click("PetRoster5110");
            yield return CampaignPlayerCheck.AwaitButton("PetActive"); CampaignPlayerCheck.Click("PetActive");
            yield return null; CampaignPlayerCheck.Click("Back"); yield return null; CampaignPlayerCheck.Click("Back");
            var campaign=CampaignCatalog.Load();
            CampaignPlayerCheck.Require(campaign.TryGetStage(55,out var stage),"Stage 55 absent.");
            yield return CampaignPlayerCheck.AwaitButton("CityBuilding1"); CampaignPlayerCheck.Click("CityBuilding1");
            yield return CampaignPlayerCheck.AwaitButton("WorldChapter"+stage.ChapterId); CampaignPlayerCheck.Click("WorldChapter"+stage.ChapterId);
            yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55"); yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(battle.CompanionPart.CampaignPetId==5110 && battle.Heroes.Count==5 &&
                Mathf.Abs(battle.Heroes.Single(f=>f.UnitId==15).GetAlliedAuraBonus("MAGIC_RESISTANCE")-165.36f)<.02f,
                "Dwarf in the selected team did not receive the equipped Bombardier aura.");
            var rows=new List<string>{"tick\twave\ttarget\tslot\tHP_before\tloss\tHP_after"};
            void Observe(BattleEvent e)
            {
                if (e.SkillId==51103 && e.Kind==BattleEventKind.PeriodicDamage)
                    rows.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Target.UnitId}\t{e.Target.Slot}\t{e.Target.Health+e.Amount:R}\t{e.Amount:R}\t{e.Target.Health:R}"));
            }
            battle.EventRaised+=Observe;
            float old=Time.timeScale;
            try
            {
                bool seenAttack=false,seenPulse=false;
                Time.timeScale=1.5f;
                float end=Time.realtimeSinceStartup+95;
                while (battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    if (GameObject.Find("PetFigure")?.GetComponent<RawImage>()?.texture?.name=="5110-atk") seenAttack=true;
                    if (!seenPulse && rows.Count>1 && GameObject.Find("PetMineMarker") && GameObject.Find("PeriodicAmount"))
                    { core.Capture("pet-magnetic-field.png"); seenPulse=true; }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(55) && rows.Count>=4 &&
                    seenPulse && seenAttack,"Missing magnetic combat result: ticks="+(rows.Count-1)+" field="+seenPulse+" animation="+seenAttack);
                Debug.Log("MAGNETIC_STAGE55 targets/ticks="+(rows.Count-1));
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=old;
                File.WriteAllLines(Path.Combine(core.folder,"pet-magnetic-events.tsv"),rows);
            }
        }
    }
}
#endif
