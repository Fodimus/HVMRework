#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatLifeStealCheck
    {
        const string Rating="VAMPIREV";
        internal static ArenaMember Hero(int id,int rank=1,int level=80)=>new ArenaMember {UnitId=id,Level=level,Rank=rank};
        internal static ArenaParty Party(params ArenaMember[] heroes)=>new ArenaParty {Members=heroes};
        static ArenaPetBond Mortik(int level)=>new ArenaPetBond {PetId=5168,PetLevel=130,PetRank=12,Level=level};
        internal static BattleSession Duel(ArenaParty a,ArenaParty b,int version=15,uint seed=19)=>
            global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),a,b,seed,healthMultiplier:15,rulesVersion:version);
        internal static void Check(bool ok,string text)
        {
            if (!ok) throw new InvalidOperationException("Life steal: "+text);
        }
        internal static void Near(float actual,float expected,string detail)=>Check(Math.Abs(actual-expected)<.01f,$"{detail}: {actual} vs {expected}");

        internal static void SetCast(BattleSession fight,BattleFighter actor,BattleFighter target,int skill,float spacing=45)
        {
            foreach(var unit in fight.Heroes.Concat(fight.Enemies))
            {
                unit.CastTime=1000; unit.PositionX=4000*unit.Slot; unit.PositionY=0;
            }
            actor.PositionX=actor.PositionY=0; actor.CastTime=actor.GlobalTimer=0;
            target.PositionX=spacing;
            actor.AttackTimer=actor.Definition.BasicSkillId==skill?0:1000;
            foreach(var ability in actor.AutomaticAbilities) ability.CooldownRemaining=ability.SkillId==skill?0:1000;
            if (actor.UltimateSkillId!=skill) return;
            actor.UltimateTimer=0; actor.Energy=actor.MaxEnergy;
            bool accepted=fight.ArenaBattle.IsArena?fight.ArenaBattle.QueueArenaUltimate(1,actor.IsEnemy?1:0,actor.UnitId):fight.TryUseUltimate(actor.UnitId);
            Check(accepted,"manual command "+skill);
        }

        internal static void Step(BattleSession fight,int ticks)
        {
            if(fight.ArenaBattle.IsArena) fight.ArenaBattle.AdvanceArenaTo(fight.ArenaBattle.CurrentTick+ticks);
            else for(int i=0;i<ticks;i++) fight.Tick(1f/30);
        }

        static void Sources()
        {
            var group=Party(Hero(68,12),Hero(19,4),Hero(589,7),Hero(594,7),Hero(4));
            var other=Party(Hero(1),Hero(610,7),Hero(620,7));
            var current=Duel(group,other); var old=Duel(group,other,14);
            Near(current.Heroes[0].GetAlliedAuraBonus(Rating),64+6.3f+40.3f+40.3f,"light");
            Near(current.Heroes[4].GetAlliedAuraBonus(Rating),32+6.3f+40.3f+40.3f,"other");
            Near(current.Enemies[0].GetAlliedAuraBonus(Rating),50+60,"second team");
            Near(old.Heroes[4].GetAlliedAuraBonus(Rating),0,"v14 old aura branch");
            current.Heroes[0].CharmRemaining=9;
            Near(current.Enemies[0].GetAlliedAuraBonus(Rating),110+64,"charm recipient light");
            current.Heroes[0].Health=0;
            Near(current.Enemies[0].GetAlliedAuraBonus(Rating),110,"death");
            var physician=Duel(Party(Hero(696,7),Hero(1),Hero(4)),Party(Hero(1),Hero(4)));
            Near(physician.Heroes[1].GetAlliedAuraBonus(Rating),60,"6964 applies to light");
            Near(physician.Heroes[2].GetAlliedAuraBonus(Rating),0,"6964 tag");
            Near(physician.Enemies[0].GetHostileAuraPenalty("HEAL_MOD"),-.9f,"6964 hostile half");
            physician.Heroes[0].CharmRemaining=3;
            Near(physician.Enemies[0].GetAlliedAuraBonus(Rating),60,"6964 moved side");
            Near(physician.Heroes[1].GetHostileAuraPenalty("HEAL_MOD"),-.9f,"6964 moved debuff");
            physician.Heroes[0].Health=0;
            Near(physician.Enemies[0].GetAlliedAuraBonus(Rating),0,"6964 dead");
            var owner=Hero(19,4); owner.Equipment=new[]{0,0,0,179}; owner.PetBond=Mortik(41);
            var geared=Duel(Party(owner,Hero(519,7)),Party(Hero(4)));
            Near(geared.Heroes[0].GetAttribute(Rating),15+41+6.3f,"rank 4 + book + bond + own aura");
            var promoted=Hero(19,10); promoted.Equipment=new[]{0,351};promoted.PetBond=Mortik(41);
            Near(Duel(Party(promoted),other).Heroes[0].GetAttribute(Rating),51+25+41+6.3f,"rank 10 + helmet + bond + own aura");
            Near(geared.Heroes[1].GetPersonalPassiveBonus(Rating),132,"5194 at level 41");
            foreach(var bad in new[]{Hero(519,6),Hero(519,7,40)})
                Near(Duel(Party(bad),other).Heroes[0].GetPersonalPassiveBonus(Rating),0,"rank / level");
            var locked=Hero(589,7); locked.Skills=new[]{new ArenaSkillLevel {SkillId=5894,Level=0}};
            Near(Duel(Party(locked),other).Heroes[0].GetAlliedAuraBonus(Rating),0,"unlearned aura");

            CampaignEnemy Enemy(int id,int slot)=>new CampaignEnemy {UnitId=id,Slot=slot,Level=21,Stars=1,HealthMultiplier=2,DamageMultiplier=1,
                FixedStats=new EnemyStatOverride {Health=10000,Attack=20,AbilityLevel=21}};
            var stage=new CampaignStage {Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{new CampaignWave{
                Enemies=new[]{Enemy(6003,1),Enemy(6007,2),Enemy(6021,3),Enemy(6038,4)}},new CampaignWave{Enemies=new[]{Enemy(1,1)}}}};
            var campaign=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{4});
            Near(campaign.Enemies[1].GetPersonalPassiveBonus(Rating),21,"60072 in campaign");
            Near(campaign.Enemies[1].GetAlliedAuraBonus(Rating),6+10.00125f+95,"three titan auras in campaign");
            foreach(var unit in campaign.Enemies) unit.Health=0;
            Step(campaign,1);
            Near(campaign.Enemies[0].GetAlliedAuraBonus(Rating),0,"next wave");
            var catalog=FighterCatalog.Load();
            Check(catalog.TryGetFighter(5019,out var boss),"boss 5019");
            foreach(int rank in new[]{1,4})
            {
                var monster=new BattleFighter(catalog,boss,1,21,1,true,false,0,1,1,null,default,null,rank);
                Near(monster.EmittedAuraValue,rank==4?6.3f:0,"boss 50194 monster rank");
            }
        }

        static void Contact(int version,int hpDeficit=1000,float shield=0,float victimHp=0,bool healPenalty=false,bool forceCritical=false)
        {
            var raven=Hero(4); raven.PetBond=Mortik(100);
            var b=Duel(Party(raven),healPenalty?Party(Hero(1),Hero(696,7)):Party(Hero(1)),version,forceCritical?0xc2b2ae34u:19u);
            var source=b.Heroes[0]; var target=b.Enemies[0];
            SetCast(b,source,target,41);
            source.Health=source.MaxHealth-hpDeficit;
            float start=source.Health;
            target.PhysicalShield=shield; target.ShieldRemaining=60;
            if(victimHp>0) target.Health=victimHp;
            float before=target.Health;
            var events=new List<BattleEvent>();
            b.EventRaised+=e=>{ if(e.Actor==source && e.SkillId==41) events.Add(e); };
            for(int i=0;i<90 && !events.Any(e=>e.Kind==BattleEventKind.Damage);i++) Step(b,1);
            var damage=events.Single(e=>e.Kind==BattleEventKind.Damage);
            if(forceCritical) Check(damage.IsCritical,"confirmed critical contact");
            Near(damage.Amount,before-target.Health,"actual lost HP");
            if(shield>0) Check(events.Any(e=>e.Kind==BattleEventKind.Absorb),"shield contact");
            float expected=version<15?0:Mathf.Round(damage.Amount*.25f);
            if(healPenalty) expected=Mathf.Round(expected*.1f);
            expected=Math.Min(expected,hpDeficit);
            var heals=events.Where(e=>e.IsLifeSteal).ToArray();
            Near(source.Health-start,expected,"real HP");
            Check(heals.Length==(expected>0?1:0),"zero/duplicate");
            if(expected>0)
            {
                Check(heals[0].Kind==BattleEventKind.Heal && heals[0].Actor==heals[0].Target && heals[0].Target==source,"single heal marked");
                Near(heals[0].Amount,expected,"heal amount");
                Check(events.IndexOf(heals[0])>events.IndexOf(damage),"event follows dealt damage");
            }
        }

        static void Projectile(bool killSource)
        {
            var b=Duel(Party(Hero(10,2),Hero(620,7),Hero(4)),Party(Hero(1)));
            var actor=b.Heroes[0]; var target=b.Enemies[0];
            SetCast(b,actor,target,102,210);
            actor.Health=actor.MaxHealth/2;
            float starting=actor.Health, lost=0, healed=0;
            b.EventRaised+=e=>{
                if(e.Actor!=actor || e.SkillId!=102)return;
                if(e.Kind==BattleEventKind.Damage) lost=e.Amount;
                if(e.IsLifeSteal)healed+=e.Amount;
            };
            Step(b,25);
            var shot=b.ProjectilesPartComponent.Projectiles.Single();
            float launch=actor.GetAttribute(Rating);
            Near(shot.LifeStealRating,launch,"snapshot");
            b.Heroes[1].Health=0;
            if(killSource)actor.Health=0;
            Check(launch>actor.GetAttribute(Rating),"aura no longer live");
            Step(b,9);
            Check(lost>0 && !shot.IsFlying,"projectile contacted after source/aura loss");
            float expected=killSource?0:Mathf.Round(lost*global::BattleArena.Combat.LifeStealPart.LifeStealFraction(launch,100));
            Near(healed,expected,"snapshot or dead source");
            Near(actor.Health,killSource?0:starting+expected,"surviving projectile");
        }

        static void Exclusions()
        {
            var raven=Hero(4); raven.PetBond=Mortik(100);
            var missed=Duel(Party(raven),Party(Hero(1),Hero(591,7)),seed:0x85ebca6a);
            var rogue=missed.Heroes[0]; rogue.Health=100;
            bool miss=false,drained=false;
            missed.EventRaised+=e=>{if(e.Actor==rogue && e.SkillId==41){miss|=e.Kind==BattleEventKind.Miss;drained|=e.IsLifeSteal;}};
            SetCast(missed,rogue,missed.Enemies[0],41);
            for(int i=0;i<90&&!miss;i++)Step(missed,1);
            Check(miss && !drained && rogue.Health==100,"evaded physical attack");
            var stage=new CampaignStage {Id=1,EnergyGainMultiplier=1,TimeoutSeconds=90,Waves=new[]{
                new CampaignWave {TrialImmuneDamageType=1,Enemies=new[]{new CampaignEnemy {UnitId=116,Slot=1,Level=60,
                    Stars=5,HealthMultiplier=10,DamageMultiplier=1}}}}};
            var trial=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{4},_=>80,petBondByHero:_=>Mortik(100));
            var trialHero=trial.Heroes[0];trialHero.Health=100;bool absorbed=false;
            trial.EventRaised+=e=>{if(e.Actor==trialHero && e.SkillId==41){absorbed|=e.Kind==BattleEventKind.Absorb;drained|=e.IsLifeSteal;}};
            SetCast(trial,trialHero,trial.Enemies[0],41);
            for(int i=0;i<90&&!absorbed;i++)Step(trial,1);
            Check(absorbed && !drained && trialHero.Health==100,"physical immunity");
            var magic=Duel(Party(Hero(618,4),Hero(620,7)),Party(Hero(1)));
            var mage=magic.Heroes[0];mage.Health=100;float magicLoss=0,magicHeal=0;
            magic.EventRaised+=e=>{if(e.Actor==mage && e.SkillId==6182){
                if(e.Kind==BattleEventKind.Damage)magicLoss=e.Amount;
                if(e.IsLifeSteal)magicHeal=e.Amount;}};
            SetCast(magic,mage,magic.Enemies[0],6182);
            for(int i=0;i<120&&magicLoss==0;i++)Step(magic,1);
            Check(magicLoss>0 && magicHeal>0,"real magic contact 6182");
            Near(magicHeal,Mathf.Round(magicLoss*global::BattleArena.Combat.LifeStealPart.LifeStealFraction(mage.GetAttribute(Rating),200)),"magic coefficient 200");
            var subject=Hero(18,1); var other=Party(Hero(1));
            var b=Duel(Party(subject,Hero(620,7)),other);
            var caster=b.Heroes[0]; var target=b.Enemies[0]; caster.Health=100;
            var events=new List<BattleEvent>();
            b.EventRaised+=e=>{if(e.Actor==caster && e.SkillId==180)events.Add(e);};
            SetCast(b,caster,target,180);
            for(int i=0;i<150 && !events.Any(e=>e.Kind==BattleEventKind.Heal);i++)Step(b,1);
            var heal=events.Single(e=>e.Kind==BattleEventKind.Heal);
            Near(heal.Amount,events.Single(e=>e.Kind==BattleEventKind.Damage).Amount,"intrinsic 180");
            Check(!heal.IsLifeSteal,"180 double counted");
            var dot=Duel(Party(Hero(28,4),Hero(620,7)),other);
            var poison=dot.Heroes[0];poison.Health=100;
            int ticks=0,steals=0;
            dot.EventRaised+=e=>{if(e.Actor!=poison || e.SkillId!=282)return;if(e.Kind==BattleEventKind.PeriodicDamage)ticks++;if(e.IsLifeSteal)steals++;};
            SetCast(dot,poison,dot.Enemies[0],282);
            Step(dot,330);
            Check(ticks>0 && steals==0,"periodic HP loss is not life steal");
        }

        public static string Run()
        {
            Near(global::BattleArena.Combat.LifeStealPart.LifeStealFraction(100,100),.25f,"curve"); Near(global::BattleArena.Combat.LifeStealPart.LifeStealFraction(100,200),.5f,"coefficient");
            Near(global::BattleArena.Combat.LifeStealPart.LifeStealFraction(10000,700),1,"bounded"); Near(global::BattleArena.Combat.LifeStealPart.LifeStealFraction(10,0),0,"zero coefficient");
            Sources(); Contact(14); Contact(15); Contact(15,0); Contact(15,4);
            Contact(15,1000,35); Contact(15,1000,100000); Contact(15,1000,victimHp:15); Contact(15,1000,victimHp:1);
            Contact(15,1000,healPenalty:true); Contact(15,forceCritical:true); Projectile(false); Projectile(true); Exclusions();
            return "LIFESTEAL_OK actual contact, rank/gear/bond, 685/6964 tags, v14, death/charm, boss and titan waves, shields, overkill, heal cap, antiheal, expired projectile aura, 180 and periodic exclusions";
        }
    }
}
#endif
