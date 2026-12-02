#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatTargetCheck
    {
        static void Require(bool value,string detail)
        {
            if(!value) throw new InvalidOperationException("Combat targets: "+detail);
        }

        static BattleSession Encounter(int actorId,int[] enemyIds,bool arena=false)
        {
            var catalog=FighterCatalog.Load();
            ArenaParty Party(int[] ids) => new ArenaParty {Members=ids.Select(id=>
                new ArenaMember {UnitId=id,Level=20,Rank=1,Stars=1}).ToArray()};
            var wave=new CampaignWave {Id=1,Enemies=enemyIds.Select((id,index)=>
                new CampaignEnemy {UnitId=id,Slot=index+1,Level=20,Stars=1,HealthMultiplier=1,DamageMultiplier=1}).ToArray()};
            var stage=new CampaignStage {Id=83,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{wave}};
            var battle=arena
                ? global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(new[]{actorId}),Party(enemyIds),83)
                : new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{actorId},id=>20);
            var caster=battle.Heroes[0];
            caster.PositionX=caster.PositionY=0;
            caster.Energy=caster.MaxEnergy;
            caster.UltimateTimer=0;
            for(int i=0;i<battle.Enemies.Count;i++)
            {
                var unit=battle.Enemies[i];
                unit.PositionX=25+i*20;
                unit.PositionY=0;
                unit.AttackTimer=unit.GlobalTimer=1000;
            }
            return battle;
        }

        static int Cast(BattleSession battle,int probes=0)
        {
            int recipient=0;
            var caster=battle.Heroes[0];
            battle.EventRaised+=e=>
            {
                if(e.Kind==BattleEventKind.Ultimate && e.Actor==caster && e.Target!=null) recipient=e.Target.UnitId;
            };
            for(int i=0;i<probes;i++) Require(caster.CanUseUltimate,"valid HUD target missing");
            Require(battle.TryUseUltimate(caster.UnitId),"cast rejected for "+caster.UnitId);
            if(battle.ArenaBattle.IsArena) battle.Tick(1f/BattleSession.ArenaTicksPerSecond);
            Require(recipient!=0,"no recipient for "+caster.UnitId);
            return recipient;
        }

        static void CheckEnergyOverflow(float headroom)
        {
            var wave = new CampaignWave { Id = 1, Enemies = new[] { 1, 2, 4 }.Select((id, i) =>
                new CampaignEnemy { UnitId = id, Slot = i + 1, Level = 32, Stars = 1,
                    HealthMultiplier = 1, DamageMultiplier = 1 }).ToArray() };
            var stage = new CampaignStage { Id = 39, TimeoutSeconds = 90, EnergyGainMultiplier = 1, Waves = new[] { wave } };
            var battle = new BattleSession(FighterCatalog.Load(), CampaignCatalog.Load(), stage, new[] { 16 },
                id => 32, id => Array.Empty<int>(), id => 4, (id, skill) => skill == 163 ? 23 : 0);
            var wasp = battle.Heroes[0];
            wasp.PositionX = wasp.PositionY = 0;
            wasp.AttackTimer = 1000;
            wasp.GlobalTimer = 0;
            wasp.Energy = wasp.MaxEnergy - headroom;
            Require(wasp.TryGetAbility(163, out var steal), "energy steal missing");
            steal.CooldownRemaining = 0;
            var initial = new[] { 2f, 40f, 30f };
            for (int i = 0; i < initial.Length; i++)
            {
                var enemy = battle.Enemies[i];
                enemy.PositionX = 40 + i * 15;
                enemy.PositionY = 0;
                enemy.StunRemaining = 60;
                enemy.Energy = initial[i];
            }
            int casts = 0, changes = 0;
            float sum = 0;
            battle.EventRaised += e =>
            {
                if (e.SkillId != 163) return;
                if (e.Kind == BattleEventKind.Attack) casts++;
                if (e.Kind != BattleEventKind.Energy) return;
                changes++;
                sum += e.Amount;
                Require(e.Target == wasp ? e.Amount > 0 : e.Amount < 0, "energy event sign");
            };
            for (int i = 0; i < 100; i++) battle.Tick(1f / 30);
            float lost = 0;
            int affected = 0;
            for (int i = 0; i < initial.Length; i++)
            {
                float expected = Mathf.Min(Mathf.Min(23, initial[i]), headroom - lost);
                Require(Mathf.Approximately(battle.Enemies[i].Energy, initial[i] - expected), "debit exceeds available capacity");
                if (expected > 0) affected++;
                lost += expected;
            }
            Require(casts == 1 && changes == 2 * affected && Mathf.Approximately(sum, 0), "unpaired energy transfer");
            Require(Mathf.Approximately(wasp.Energy, wasp.MaxEnergy - headroom + lost), "Wasp credit differs from debits");
        }

        public static void Run()
        {
            CheckEnergyOverflow(3);
            CheckEnergyOverflow(0);
            CheckEnergyOverflow(50);
            foreach(bool arena in new[]{false,true})
            {
                Require(Cast(Encounter(576,new[]{2,1,4},arena))==1,"tank");
                Require(Cast(Encounter(552,new[]{1,2,45},arena))==45,"doctor");
                Require(Cast(Encounter(584,new[]{1,2,4},arena))==4,"killer");
                Require(Cast(Encounter(512,new[]{1,2,4},arena))==4,"unholy");
                Require(Cast(Encounter(512,new[]{1,2},arena))==1,"nearest without unholy");
                var exchange=Encounter(32,new[]{2,1,45},arena);
                Require(Cast(exchange)==45,"farthest recipient of exchange");
                var smart=Encounter(41,new[]{1,2,45,4},arena);
                var highest=smart.Enemies.OrderByDescending(e=>e.GetAttribute("INTELLIGENCE")).First();
                Require(highest!=smart.Enemies[0] && Cast(smart)==highest.UnitId,"highest intelligence");
                var strongest=Encounter(37,new[]{1,2,4},arena);
                strongest.Enemies[0].Health=10;
                strongest.Enemies[1].Health=25;
                strongest.Enemies[2].Health=50;
                Require(Cast(strongest)==4,"current health with strongest selector");
                var execute=Encounter(28,new[]{1,2,45},arena);
                Require(!execute.Heroes[0].CanUseUltimate,"execute attacks healthy target");
                execute.Enemies[1].Health=execute.Enemies[1].MaxHealth*.15f;
                execute.Enemies[2].Health=execute.Enemies[2].MaxHealth*.05f;
                Require(Cast(execute)==2,"nearest eligible execute target");
                var backup=Encounter(552,new[]{1,2,4},arena);
                var probed=Encounter(552,new[]{1,2,4},arena);
                Require(Cast(backup)==Cast(probed,80),"HUD readiness consumes random numbers");
                if(arena) Require(backup.ArenaBattle.ArenaStateHash()==probed.ArenaBattle.ArenaStateHash(),"random fallback desynchronised");
            }
            var basic=Encounter(46,new[]{1,2,45,4});
            var expected=basic.Enemies.OrderByDescending(e=>e.GetAttribute("INTELLIGENCE")).First();
            int hit=0;
            basic.EventRaised+=e=>{if(e.SkillId==461 && e.Kind==BattleEventKind.Attack) hit=e.Target.UnitId;};
            for(int i=0;i<150 && hit==0;i++) basic.Tick(1f/30);
            Require(hit==expected.UnitId,"basic attack ignored its own selector");

            var hunter=Encounter(657,new[]{1,2,4});
            var source=hunter.Heroes[0];
            var damage=new System.Collections.Generic.Dictionary<int,float>();
            hunter.EventRaised+=e=>{if(e.SkillId==6570 && e.Kind==BattleEventKind.Damage) damage[e.Target.UnitId]=e.Amount;};
            Require(source.TryGetAbility(6570,out var ability),"missing Hunter skill");
            float power=Mathf.Round(ability.Number("base_value")+ability.Number("plus_mul")*source.GetAttribute("MAGIC_STRENGTH"));
            source.AttackTimer=1000;
            Cast(hunter);
            for(int i=0;i<74;i++) hunter.Tick(1f/30);
            Require(damage.Count==3 && damage.Values.All(v=>v==power),"Hunter strike used armour, or missed the party without a healer");

            var cone=Encounter(508,new[]{1,2,4});
            cone.Enemies[0].PositionX=100; // Impact centre.
            cone.Enemies[1].PositionX=120;
            cone.Enemies[2].PositionX=90;
            cone.Enemies[2].PositionY=65;  // Within radius, but behind the impact plane.
            foreach(var enemy in cone.Enemies) enemy.StunRemaining=99;
            var struck=new System.Collections.Generic.HashSet<int>();
            cone.EventRaised+=e=>{if(e.Kind==BattleEventKind.Damage && e.SkillId==5080) struck.Add(e.Target.UnitId);};
            Require(Cast(cone)==1,"half-circle impact centre");
            for(int i=0;i<58;i++) cone.Tick(1f/30);
            Require(struck.SetEquals(new[]{1,2}),"target-centred half-circle also hit behind its centre");
            Debug.Log("COMBAT_TARGET_CHECK_OK campaign and arena selectors, basic attack, pure damage, deterministic fallback");
        }
    }

    internal sealed class CombatTargetCheckComponent
    {

        readonly CampaignPlayerCheck core;
        internal CombatTargetCheckComponent(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator CombatTargetsScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Inventory");
            CombatTargetCheck.Run();
            CombatDevourCheck.Run();
            Debug.Log("COMBAT_DEVOUR_CHECK_OK campaign and both arena sides");
            CombatChainCheck.Run();
        }
    }
}
#endif
