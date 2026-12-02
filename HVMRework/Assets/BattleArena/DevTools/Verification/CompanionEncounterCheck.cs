#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CompanionEncounterCheck
    {
        static void Check(bool ok,string message) { if (!ok) throw new InvalidOperationException("Campaign pet: "+message); }

        sealed class Encounter
        {
            public readonly BattleSession Battle;
            public readonly List<(long tick,BattleEvent e)> Events=new List<(long,BattleEvent)>();
            public Encounter(int rank=2,int stars=2,int immunity=0,bool twoWaves=false,bool select=true)
            {
                CampaignWave Wave(int i)=>new CampaignWave {Id=i,TrialImmuneDamageType=immunity,
                    Enemies=new[]{108,121,19}.Select((id,idx)=>new CampaignEnemy {UnitId=id,Slot=idx+1,Level=30,Stars=2,
                        HealthMultiplier=1,DamageMultiplier=1,FixedStats=new EnemyStatOverride {Health=16000-1000*idx,Resistance=0}}).ToArray()};
                var stage=new CampaignStage {Id=2110,TimeoutSeconds=150,EnergyGainMultiplier=1,
                    Waves=twoWaves ? new[]{Wave(1),Wave(2)} : new[]{Wave(1)}};
                var pet=select ? new CampaignPetLoadout(5110,rank,rank==1 ? 1 : 10,stars,0,1,rank>=2 ? 1 : 0) : null;
                Battle=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{2},companion:pet);
                PauseCombatants();
                Battle.EventRaised+=e=>{if (Battle.CompanionPart.IsCampaignPet(e.Actor)) Events.Add((Battle.ArenaBattle.CurrentTick,e));};
            }
            public void PauseCombatants()
            {
                foreach (var f in Battle.Enemies.Concat(Battle.Heroes)) f.CastTime=1000;
                foreach (var f in Battle.Enemies) f.PositionY=0;
            }
            public void Until(long next)
            {
                while (Battle.ArenaBattle.CurrentTick<next && Battle.Status==BattleStatus.Running) Battle.Tick(1f/30);
                Check(Battle.ArenaBattle.CurrentTick==next,"unexpected early finish");
            }
        }

        public static void Run()
        {
            var fight=new Encounter();
            var battle=fight.Battle;
            var foes=battle.Enemies;
            foes[0].PositionX=0; foes[1].PositionX=49; foes[2].PositionX=450;
            fight.Until(479);
            Check(fight.Events.Count==0 && battle.Heroes.Count==1 && battle.Enemies.Count==3,"premature cast or sixth target");
            fight.Until(480);
            Check(battle.CompanionPart.HasArmedMine && battle.CompanionPart.CampaignPetTarget==foes[0] && battle.CompanionPart.PetSecondsRemaining==3,"strongest living target and three-second fuse");
            foes[0].PositionX=250;
            fight.Until(569);
            Check(fight.Events.Count==1 && foes.All(f=>f.Health==f.MaxHealth),"early detonation");
            fight.Until(570);
            var hits=fight.Events.Where(x=>x.e.Kind==BattleEventKind.Damage).ToArray();
            Check(hits.Length==3 && hits.All(x=>x.tick==570) && hits[0].e.Target==foes[0] && hits[0].e.Amount==1364 &&
                hits[1].e.Target==foes[2] && hits[1].e.SkillId==51101 && hits[2].e.Target==foes[2] && hits[2].e.SkillId==51102,
                "blast follows its carrier, includes radius 200, and supplements only a living tank");
            Check(foes[1].Health==foes[1].MaxHealth && !battle.CompanionPart.HasArmedMine,"outside radius");
            fight.Until(960);
            Check(battle.CompanionPart.HasArmedMine && battle.CompanionPart.CampaignPetTarget==foes[1],"new highest HP on second cast");

            var immune=new Encounter(immunity:2);
            immune.Until(570);
            Check(immune.Events.Any(x=>x.e.Kind==BattleEventKind.Absorb) && immune.Battle.Enemies.All(f=>f.Health==f.MaxHealth),"magical immunity");
            var firstRank=new Encounter(rank:1,stars:15);
            firstRank.Until(390); // Last published star interval is ten seconds.
            Check(firstRank.Events.Any(x=>x.tick==300 && x.e.Kind==BattleEventKind.PetMineArmed) &&
                firstRank.Events.Any(x=>x.e.SkillId==51101 && x.e.Kind==BattleEventKind.Damage) &&
                firstRank.Events.All(x=>x.e.SkillId!=51102),"star interval cap and rank gate");
            var absent=new Encounter(select:false); absent.Until(570);
            Check(absent.Events.Count==0 && absent.Battle.CompanionPart.CampaignPetId==0,"deselected pet");
            var waves=new Encounter(twoWaves:true);
            waves.Until(480);
            foreach (var f in waves.Battle.Enemies) f.Health=0;
            waves.Until(481); waves.PauseCombatants(); waves.Until(570);
            Check(waves.Battle.WaveNumber==2 && !waves.Battle.CompanionPart.HasArmedMine && waves.Events.All(x=>x.e.Kind!=BattleEventKind.PetMineExploded),
                "a mine from an ended wave exploded in the next wave");
        }
    }
}
#endif
