#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class AllianceAuraCheck
    {
        const string Agi="AGILITY", Int="INTELLIGENCE", Attack="PHYSICAL_DAMAGE", Armor="PHYSICAL_ARMOR";
        const string Magic="MAGIC_STRENGTH", Resist="MAGIC_RESISTANCE", MagicPen="IGNORE_MAGIC_RESISTANCE", Pen="PHYSICAL_ARMOR_PENETRATION";

        // Test values are taken independently from the two published tables.
        static readonly (int skill,string attribute,float basis,float growth)[] Rows={
            (334,Agi,2,2),(345,Armor,4,5),(354,MagicPen,.8f,.8f),(394,Magic,6,6),
            (5224,Resist,30,2),(5854,Attack,1,15),(5874,Int,10,5),(5904,Int,3,3),
            (6024,Agi,10,1),(6414,Resist,30,4),(6454,Magic,10,10),(6494,Attack,10,10),
            (6694,Magic,3,100),(50334,Agi,2,2),(1000034,Magic,6,6),
            (60013,Pen,1,1),(60053,Magic,50,50),(60063,Armor,5,5),(60093,MagicPen,.6f,.6f),
            (60103,Resist,6,7),(60143,Resist,5,5),(60193,Armor,100,2.5f),(60223,Int,1.5f,1.5f),
            (60233,Attack,75,75),(60243,Armor,75,5),(60253,Resist,.00125f,5),
            (60343,Armor,10,9),(60363,Armor,75,9),(60373,Armor,20,9)
        };

        static void Check(bool ok,string label)
        {
            if(!ok)throw new InvalidOperationException("Alliance auras: "+label);
        }
        static void Near(float a,float b,string label) => Check(Math.Abs(a-b)<.001f,$"{label}: {a} instead of {b}");
        static ArenaParty Team(params (int id,int rank)[] list)=>new ArenaParty {Members=list.Select(x=>
            new ArenaMember{UnitId=x.id,Rank=x.rank,Level=90}).ToArray()};
        static BattleSession Duel(FighterCatalog c,ArenaParty a,ArenaParty b,int version=17)=>
            global::BattleArena.Combat.ArenaBattle.CreateArena(c,a,b,19,healthMultiplier:8,rulesVersion:version);

        static void Definitions(FighterCatalog catalog)
        {
            BattleFighter Unit(int id,int rank,int level,int skillLevel,int version=17,bool enemy=true)
            {
                Check(catalog.TryGetFighter(id,out var def),"unit "+id);
                return new BattleFighter(catalog,def,1,level,1,enemy,false,0,1,1,null,default,null,
                    rank,(_,__)=>skillLevel,rulesVersion:version);
            }
            var hunter=Unit(501,1,1,1);var light=Unit(1,1,1,1);var elf=Unit(2,1,1,1);
            foreach(var row in Rows)
            {
                int owner=row.skill/10;
                Check(catalog.TryGetFighter(owner,out var def),"owner");
                string tag=row.skill==345 || row.skill==6694 ? "hunter" : row.skill==6454?"light":"";
                Check(global::BattleArena.Combat.AllianceAurasPart.TryGetAllianceAura(row.skill,out var parsedTag,out var attr) &&
                    attr==row.attribute && parsedTag==tag,"UI mapping "+row.skill);
                bool titan=def.UnitType==5;
                int minLevel=titan?1:row.skill==345?61:41;
                foreach(bool enemy in def.UnitType==1 ? new[]{false,true} : new[]{true})
                {
                    int minRank=titan?(row.skill==60013?3:1):row.skill==345?12:7;
                    for(int level=minLevel;level<=minLevel+1;level++)
                    {
                        var unit=Unit(owner,minRank,level,level,enemy:enemy);
                        Check(unit.TryGetAbility(row.skill,out var ability),"active "+row.skill);
                        float expected=row.basis+(level-1)*row.growth;
                        Near(ability.Number("base_value"),expected,"published growth "+row.skill);
                        if(tag.Length==0)
                        {
                            Check(unit.EmittedAuraSkillId==row.skill && unit.EmittedAuraAttribute==attr,"emitter "+row.skill);
                            Near(unit.EmittedAuraValue,expected,"emission "+row.skill);
                        }
                        else
                        {
                            Check(unit.RecipientAura!=null,"missing selector "+row.skill);
                            Near(unit.RecipientAura.For(tag=="light"?light:hunter,attr),expected,"matching tag");
                            Near(unit.RecipientAura.For(elf,attr),0,"wrong tag");
                        }
                    }
                    Check(!Unit(owner,minRank,minLevel,0,enemy:enemy).TryGetAbility(row.skill,out _),"untrained");
                    if(minLevel>1) Check(!Unit(owner,minRank,minLevel,minLevel-1,enemy:enemy).TryGetAbility(row.skill,out _),"low ability");
                    if(minRank>1) Check(!Unit(owner,minRank-1,minLevel,minLevel,enemy:enemy).TryGetAbility(row.skill,out _),"low rank");
                    Check(!Unit(owner,minRank,minLevel,minLevel,16,enemy).TryGetAbility(row.skill,out _),"v16 "+row.skill);
                }
            }
            Check(!global::BattleArena.Combat.AllianceAurasPart.TryGetAllianceAura(6004,out _,out _),"undetermined secondary argument");
        }

        static void PrimaryAndTags(FighterCatalog c)
        {
            var a=Team((33,7),(602,7),(587,7),(590,7),(2,1));var b=Team((1,1),(5,1));
            var active=Duel(c,a,b);var baseline=Duel(c,a,b,16);
            void Compare(BattleFighter unit,BattleFighter old,float agi,float intelligence)
            {
                float Delta(string key)=>unit.GetAttribute(key)-old.GetAttribute(key);
                string primary=unit.Definition.UnitFields.Text("main_attrib");
                Near(Delta(Agi),agi,"AGI");Near(Delta(Int),intelligence,"INT");
                Near(Delta(Attack),.4f*agi+(primary==Agi?agi:primary==Int?intelligence:0),"primary physical attack");
                Near(Delta(Magic),2.4f*intelligence,"magic");Near(Delta(Armor),.08f*agi,"armor");
                Near(Delta(Resist),.1f*intelligence,"resistance");Near(Delta("PHYSICAL_CRIT"),.4f*agi,"critical rating");
                Near(Delta("STRENGTH"),0,"strength");Near(Delta("HP"),0,"maximum HP");
            }
            for(int i=0;i<active.Heroes.Count;i++) Compare(active.Heroes[i],baseline.Heroes[i],132,333);
            active.Heroes[0].CharmRemaining=1;
            Compare(active.Heroes[4],baseline.Heroes[4],50,333);
            Compare(active.Enemies[0],baseline.Enemies[0],82,0);
            active.Heroes[0].CharmRemaining=0;
            active.Heroes[2].Health=0;Compare(active.Heroes[4],baseline.Heroes[4],132,123);

            var tags=Duel(c,Team((34,12),(645,7),(669,7),(501,1),(1,1)),Team((501,1),(1,1)));
            var both=tags.Heroes[0];var teammate=tags.Heroes[3];var other=tags.Heroes[4];
            Near(teammate.GetAlliedAuraBonus(Magic),4003,"hunter only");
            Near(other.GetAlliedAuraBonus(Magic),410,"Light only");
            Near(teammate.GetAlliedAuraBonus(Armor),304,"345 armor");Near(other.GetAlliedAuraBonus(Armor),0,"345 mismatch");
            Check(teammate.PhysicalAttackAuraBonus>0 && both.EmittedAuraSkillId==344,"344 coexists with 345");
            both.CharmRemaining=1;
            Near(teammate.PhysicalAttackAuraBonus,0,"344 switched");Near(teammate.GetAlliedAuraBonus(Armor),0,"345 switched");
            Check(tags.Enemies[0].PhysicalAttackAuraBonus>0 && tags.Enemies[0].GetAlliedAuraBonus(Armor)==304,"both move");
        }

        static float MagicContact(FighterCatalog c,bool mirror,bool projectile,int version)
        {
            int caster=projectile?7:516,skill=projectile?72:5163;
            var attackers=Team((caster,4),(35,7),(39,7));var defenders=Team((1,7),(641,7));
            var battle=Duel(c,mirror?defenders:attackers,mirror?attackers:defenders,version);
            var baseline=Duel(c,mirror?defenders:attackers,mirror?attackers:defenders,16);
            var side=mirror?battle.Enemies:battle.Heroes;var opposing=mirror?battle.Heroes:battle.Enemies;
            var actor=side[0];var target=opposing[0];var old=(mirror?baseline.Enemies:baseline.Heroes)[0];
            var oldVictim=(mirror?baseline.Heroes:baseline.Enemies)[0];
            Check(actor.TryGetAbility(skill,out var ability),"contact ability");
            float magic=old.GetAttribute(Magic)+(version==17?246:0), penetration=old.GetAttribute(MagicPen)+(version==17?32.8f:0);
            Near(actor.GetAttribute(Magic),magic,"394 allies, irrespective of enemy selector");
            Near(actor.GetAttribute(MagicPen),penetration,"penetration");
            Near(target.GetAttribute(Resist),oldVictim.GetAttribute(Resist)+(version==17?190:0),"6414");
            bool launched=false,critical=false;
            battle.EventRaised+=e=>{
                if(e.Actor!=actor || e.SkillId!=skill || e.Target!=target)return;
                if(e.Kind==BattleEventKind.ProjectileLaunched)
                {
                    launched=true;
                    Near(e.Projectile.Penetration,penetration,"launch-time penetration");
                    side[1].Health=0;opposing[1].Health=0;
                    Near(actor.GetAttribute(MagicPen),old.GetAttribute(MagicPen),"penetration source died");
                    Near(target.GetAttribute(Resist),oldVictim.GetAttribute(Resist),"defender aura lost in flight");
                }
                if(e.Kind==BattleEventKind.Damage && !e.IsPeriodic) critical=e.IsCritical;
            };
            float initial=target.Health;
            float hit=CombatAlliedAuraCheck.FirstEffect(battle,actor,target,skill,false);
            Check(launched==projectile && hit>0,"real contact");
            float power=ability.Number("base_value")+ability.Number("plus_mul")*magic;
            float resistance=oldVictim.GetAttribute(Resist)+(!projectile && version==17?190:0);
            Near(hit,Mathf.Round(power*(critical?1.5f:1)*100/(100+Math.Max(0,resistance-penetration))),"defended contact");
            Near(initial-target.Health,hit,"HP actually lost");
            return hit;
        }

        static void Waves(FighterCatalog c)
        {
            CampaignEnemy Titan(int id,int slot)=>new CampaignEnemy{UnitId=id,Slot=slot,Level=50,Stars=1,
                HealthMultiplier=1,DamageMultiplier=1,FixedStats=new EnemyStatOverride{Health=12345,Attack=20,AbilityLevel=3}};
            var stage=new CampaignStage {Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{
                new CampaignWave{Enemies=new[]{Titan(6005,1),Titan(6009,2),Titan(6019,3),Titan(6001,4)}},
                new CampaignWave{Enemies=new[]{Titan(1,1)}}}};
            var fight=new BattleSession(c,CampaignCatalog.Load(),stage,new[]{4});
            var unit=fight.Enemies[0];
            Near(unit.GetAlliedAuraBonus(Magic),150,"titan rank 1 monster");
            Near(unit.GetAlliedAuraBonus(MagicPen),1.8f,"titan magic penetration");
            Near(unit.GetAlliedAuraBonus(Armor),105,"titan armor");
            Near(unit.GetAlliedAuraBonus(Pen),0,"60013 unlock_monster=3");
            Near(fight.Heroes[0].GetAlliedAuraBonus(Armor),0,"opponent not included");
            foreach(var enemy in fight.Enemies)enemy.Health=0;
            fight.Tick(1f/30);
            Check(fight.WaveNumber==2,"next wave");
            foreach(string key in new[]{Magic,Armor,MagicPen})Near(fight.Enemies[0].GetAlliedAuraBonus(key),0,"no carryover");
        }

        public static string Run()
        {
            var c=FighterCatalog.Load();Definitions(c);PrimaryAndTags(c);Waves(c);
            var instant=MagicContact(c,false,false,17);var missile=MagicContact(c,false,true,17);
            Near(instant,MagicContact(c,true,false,17),"mirror immediate");Near(missile,MagicContact(c,true,true,17),"mirror missile");
            float oldInstant=MagicContact(c,false,false,16),oldMissile=MagicContact(c,false,true,16);
            Check(instant!=oldInstant && missile!=oldMissile,"v17 measurable difference");
            return $"ALLIANCE_AURAS_OK 29 assignments; same-side, tag, growth, rank, charm, death, waves, INT/AGI, no STR/HP change, 344+345; immediate {oldInstant}/{instant}, projectile {oldMissile}/{missile} (v16/v17)";
        }
    }
}
#endif
