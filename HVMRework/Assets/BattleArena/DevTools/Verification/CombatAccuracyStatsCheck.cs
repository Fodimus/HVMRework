#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatAccuracyStatsCheck
    {
        static ArenaMember Hero(int id, int rank = 1, int level = 80, int skill = 0, int learned = 0)
        {
            var hero = new ArenaMember { UnitId = id, Rank = rank, Level = level };
            if (skill != 0) hero.Skills = new[] { new ArenaSkillLevel { SkillId = skill, Level = learned } };
            return hero;
        }

        static BattleSession Arena(int version, ArenaMember[] left, params ArenaMember[] right) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(), new ArenaParty { Members = left }, new ArenaParty { Members = right },
                6161, rulesVersion: version);

        static void Near(float actual, float expected, string what)
        {
            if (Math.Abs(actual - expected) > .0002f)
                throw new InvalidOperationException($"Accuracy stats {what}: expected {expected}, got {actual}");
        }

        public static string Run()
        {
            var oldSources = new[] { Hero(1,12), Hero(26,12), Hero(48,12), Hero(508,12), Hero(2) };
            var current = Arena(13, oldSources, Hero(507,12), Hero(550,7));
            var old = Arena(12, oldSources, Hero(507,12), Hero(550,7));
            // One unit of each published tag, plus an elf receiving both secondary values.
            float[] hit = {20,20,60,40,20}, dodge = {61,96,31,31,31};
            for (int i = 0; i < hit.Length; i++)
            {
                var unit = current.Heroes[i];
                Near(unit.GetAlliedAuraBonus("HIT"), hit[i], $"tag hit {unit.UnitId}");
                Near(unit.GetAlliedAuraBonus("DODGE"), dodge[i], $"tag dodge {unit.UnitId}");
                Near(unit.GetHostileAuraPenalty("DODGE"), -2, "5075 signed at L61");
                Near(unit.GetAttribute("DODGE") - old.Heroes[i].GetAttribute("DODGE"),
                    dodge[i] - 2 + (unit.UnitId == 508 ? 41 : 0), $"total dodge {unit.UnitId}");
            }
            Near(current.Enemies[1].GetPersonalPassiveBonus("HIT"), 46, "5504 L41");
            Near(current.Enemies[0].GetHostileAuraPenalty("DODGE"), 0, "source's own side");
            Near(old.Enemies[1].GetPersonalPassiveBonus("HIT"), 0, "pre-v13 personal");
            current.Heroes[0].CharmRemaining = 2;
            Near(current.Heroes[4].GetAlliedAuraBonus("DODGE"), 0, "charm moves the source");
            Near(current.Enemies[0].GetAlliedAuraBonus("DODGE"), 31, "old opponent becomes ally");
            current.Heroes[0].Health = 0;
            Near(current.Enemies[0].GetAlliedAuraBonus("DODGE"), 0, "dead live source");

            var single = new[] { Hero(4) };
            var personal = new (int unit, int rank, string stat, float value)[] {
                (502,12,"HIT",24.4f),(550,7,"HIT",46),(503,7,"DODGE",45),(508,7,"DODGE",41),
                (513,7,"DODGE",25),(518,7,"DODGE",25),(583,7,"DODGE",43),(588,7,"DODGE",41)
            };
            foreach (var row in personal)
                Near(Arena(13,single,Hero(row.unit,row.rank)).Enemies[0].GetPersonalPassiveBonus(row.stat), row.value, $"personal {row.unit}");
            var allied = new (int id,string stat,float value)[] { (546,"HIT",28),(556,"HIT",25),(560,"HIT",44),
                (591,"DODGE",43),(606,"HIT",44),(621,"HIT",50),(635,"HIT",45),(647,"HIT",45),(662,"HIT",43) };
            foreach (var row in allied)
                Near(Arena(13,single,Hero(row.id,7),Hero(4)).Enemies[1].GetAlliedAuraBonus(row.stat),row.value,$"all allies {row.id}");

            var persistent = Arena(13,single,Hero(603,12),Hero(4));
            var moonTarget = persistent.Enemies[1];
            float moonBaseline = Arena(12,single,Hero(603,12),Hero(4)).Enemies[1].GetAttribute("DODGE");
            persistent.Enemies[0].Health = 0;
            Near(moonTarget.GetAttribute("DODGE") - moonBaseline,61,"6035 remains after source death");
            var growth = Arena(13,single,Hero(508,12,80,5085,71),Hero(7),Hero(4));
            Near(growth.Enemies[1].GetAlliedAuraBonus("HIT"),46,"tagged leveled skill");
            Near(growth.Enemies[2].GetAlliedAuraBonus("HIT"),23,"second leveled channel");
            foreach (var locked in new[] { Hero(550,6), Hero(550,7,40), Hero(550,7,80,5504,40), Hero(550,7,80,5504,0) })
                Near(Arena(13,single,locked).Enemies[0].GetPersonalPassiveBonus("HIT"),0,"personal rank/level/learned gate");
            foreach (var locked in new[] { Hero(1,11), Hero(1,12,60), Hero(1,12,80,15,60), Hero(1,12,80,15,0) })
                Near(Arena(13,single,locked).Enemies[0].GetAlliedAuraBonus("DODGE"),0,"allied rank/level/learned gate");
            VerifyCampaign();
            VerifyMoonlightHeal();
            return "v13 accuracy sources: 9 personal, 15 live allied, 2 hostile, 1 encounter bonus; tags, learned levels, sides, death/charm, campaign waves, 6030 heal 40/18050/18350 and v12 verified";
        }

        static void VerifyMoonlightHeal()
        {
            foreach (int version in new[] {12,13})
            foreach (int support in new[] {0,61,62})
            {
                var caster=Hero(603,12);
                caster.Skills=new[]{new ArenaSkillLevel {SkillId=6030,Level=2},new ArenaSkillLevel {SkillId=6035,Level=support}};
                var left = new ArenaParty {Members=new[]{caster,Hero(4)}};
                var right = new ArenaParty {Members=new[]{Hero(1)}};
                var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),left,right,6030,healthMultiplier:30,rulesVersion:version);
                var moon = fight.Heroes[0]; var recipient=fight.Heroes[1]; var enemy=fight.Enemies[0];
                moon.PositionX=moon.PositionY=moon.UltimateTimer=moon.GlobalTimer=0;
                moon.AttackTimer=1000;
                foreach (var ability in moon.AutomaticAbilities) ability.CooldownRemaining=1000;
                recipient.CastTime=enemy.CastTime=1000;
                recipient.PositionX=45; recipient.PositionY=0; enemy.PositionX=110; enemy.PositionY=0;
                recipient.Health=100; moon.Energy=moon.MaxEnergy;
                int heals=0; float restored=0; long when=0;
                fight.EventRaised+=e=>{
                    if (e.Kind!=BattleEventKind.Heal||e.SkillId!=6030||e.Actor!=moon||e.Target!=recipient) return;
                    heals++; restored=e.Amount; when=fight.ArenaBattle.CurrentTick;
                };
                if (!fight.ArenaBattle.QueueArenaUltimate(1,0,603)) throw new InvalidOperationException("6030 manual command");
                fight.ArenaBattle.AdvanceArenaTo(80);
                float expected=version<13||support==0?40:support==61?18050:18350;
                Near(heals,1,"6030 unique heal"); Near(when,71,"6030 original contact");
                Near(restored,expected,"6035 heal event"); Near(recipient.Health,100+expected,"6035 real HP");
            }
        }

        static void VerifyCampaign()
        {
            CampaignEnemy Enemy(int id, int slot) => new CampaignEnemy { UnitId=id,Slot=slot,Level=21,Stars=1,HealthMultiplier=1,DamageMultiplier=1,
                FixedStats=new EnemyStatOverride { Health=4000,Attack=20,Armor=5,Magic=20,Resistance=5,AbilityLevel=21 } };
            var stage = new CampaignStage { Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[] {
                new CampaignWave { Enemies=new[] { Enemy(6001,1),Enemy(6004,2),Enemy(6008,3),Enemy(6035,4) } },
                new CampaignWave { Enemies=new[] { Enemy(1,1) } } } };
            var fight = new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[] {603,4},_=>80,_=>Array.Empty<int>(),id=>id==603?12:1);
            Near(fight.Enemies[0].GetPersonalPassiveBonus("HIT"),0,"60012 requires monster rank 2");
            var catalog = FighterCatalog.Load();
            if (!catalog.TryGetFighter(6001,out var titan)) throw new InvalidOperationException("Missing titan 6001");
            var promoted = new BattleFighter(catalog,titan,1,21,1,true,false,0,1,1,null,default,
                null,2,(_,id)=>id==60012?21:0);
            Near(promoted.GetPersonalPassiveBonus("HIT"),10.5f,"60012 valid monster rank and level");
            Near(fight.Enemies[0].GetAlliedAuraBonus("DODGE"),21.4f,"60083 + 60353");
            Near(fight.Heroes[1].GetHostileAuraPenalty("HIT"),-5.25f,"60043 on opposite side");
            foreach (var unit in fight.Enemies) unit.Health=0;
            fight.Tick(1f/30);
            Near(fight.WaveNumber,2,"campaign wave advanced");
            Near(fight.Heroes[1].GetHostileAuraPenalty("HIT"),0,"old wave source removed");
            Near(fight.Heroes[1].EncounterDodge,61,"6035 retained once across waves");
            Near(fight.Enemies[0].GetAlliedAuraBonus("DODGE"),0,"defeated roster removed");
        }
    }
}
#endif
