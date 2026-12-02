#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatVampireTouchCheck
    {
        const int Venom = 580, Touch = 5804;

        public static void Run()
        {
            var catalog = FighterCatalog.Load();
            foreach (bool mirror in new[] { false, true })
            {
                CheckRecipients(catalog, mirror, 41);
                CheckRecipients(catalog, mirror, 42);
                CheckSummon(catalog, mirror);
            }
            CheckMonster(catalog);
            foreach (var settings in new[] { (24,7,70,41), (25,6,70,41), (25,7,70,40), (25,7,40,0), (25,7,70,0) })
            {
                var battle = Encounter(catalog, false, settings.Item1, settings.Item2, settings.Item3, settings.Item4);
                var owner = battle.Heroes[0];
                Require(owner.DeathEffect == null, "passive gate");
                Require(owner.AutomaticAbilities.Any(a => a.SkillId == Touch) == (settings.Item1 == 24),
                    "historical automatic slot");
                var log = new List<BattleEvent>();
                battle.EventRaised += log.Add;
                Strike(battle, battle.Heroes[1], battle.Enemies[1]);
                Require(log.All(e => e.SkillId != Touch), "ineligible enemy death must have no effect");
            }
        }

        static BattleSession Encounter(FighterCatalog catalog, bool mirror, int version=25, int rank=7, int level=70,
            int skillLevel=41, uint seed=5804)
        {
            ArenaMember Member(int id) => new ArenaMember { UnitId=id, Rank=rank, Level=level, Stars=4,
                Skills=id==Venom ? new[] { new ArenaSkillLevel { SkillId=Touch, Level=skillLevel } } :
                    Array.Empty<ArenaSkillLevel>() };
            ArenaParty Team(params int[] ids) => new ArenaParty { Members=ids.Select(Member).ToArray() };
            var own=Team(Venom,1,4,2);
            var enemy=Team(518,1,8);
            return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirror?enemy:own,mirror?own:enemy,seed,90,16,version);
        }

        static void CheckRecipients(FighterCatalog catalog, bool mirror, int level)
        {
            var seen = new HashSet<int>();
            for (uint seed=1; seed<=5; seed++)
            {
                var battle=Encounter(catalog,mirror,skillLevel:level,seed:seed);
                var a=mirror?battle.Enemies:battle.Heroes;
                var b=mirror?battle.Heroes:battle.Enemies;
                var owner=a[0];
                Require(owner.DeathEffect?.Ability.Level==level && !owner.AutomaticAbilities.Any(x=>x.SkillId==Touch),
                    "actual route");
                foreach(var hero in a) hero.Health=hero.MaxHealth/2;
                var log=new List<BattleEvent>();
                battle.EventRaised+=log.Add;
                Strike(battle,a[1],b[1]);
                var heals=log.Where(e=>e.Kind==BattleEventKind.Heal && e.SkillId==Touch).ToList();
                Require(heals.Count==2 && heals.Select(e=>e.Target).Distinct().Count()==2 &&
                    heals.All(e=>e.Actor==owner && a.Contains(e.Target) && e.Target.IsAlive &&
                        e.Amount==3+100*(level-1)), "two distinct actual heals with level growth");
                foreach(var heal in heals) seen.Add(heal.Target.Slot);
                Require(log.FindIndex(e=>e.Kind==BattleEventKind.Death && e.Target==b[1]) < log.IndexOf(heals[0]) &&
                    !log.Any(e=>e.Kind==BattleEventKind.Attack && e.SkillId==Touch), "event order and no cast");
                log.Clear();
                Strike(battle,b[2],a[3]);
                Require(log.All(e=>e.SkillId!=Touch), "allied hero death");
                Strike(battle,b[2],a[2]);
                Require(log.All(e=>e.SkillId!=Touch), "second allied death");
                owner.Health=owner.MaxHealth-1;
                a[1].Health=a[1].MaxHealth-2;
                log.Clear();
                Strike(battle,a[1],b[2]);
                var capped=log.Where(e=>e.Kind==BattleEventKind.Heal && e.SkillId==Touch).ToArray();
                Require(capped.Length==2 && capped.All(e=>e.Amount==(e.Target==owner?1:2)) &&
                    owner.Health==owner.MaxHealth && a[1].Health==a[1].MaxHealth,"only living recipients and exact HP cap");
                log.Clear();
                Strike(battle,b[0],owner);
                Require(log.All(e=>e.SkillId!=Touch),"owner cannot heal on own death");
                Strike(battle,a[1],b[0]);
                Require(log.All(e=>e.SkillId!=Touch),"dead observer cannot heal");
            }
            Require(seen.Count>2,"random selector changes recipients across seeds");
        }

        static void CheckSummon(FighterCatalog catalog, bool mirror)
        {
            var battle=Encounter(catalog,mirror);
            var a=mirror?battle.Enemies:battle.Heroes;
            var b=mirror?battle.Heroes:battle.Enemies;
            var king=b[0];
            foreach(var f in a.Concat(b))
            {
                f.PositionX=(f.IsEnemy?1:-1)*80; f.PositionY=0;
                f.AttackTimer=100;
                f.StunRemaining=f==king?0:100;
                foreach(var ability in f.AutomaticAbilities)
                    ability.CooldownRemaining=ability.SkillId==5182?0:100;
            }
            king.GlobalTimer=0;
            battle.ArenaBattle.AdvanceArenaTo(30);
            var skeleton=b.First(f=>f.IsSummon);
            var log=new List<BattleEvent>();
            battle.EventRaised+=log.Add;
            Strike(battle,a[1],skeleton);
            Require(log.Any(e=>e.Kind==BattleEventKind.Death && e.Target==skeleton) &&
                log.All(e=>e.SkillId!=Touch), "summon death excluded");
        }

        static void CheckMonster(FighterCatalog catalog)
        {
            CampaignEnemy Spawn(int id,int slot) => new CampaignEnemy { UnitId=id, Slot=slot, Stars=1,
                Level=1, HealthMultiplier=1, DamageMultiplier=1 };
            var stage=new CampaignStage { Id=1, TimeoutSeconds=60, EnergyGainMultiplier=1,
                Waves=new[] { new CampaignWave { Enemies=new[] { Spawn(108,1), Spawn(1,2) } } } };
            var battle=new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{Venom,1},_=>70,
                _=>Array.Empty<int>(),_=>7,(_,skill)=>skill==Touch?41:-1);
            var log=new List<BattleEvent>();battle.EventRaised+=log.Add;
            Strike(battle,battle.Heroes[1],battle.Enemies[0]);
            Require(battle.Enemies[0].Definition.UnitType!=1 && log.All(e=>e.SkillId!=Touch),"normal monster death excluded");
            foreach(var ally in battle.Heroes) ally.Health=ally.MaxHealth-3;
            Strike(battle,battle.Heroes[1],battle.Enemies[1]);
            Require(log.Count(e=>e.Kind==BattleEventKind.Heal && e.SkillId==Touch && e.Amount==3)==2,
                "campaign hero death");
        }

        static void Strike(BattleSession battle,BattleFighter striker,BattleFighter victim)
        {
            foreach(var f in battle.Heroes.Concat(battle.Enemies))
            {
                f.PositionX=f.IsEnemy?160:-160;f.PositionY=0;f.CastTime=100;f.StunRemaining=100;
            }
            victim.Health=1;victim.PositionX=striker.IsEnemy?-4:4;
            striker.PositionX=striker.StunRemaining=striker.CastTime=striker.GlobalTimer=striker.AttackTimer=0;
            foreach(var ability in striker.AutomaticAbilities) ability.CooldownRemaining=100;
            for(int i=0;i<180 && victim.IsAlive;i++) battle.Tick(1f/30);
            Require(!victim.IsAlive && striker.IsAlive,"normal lethal contact "+striker.UnitId+" -> "+victim.UnitId);
        }

        static void Require(bool ok,string message)
        {
            if(!ok) throw new InvalidOperationException("Vampire Touch: "+message);
        }
    }
}
#endif
