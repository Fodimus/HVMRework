#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class HealingBonusCheck
    {
        static void Check(bool ok,string rule)
        {
            if (!ok) throw new InvalidOperationException("Healing bonus: "+rule);
        }
        static ArenaMember Member(int id,int rank) => new ArenaMember{UnitId=id,Rank=rank,Level=61,Stars=2};

        static void Priestess(int version,bool mirror,bool removePlague)
        {
            var healer=Member(45,3);
            healer.Equipment=new[]{0,216,0,0,0,0}; // A Star in her published rank-three slot.
            healer.Skills=new[]{new ArenaSkillLevel{SkillId=450,Level=22}};
            var healers=new ArenaParty{Members=new[]{healer,Member(545,7),Member(1,1)}};
            var enemies=new ArenaParty{Members=new[]{Member(553,7),Member(696,7)}};
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),mirror?enemies:healers,mirror?healers:enemies,15,healthMultiplier:15,rulesVersion:version);
            var allies=mirror?fight.Enemies:fight.Heroes; var foes=mirror?fight.Heroes:fight.Enemies;
            var actor=allies[0];var patient=allies[2];var plague=foes[1];
            foreach(var f in fight.Heroes.Concat(fight.Enemies))
            { f.PositionX=f.IsEnemy ? 100 : 0; f.PositionY=0; f.CastTime=1000; }
            patient.Health=1; actor.CastTime=0; actor.Energy=actor.MaxEnergy; actor.UltimateTimer=0;
            float outgoing=version==15?22:10; // 10 gear + 30 allied - 18 hostile.
            Check(Mathf.Abs(actor.GetAttribute("HEAL")-outgoing)<.001f,"rank-three gear and opposing auras");
            Check(Mathf.Abs(patient.GetAttribute("HEAL_MOD")-(version==15?-.9f:0))<.001f,"plague at cast");
            if (removePlague) plague.Health=0;
            Check(actor.TryGetAbility(450,out var skill),"450 available");
            float raw=skill.Number("base_value")+skill.Number("plus_mul")*actor.GetAttribute("MAGIC_STRENGTH");
            float pulse=Mathf.Round(raw+(version==15?22:0));
            float expected=version==15 && !removePlague ? Mathf.Round(pulse*(1f-.9f)) : pulse;
            float result=-1;
            fight.EventRaised+=e=>{
                if(result<0 && e.Kind==BattleEventKind.Heal && e.SkillId==450 && e.Target==patient)
                { result=e.Amount; Check(!e.IsLifeSteal && !e.IsRecovery && patient.Health==1+result,"direct heal health delta"); }
            };
            Check(fight.ArenaBattle.QueueArenaUltimate(1,mirror?1:0,45),"manual cast");
            for(int tick=1;tick<=160 && result<0;tick++) fight.ArenaBattle.AdvanceArenaTo(tick);
            Check(result==expected,$"v{version} mirror={mirror}: expected {expected}, got {result}");
        }

        static void IncomingTitans()
        {
            CampaignEnemy Enemy(int id,int slot) => new CampaignEnemy {UnitId=id,Slot=slot,Level=21,Stars=1,
                HealthMultiplier=1,DamageMultiplier=1,FixedStats=new EnemyStatOverride {Health=20000,Attack=10,Magic=10,AbilityLevel=21}};
            var stage=new CampaignStage{Id=915,TimeoutSeconds=100,EnergyGainMultiplier=1,Waves=new[]{
                new CampaignWave{Enemies=new[]{Enemy(6015,1),Enemy(6030,2),Enemy(6033,3)}}}};
            var battle=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{45,1},_=>61,
                _=>Array.Empty<int>(),_=>1);
            var actor=battle.Heroes[0];var patient=battle.Heroes[1];
            float sum=.02625f+.16f+.022f;
            Check(Mathf.Abs(battle.Enemies[0].GetAttribute("HEAL_MOD")-sum)<.0001f,"three titan auras at level 21");
            foreach(var f in battle.Heroes.Concat(battle.Enemies)){f.CastTime=1000; f.PositionX=f.PositionY=0;}
            foreach(var f in battle.Enemies) f.CharmRemaining=10;
            actor.CastTime=0; actor.Energy=actor.MaxEnergy; actor.UltimateTimer=0; patient.Health=1;
            Check(Mathf.Abs(patient.GetAttribute("HEAL_MOD")-sum)<.0001f,"charmed titans now affect player");
            battle.Enemies[0].Health=0;
            float received=patient.GetAttribute("HEAL_MOD");
            Check(Mathf.Abs(received-(.16f+.022f))<.0001f,"dead titan stops contributing");
            Check(actor.TryGetAbility(450,out var skill),"campaign 450");
            float raw=skill.Number("base_value")+skill.Number("plus_mul")*actor.GetAttribute("MAGIC_STRENGTH");
            float expected=Mathf.Round(Mathf.Round(raw)*(1+received)), first=-1;
            battle.EventRaised+=e=>{if(first<0 && e.Kind==BattleEventKind.Heal && e.SkillId==450 && e.Target==patient) first=e.Amount;};
            Check(battle.TryUseUltimate(45),"campaign heal");
            for(int i=0;i<160 && first<0;i++) battle.Tick(1f/30);
            Check(first==expected,"titan auras reach actual healing");
        }

        public static string Run()
        {
            foreach(bool mirror in new[]{false,true})
            {
                Priestess(14,mirror,false);
                Priestess(15,mirror,false);
                Priestess(15,mirror,true);
            }
            IncomingTitans();
            return "HEALING_BONUS_OK 450 gear and allied/hostile HEAL, plague, 3 titan HEAL_MOD auras, charm, death, both seats, v14";
        }
    }
}
#endif
