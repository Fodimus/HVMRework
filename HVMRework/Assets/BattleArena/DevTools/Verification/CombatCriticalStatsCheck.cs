#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatCriticalStatsCheck
    {
        const string Physical = "PHYSICAL_CRIT", Magic = "MAGICAL_CRIT";
        static ArenaMember Hero(int id,int rank=1,int level=80,int skill=0,int learned=0)
        {
            var member=new ArenaMember {UnitId=id,Rank=rank,Level=level};
            if (skill!=0) member.Skills=new[]{new ArenaSkillLevel {SkillId=skill,Level=learned}};
            return member;
        }

        static BattleSession Duel(int version,ArenaMember[] a,params ArenaMember[] b) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),new ArenaParty {Members=a},new ArenaParty {Members=b},1414,rulesVersion:version);
        static void Near(float actual,float expected,string what)
        {
            if(Math.Abs(actual-expected)>.001f) throw new InvalidOperationException($"Critical stats {what}: expected {expected}, got {actual}");
        }

        public static string Run()
        {
            // Independent values at the minimum legal skill level, using the public slots and their owners.
            var single=new[]{Hero(4)};
            var rows=new (int unit,string stat,float amount)[]{
                (500,Physical,203),(586,Physical,601),(612,Physical,220),
                (554,Magic,164),(605,Magic,810),(659,Magic,403)
            };
            foreach(var row in rows)
            {
                var party=new[]{Hero(row.unit,7),Hero(4)};
                foreach(bool right in new[]{false,true})
                {
                    var old=right?Duel(13,single,party):Duel(13,party,single);
                    var now=right?Duel(14,single,party):Duel(14,party,single);
                    var active=right?now.Enemies:now.Heroes; var inactive=right?old.Enemies:old.Heroes;
                    Near(active[0].GetAlliedAuraBonus(row.stat),row.amount,"source "+row.unit);
                    Near(active[1].GetAttribute(row.stat)-inactive[1].GetAttribute(row.stat),row.amount,"beneficiary "+row.unit);
                    Near((right?now.Heroes:now.Enemies)[0].GetAlliedAuraBonus(row.stat),0,"opponent "+row.unit);
                    active[0].CharmRemaining=3;
                    Near(active[1].GetAlliedAuraBonus(row.stat),0,"charmed source");
                    Near((right?now.Heroes:now.Enemies)[0].GetAlliedAuraBonus(row.stat),row.amount,"charm changes side");
                    active[0].Health=0;
                    Near((right?now.Heroes:now.Enemies)[0].GetAlliedAuraBonus(row.stat),0,"dead source");
                }
            }
            var team=new[]{Hero(500,7),Hero(586,7),Hero(612,7),Hero(4)};
            var enemies=new[]{Hero(513,12),Hero(554,7),Hero(605,7),Hero(659,7),Hero(609,7)};
            var battle=Duel(14,team,enemies); var previous=Duel(13,team,enemies);
            Near(battle.Heroes[3].GetAttribute(Physical)-previous.Heroes[3].GetAttribute(Physical),203+601+220-620,"three auras and one debuff");
            Near(battle.Enemies[4].GetAttribute(Magic)-previous.Enemies[4].GetAttribute(Magic),164+810+403+610,"team magic plus own 6094");
            Near(battle.Enemies[4].GetPersonalPassiveBonus(Magic),610,"6094 at L41");
            Near(battle.Enemies[0].GetHostileAuraPenalty(Physical),0,"5135 only reduces opposing outgoing rating");
            battle.Enemies[0].CharmRemaining=3;
            Near(battle.Heroes[3].GetHostileAuraPenalty(Physical),0,"charmed 5135 leaves old opponents");
            Near(battle.Enemies[4].GetHostileAuraPenalty(Physical),-620,"charmed 5135 reduces new opponents");
            battle.Enemies[0].Health=0;
            Near(battle.Enemies[4].GetHostileAuraPenalty(Physical),0,"5135 ends on death");
            foreach(var locked in new[]{Hero(609,6),Hero(609,7,40),Hero(609,7,80,6094,40),Hero(609,7,80,6094,0)})
                Near(Duel(14,single,locked).Enemies[0].GetPersonalPassiveBonus(Magic),0,"6094 rank/level gate");
            foreach(var locked in new[]{Hero(605,6),Hero(605,7,40),Hero(605,7,80,6054,40),Hero(605,7,80,6054,0)})
                Near(Duel(14,single,locked).Enemies[0].GetAlliedAuraBonus(Magic),0,"6054 rank/level gate");
            foreach(var locked in new[]{Hero(513,11),Hero(513,12,60),Hero(513,12,80,5135,60),Hero(513,12,80,5135,0)})
                Near(Duel(14,single,locked).Heroes[0].GetHostileAuraPenalty(Physical),0,"5135 rank/level gate");
            Near(Duel(14,single,Hero(513,12,80,5135,71)).Heroes[0].GetHostileAuraPenalty(Physical),-640,"5135 learned L71");
            Near(Duel(14,single,Hero(586,7,80,5864,42)).Enemies[0].GetAlliedAuraBonus(Physical),616,"5864 learned L42");
            VerifyWave();
            VerifyItemsAndBonds();
            return "v14 critical stats: nine live allied auras, personal 6094 and hostile 5135, old v13, dual teams, campaign titan waves, equipment and eight owner bonds verified";
        }

        static void VerifyWave()
        {
            CampaignEnemy Enemy(int id,int slot)=>new CampaignEnemy {UnitId=id,Slot=slot,Level=21,Stars=1,HealthMultiplier=1,DamageMultiplier=1,
                FixedStats=new EnemyStatOverride {Health=10000,Attack=10,Magic=10,AbilityLevel=21}};
            var stage=new CampaignStage {Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{
                new CampaignWave {Enemies=new[]{Enemy(6016,1),Enemy(6020,2),Enemy(6039,3)}},
                new CampaignWave {Enemies=new[]{Enemy(1,1)}}}};
            var fight=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{4},_=>80);
            Near(fight.Enemies[0].GetAlliedAuraBonus(Magic),810.25f,"60163 and 60203 with monster rank 1");
            Near(fight.Enemies[0].GetAlliedAuraBonus(Physical),103,"60393 with monster rank 1");
            Near(fight.Heroes[0].GetAlliedAuraBonus(Magic),0,"enemy-owned auras");
            foreach(var enemy in fight.Enemies) enemy.Health=0;
            fight.Tick(1f/30);
            Near(fight.WaveNumber,2,"advanced wave");
            Near(fight.Enemies[0].GetAlliedAuraBonus(Magic),0,"no stale magic sources");
            Near(fight.Enemies[0].GetAlliedAuraBonus(Physical),0,"no stale physical sources");
        }

        static void VerifyItemsAndBonds()
        {
            var other=new[]{Hero(4)};
            var before=new[]{Hero(19,2),Hero(3,4)};
            var after=new[]{Hero(19,2),Hero(3,4)};
            after[0].Equipment=new[]{0,0,174}; after[1].Equipment=new[]{251};
            var bare=Duel(14,before,other); var geared=Duel(14,after,other);
            Near(geared.Heroes[0].GetAttribute(Physical)-bare.Heroes[0].GetAttribute(Physical),7.5f,"item 174");
            Near(geared.Heroes[1].GetAttribute(Magic)-bare.Heroes[1].GetAttribute(Magic),5,"item 251");
            // A level-3 bond with each of the eight published critical-stat bonds and an allowed owner.
            var rows=new (int pet,int owner,string key,float value)[]{
                (5112,4,Magic,1.6f),(5118,5,Physical,31),(5119,1,Magic,21),(5122,9,Physical,1.6f),
                (5138,5,Magic,2),(5148,4,Magic,1.8f),(5154,1,Physical,21),(5163,8,Physical,1.6f)
            };
            foreach(var row in rows)
            {
                var bound=Hero(row.owner);
                bound.PetBond=new ArenaPetBond {PetId=row.pet,PetRank=12,PetLevel=130,Level=3};
                var a=Duel(14,new[]{bound},other); var b=Duel(14,new[]{Hero(row.owner)},other);
                Near(a.Heroes[0].GetAttribute(row.key)-b.Heroes[0].GetAttribute(row.key),row.value,"bond "+row.pet);
                Near(a.Enemies[0].GetAttribute(row.key)-b.Enemies[0].GetAttribute(row.key),0,"bond applies only to owner");
            }
        }
    }
}
#endif
