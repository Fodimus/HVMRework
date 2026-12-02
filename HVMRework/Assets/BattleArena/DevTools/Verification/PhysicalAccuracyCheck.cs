#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class PhysicalAccuracyCheck
    {
        static void Check(bool ok,string condition)
        {
            if (!ok) throw new InvalidOperationException("Physical accuracy: "+condition);
        }

        static readonly CampaignPetLoadout Octopus=new CampaignPetLoadout(5105,7,55,2,0,2,2,21,41);
        static ArenaParty Party(int id,CampaignPetLoadout pet=null,int rank=1) => new ArenaParty {
            Companion=pet,Members=new[]{new ArenaMember {UnitId=id,Level=55,Rank=rank,Stars=2}}
        };

        // A single warrior strikes a shielded target inside melee range. Only the target
        // brings a companion; its first active ring occurs after the observation ends.
        static (BattleSession battle,bool missed,long tick) Strike(FighterCatalog catalog,uint seed,bool magic,bool right,int rules,bool stagger=false)
        {
            var attackers=Party(1); var defenders=Party(2,Octopus);
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?defenders:attackers,right?attackers:defenders,
                seed,60,10,rules);
            var attacker=(right?fight.Enemies:fight.Heroes)[0];
            var target=(right?fight.Heroes:fight.Enemies)[0];
            attacker.PositionX=0; target.PositionX=45; attacker.PositionY=target.PositionY=0;
            attacker.AttackTimer=attacker.GlobalTimer=0;
            target.StunRemaining=100; target.PhysicalShield=15; target.ShieldRemaining=100;
            if (magic)
            {
                attacker.Energy=attacker.MaxEnergy;
                Check(fight.ArenaBattle.QueueArenaUltimate(1,right?1:0,1),"manual lightning accepted");
            }
            int expectedSkill=magic?10:11;
            int misses=0,hits=0; long first=0;
            float hp=target.Health,energy=target.Energy;
            fight.EventRaised+=e=>{
                if (first!=0 || e.Actor!=attacker || e.Target!=target || e.SkillId!=expectedSkill) return;
                if (e.Kind==BattleEventKind.Miss)
                {
                    Check(!e.IsPeriodic && e.Amount==0 && target.Health==hp && target.Energy==energy &&
                        target.PhysicalShield==15,"a miss changed health, shield or defender energy");
                    misses++; if (first==0) first=fight.ArenaBattle.CurrentTick;
                }
                if (e.Kind==BattleEventKind.Damage)
                {
                    Check(e.Amount>0 && target.Health<hp && target.Energy>energy &&
                        (magic?target.PhysicalShield==15:target.PhysicalShield==0),"hit did not settle against the right defenses");
                    hits++; if (first==0) first=fight.ArenaBattle.CurrentTick;
                }
            };
            for (int i=1;i<=85 && first==0;i++) fight.ArenaBattle.AdvanceArenaTo(stagger?Math.Min(85,i*3):i);
            Check(first>0 && misses+hits==1,"did not observe exactly one contact");
            return (fight,misses==1,first);
        }

        public static string Run()
        {
            Check(global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(0,0)==0 && global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(20,10)==0 &&
                global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(-100,0)==.25f && global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(0,300)==.5f &&
                global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(80,100)<global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(0,100),"rating curve");
            int missed=0,landed=0;
            var catalog=FighterCatalog.Load();
            for (int i=1;i<=24;i++)
            {
                uint seed=unchecked((uint)i*2654435761u);
                var main=Strike(catalog,seed,false,false,13);
                var mirror=Strike(catalog,seed,false,true,13);
                var replay=Strike(catalog,seed,false,false,13,true);
                main.battle.ArenaBattle.AdvanceArenaTo(85); replay.battle.ArenaBattle.AdvanceArenaTo(85);
                Check(main.missed==mirror.missed && main.tick==mirror.tick && main.battle.ArenaBattle.ArenaStateHash()==replay.battle.ArenaBattle.ArenaStateHash(),
                    "orientation or replay chunking changed result");
                if (main.missed) missed++; else landed++;
                Check(!Strike(catalog,seed,true,false,13).missed && !Strike(catalog,seed,false,false,12).missed,"magic or v12 gained misses");
            }
            Check(missed>0 && landed>0,"no discrimination over independent seeds");
            return $"Accuracy: {missed} misses and {landed} hits among 24 first physical attacks; magic, v12, shields and both seats checked";
        }
    }
}
#endif
