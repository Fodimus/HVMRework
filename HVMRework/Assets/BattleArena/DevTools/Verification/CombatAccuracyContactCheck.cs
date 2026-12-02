#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatAccuracyContactCheck
    {
        // First xorshift value is 270369 / 2^32. A positive dodge advantage in these fixtures will miss.
        const uint Seed = 0x85ebca6a;

        static void Require(bool condition, string detail)
        {
            if (!condition) throw new InvalidOperationException("Accuracy contact: " + detail);
        }

        static ArenaMember Hero(int id, int rank=1, int level=41) => new ArenaMember {UnitId=id,Rank=rank,Level=level};

        static void Prime(BattleSession battle, BattleFighter source, int skill, float distance)
        {
            foreach (var unit in battle.Heroes.Concat(battle.Enemies))
            {
                unit.PositionX = unit.IsEnemy ? distance + (unit.Slot-1)*1000 : -(unit.Slot-1)*1000;
                unit.PositionY=0;
                unit.CastTime=1000;
            }
            source.PositionX=source.PositionY=source.CastTime=source.GlobalTimer=0;
            source.AttackTimer=1000;
            foreach (var ability in source.AutomaticAbilities) ability.CooldownRemaining=ability.SkillId==skill?0:1000;
        }

        static void Projectile(bool hasHit, bool killDodge, bool killCaster=false, bool charmCaster=false, bool killHit=false)
        {
            var attacker=Hero(10,2);
            attacker.Skills=new[]{new ArenaSkillLevel {SkillId=102,Level=5}};
            var allies=new ArenaParty {Members=new[]{attacker,Hero(621,hasHit?7:1),Hero(4)}};
            var foes=new ArenaParty {Members=new[]{Hero(1,1,5),Hero(591,7)}};
            var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),allies,foes,Seed,healthMultiplier:12);
            var source=battle.Heroes[0]; var target=battle.Enemies[0];
            Prime(battle,source,102,210);
            var trace=new List<BattleEvent>();
            battle.EventRaised+=e=>{ if(e.SkillId==102 && e.Actor==source) trace.Add(e); };
            battle.ArenaBattle.AdvanceArenaTo(25);
            var shot=trace.Single(e=>e.Kind==BattleEventKind.ProjectileLaunched).Projectile;
            Require(shot.IsFlying && shot.Target==target && shot.LaunchTick==25 && target.GetAlliedAuraBonus("DODGE")==43,"102 launched");
            Require((shot.HitRating>=target.GetAttribute("DODGE"))==hasHit,"opposing launch ratings");
            if (killHit) battle.Heroes[1].Health=0;
            if (killCaster) source.Health=0;
            if (charmCaster) source.CharmRemaining=10;
            if (killDodge) battle.Enemies[1].Health=0;
            if (hasHit && (killCaster||charmCaster||killHit))
                Require(shot.HitRating>source.GetAttribute("HIT"),"release no longer matches current caster");
            battle.ArenaBattle.AdvanceArenaTo(33);
            Require(shot.IsFlying && target.Health==target.MaxHealth,"no early contact");
            battle.ArenaBattle.AdvanceArenaTo(34);
            bool hit=hasHit||killDodge;
            Require(!shot.IsFlying && trace.Any(e=>e.Kind==BattleEventKind.Miss && e.Target==target && e.Projectile==shot)==!hit,"miss at contact");
            Require(trace.Count(e=>e.Kind==BattleEventKind.Damage && e.Target==target)==(hit?1:0) &&
                trace.Count(e=>e.Kind==BattleEventKind.Stun && e.Target==target)==(hit?1:0) &&
                (target.Health<target.MaxHealth)==hit && (target.StunRemaining==1)==hit,"102 damage and stun");
        }

        static void NoKnockback()
        {
            var sourceParty=new ArenaParty {Members=new[]{Hero(44,4)}};
            var foes=new ArenaParty {Members=new[]{Hero(1,1,1),Hero(591,7)}};
            var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),sourceParty,foes,Seed,healthMultiplier:12);
            var source=battle.Heroes[0]; var target=battle.Enemies[0];
            Prime(battle,source,443,70);
            var events=new List<BattleEventKind>();
            battle.EventRaised+=e=>{if(e.SkillId==443 && e.Target==target) events.Add(e.Kind);};
            battle.ArenaBattle.AdvanceArenaTo(37);
            Require(events.Contains(BattleEventKind.Miss) && !events.Contains(BattleEventKind.Knockback) &&
                !events.Contains(BattleEventKind.Damage) && !events.Contains(BattleEventKind.Stun) &&
                target.PositionX==70 && target.Displacement==null && target.StunRemaining==0, "443 miss prevents push, stun, damage");
        }

        // Read-only probe of the real combat stream: no test-only random source, or value written to gameplay.
        static readonly FieldInfo RandomStream = typeof(BattleSession).GetField("accuracyState",BindingFlags.Instance|BindingFlags.NonPublic);
        static uint Stream(BattleSession battle) => (uint)RandomStream.GetValue(battle);
        static readonly FieldInfo CriticalRandom = typeof(BattleSession).GetField("criticalState",BindingFlags.Instance|BindingFlags.NonPublic);

        static void NoRoll(int skill, int immunity)
        {
            CampaignEnemy Enemy(int id,int slot) => new CampaignEnemy {UnitId=id,Slot=slot,Level=21,Stars=1,
                HealthMultiplier=1,DamageMultiplier=1,FixedStats=new EnemyStatOverride {Health=10000,Attack=10,Magic=10,AbilityLevel=21}};
            var stage=new CampaignStage {Id=913,TimeoutSeconds=90,EnergyGainMultiplier=1,
                Waves=new[]{new CampaignWave {Id=1,TrialImmuneDamageType=immunity, Enemies=new[]{Enemy(116,1),Enemy(6008,2)}}}};
            var battle=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{skill/10,4},_=>41,
                _=>Array.Empty<int>(),_=>4,(_,id)=>id==skill?5:0,encounterSeed:Seed);
            var source=battle.Heroes[0]; var target=battle.Enemies[0];
            Prime(battle,source,skill,skill==102?210:35);
            Require(source.GetAttribute("HIT")<target.GetAttribute("DODGE"),"physical contact would roll");
            var events=new List<BattleEvent>();
            battle.EventRaised+=e=>{
                if(e.Actor!=source || e.SkillId!=skill) return;
                if(e.Kind==BattleEventKind.Attack || e.Kind==BattleEventKind.Ultimate) source.CastTime=1000;
                if(e.Target==target) events.Add(e);
            };
            uint before=Stream(battle);
            uint criticalBefore=(uint)CriticalRandom.GetValue(battle);
            int ticks=skill==102?40:380;
            for(int i=0;i<ticks;i++) battle.Tick(1f/30);
            Require(Stream(battle)==before && !events.Any(e=>e.Kind==BattleEventKind.Miss),"RNG advanced on immunity or DoT "+skill);
            Require((uint)CriticalRandom.GetValue(battle)==criticalBefore && !events.Any(e=>e.IsCritical),
                "critical roll on immunity or periodic damage "+skill);
            if (skill==102)
                Require(events.Count(e=>e.Kind==BattleEventKind.Absorb && !e.IsPeriodic)==1 && target.Health==target.MaxHealth,"immune direct 102");
            else if (immunity==1)
                Require(events.Count(e=>e.Kind==BattleEventKind.Absorb && e.IsPeriodic)==10 && target.Health==target.MaxHealth,"immune physical DoT 282");
            else
            {
                var ticksTaken=events.Where(e=>e.Kind==BattleEventKind.PeriodicDamage).ToArray();
                Require(ticksTaken.Length==10 && Math.Abs(target.MaxHealth-target.Health-ticksTaken.Sum(e=>e.Amount))<.01f,"ten physical DoT ticks");
            }
        }

        public static string Run()
        {
            Projectile(false,false);
            Projectile(false,true);
            Projectile(true,false,killHit:true);
            Projectile(true,false,killCaster:true);
            Projectile(true,false,charmCaster:true);
            NoKnockback();
            NoRoll(102,1);
            NoRoll(282,0);
            NoRoll(282,1);
            return "102 launch 25/contact 34: snapshotted hit after death/charm/aura loss, live dodge, stun only on hit; 443 miss prevents push and stun; direct immunity and ten physical DoT ticks preserve RNG";
        }
    }
}
#endif
