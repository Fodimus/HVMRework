#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatHostileAuraCheck
    {
        static readonly (int unit,int id,int rank,int level,string stat,float value)[] Heroes =
        {
            (20,203,12,61,"MAGIC_STRENGTH",-1100), (25,254,7,41,"PHYSICAL_DAMAGE",-164),
            (510,5105,12,61,"PHYSICAL_DAMAGE",-1100), (558,5584,7,41,"MAGIC_RESISTANCE",-36),
            (614,6144,7,41,"PHYSICAL_ARMOR",-21), (619,6194,7,41,"MAGIC_RESISTANCE",-36)
        };

        static ArenaMember Hero(int id,int rank=7,int level=110) => new ArenaMember {UnitId=id,Rank=rank,Level=level,Stars=1};
        static ArenaParty Team(params ArenaMember[] units) => new ArenaParty { Members=units };
        static ArenaParty FrozenTeam(params int[] ids) => Team(ids.Select(id=>Hero(id,12,61)).ToArray());
        static FighterCatalog catalog;
        static BattleSession Duel(ArenaParty a,ArenaParty b,int version=7) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,a,b,203,90,4,version);
        static void Check(bool ok,string detail) { if(!ok) throw new InvalidOperationException("Hostile aura: "+detail); }

        public static void Run()
        {
            catalog=FighterCatalog.Load();
            VerifyArchive();
            foreach(var row in Heroes)
            {
                var other=Team(Hero(25,1),Hero(4,1)); // robot and untagged recipient
                var source=Hero(row.unit,row.rank,row.level);
                var party=Team(source);
                foreach(bool right in new[]{false,true})
                {
                    var fight=right?Duel(other,party):Duel(party,other);
                    var actor=(right?fight.Enemies:fight.Heroes)[0];
                    var recipients=right?fight.Heroes:fight.Enemies;
                    float untagged=row.id==203?-550:row.value;
                    Check(actor.HostileAura?.SkillId==row.id && actor.GetHostileAuraPenalty(row.stat)==0,"owner "+row.id);
                    Check(recipients[0].GetHostileAuraPenalty(row.stat)==row.value &&
                        recipients[1].GetHostileAuraPenalty(row.stat)==untagged,"tag/side "+row.id);
                    actor.CharmRemaining=4;
                    Check(recipients.All(f=>f.GetHostileAuraPenalty(row.stat)==0),"charmed source "+row.id);
                    actor.CharmRemaining=0;
                    recipients[1].CharmRemaining=3;
                    Check(recipients[1].GetHostileAuraPenalty(row.stat)==0 && recipients[0].GetHostileAuraPenalty(row.stat)==row.value,
                        "charmed recipient "+row.id);
                    actor.Health=0;
                    Check(recipients.All(f=>f.GetHostileAuraPenalty(row.stat)==0),"dead source "+row.id);
                }
                source.Rank--;
                Check(Duel(party,other).Heroes[0].HostileAura==null,"locked rank "+row.id);
                source.Rank++; source.Level--;
                Check(Duel(party,other).Heroes[0].HostileAura==null,"locked hero level "+row.id);
                source.Level++; source.Skills=new[]{new ArenaSkillLevel {SkillId=row.id,Level=1}};
                Check(Duel(party,other).Heroes[0].HostileAura==null,"invalid sub-minimum learned level "+row.id);
            }
            VerifyDamage();
            VerifyHealingAndWaves();
            VerifySummons();
        }

        static void VerifyDamage()
        {
            var left=Team(Hero(4,2),Hero(614),Hero(558),Hero(619));
            var right=Team(Hero(1),Hero(25),Hero(20,12));
            foreach(bool mirror in new[]{false,true})
            foreach(bool magic in new[]{false,true})
            {
                var a=mirror?Duel(right,left,6):Duel(left,right,6);
                var b=mirror?Duel(right,left):Duel(left,right);
                var oldAttacker=(mirror?a.Enemies:a.Heroes)[0]; var oldDefender=(mirror?a.Heroes:a.Enemies)[0];
                var actor=(mirror?b.Enemies:b.Heroes)[0]; var target=(mirror?b.Heroes:b.Enemies)[0];
                float power=magic ? 80+.4f*(oldAttacker.GetAttribute("MAGIC_STRENGTH")-550) : oldAttacker.GetAttribute("PHYSICAL_DAMAGE")-164;
                float resist=magic ? oldDefender.Resistance-72-oldAttacker.GetAttribute("IGNORE_MAGIC_RESISTANCE") :
                    oldDefender.Armor-21-oldAttacker.GetAttribute("PHYSICAL_ARMOR_PENETRATION");
                int skill=magic?42:41;
                float baseline=CombatAlliedAuraCheck.FirstEffect(a,oldAttacker,oldDefender,skill,false);
                float actual=CombatAlliedAuraCheck.FirstEffect(b,actor,target,skill,false);
                Check(actual==Mathf.Round(power*100/(100+Math.Max(0,resist))) && actual!=baseline,"live damage "+skill);
                if(!mirror) Debug.Log($"HOSTILE_AURA_DAMAGE skill={skill} old={baseline} current={actual} defense={resist}");
            }
        }

        static CampaignEnemy Enemy(int id,int slot,int skillLevel) => new CampaignEnemy {UnitId=id,Slot=slot,
            Level=skillLevel,Stars=1,HealthMultiplier=1,DamageMultiplier=1,FixedStats=new EnemyStatOverride {
                Health=10000,Attack=50,Magic=100,Armor=5,Resistance=5,AbilityLevel=skillLevel}};

        static BattleSession CampaignTest(bool debuffs)
        {
            var first=new CampaignWave {Enemies=debuffs
                ? new[]{Enemy(6028,1,21),Enemy(6029,2,21),Enemy(6007,3,21),Enemy(6031,4,21)}
                : new[]{Enemy(1,1,21)}};
            var stage=new CampaignStage {Id=1,TimeoutSeconds=90,EnergyGainMultiplier=1,Waves=new[]{first,new CampaignWave{Enemies=new[]{Enemy(1,1,21)}}}};
            return new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{8,4},_=>42,_=>Array.Empty<int>(),_=>2);
        }

        static void VerifyHealingAndWaves()
        {
            var baseline=CampaignTest(false);var current=CampaignTest(true);var patient=current.Heroes[1];
            Check(patient.GetHostileAuraPenalty("MAGIC_RESISTANCE")==-100.25f && patient.GetHostileAuraPenalty("PHYSICAL_ARMOR")==-100.25f,
                "non-hero resistance/armor");
            Check(Math.Abs(patient.GetHostileAuraPenalty("HEAL_MOD")+.152f)<.0001f,"two healing reductions");
            float original=CombatAlliedAuraCheck.FirstEffect(baseline,baseline.Heroes[0],baseline.Heroes[1],82,true);
            float actual=CombatAlliedAuraCheck.FirstEffect(current,current.Heroes[0],patient,82,true);
            Check(actual==Mathf.Round(original*(1-.062f-.09f)) && patient.Health==1+actual,"reduced received heal");
            current.Enemies[2].Health=0;
            Check(Math.Abs(patient.GetHostileAuraPenalty("HEAL_MOD")+.09f)<.0001f,"one healing source left");
            foreach(var enemy in current.Enemies) enemy.Health=0;
            current.Tick(1f/30);
            Check(current.WaveNumber==2 && patient.GetHostileAuraPenalty("HEAL_MOD")==0 &&
                patient.GetHostileAuraPenalty("PHYSICAL_ARMOR")==0,"stale effect across waves");
            Debug.Log($"HOSTILE_AURA_HEAL original={original} current={actual} combined=-15.2%");
        }

        static void VerifySummons()
        {
            var b=Duel(Team(Hero(518,2)),Team(Hero(25)));
            var summoner=b.Heroes[0];summoner.GlobalTimer=0;summoner.AttackTimer=90;
            foreach(var a in summoner.AutomaticAbilities) a.CooldownRemaining=a.SkillId==5182?0:90;
            b.Enemies[0].CastTime=100;
            summoner.PositionX=summoner.PositionY=b.Enemies[0].PositionY=0;
            b.Enemies[0].PositionX=50;
            for(int i=1;i<90 && b.Heroes.Count==1;i++) b.ArenaBattle.AdvanceArenaTo(i);
            Check(b.Heroes.Count(f=>f.IsSummon && f.GetHostileAuraPenalty("PHYSICAL_DAMAGE")==-164)==2,"summoned recipients");
        }

        static void VerifyArchive()
        {
            string[] initial={
                "0476a17d9d8c2ba2ab14fb17bcba758d859a01f48b1131db910707f75cd4ab70",
                "a1b2d8fca64b6a8d9e6e3cda95a396733232ff4bc0027c204676492bd7f45e75",
                "b20a425511b677dd4c414608a438bb81a300d1ea2aa3ea0d53611d837872d949",
                "812fb45431bc950e2d4b576f0953865d670c50e1438ff06222c5ed0eff8e1967",
                "40a3a3efb464899526d1764a52f252fe802f73f435b5733a13c34378ded97f0b",
                "2422d6a71eb3f77e2591c631c2d923f3e2f502a778ee5709477c41d5b0eaa13b",
                "03c60cb2993d4ccec77fc9a9d6b5ab7b0af53f4b7297b49eb77a785decaa279d"};
            string[] later={
                "6ba746105221f52161826b3ea95efeabcfaebf595db3c8e3babdd75a6761ed29",
                "3dcc64969e7e91e3c6c4738fbdd9e633f8e17b501a1534fcb42e654fb9999b7e",
                "44d182983b9ed112495260f208e2689f99e9246177bcf09535e5f113f3b0e5ee",
                "f05b2bbcda767f6025132347e7221557d7cf7fb0682d4db3662ae4098036c433",
                "fbb6374c7eae794a6b2cd5e6f651a9cd87d2070b39a986a76d726fe1f77b9494",
                "2645a6de3591f60b0358af0b0a57f0553350501981e31e450a9f80321a6bc6eb",
                "b80354d6a0a3600206aec4815609466c06656c2e96474dbf4736cc3c8a66e54b"};
            var a=FrozenTeam(20,25,619,34,593);var b=FrozenTeam(558,614,660,10,4);
            for(int v=0;v<=6;v++)
            {
                var s=Duel(a,b,v);
                Check(s.ArenaBattle.ArenaStateHash()==initial[v] && s.Heroes.Concat(s.Enemies).All(f=>f.HostileAura==null),"archived roster "+v);
                s.ArenaBattle.AdvanceArenaTo(480);
                if(Type.GetType("Mono.Runtime")!=null) Check(s.ArenaBattle.ArenaStateHash()==later[v],"archived Mono tick 480 "+v);
            }
        }
    }
}
#endif
