#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatRecoveryCheck
    {
        static void Require(bool ok,string message)
        {
            if (!ok) throw new InvalidOperationException("Recovery: "+message);
        }

        static bool Close(float x,float y) => Math.Abs(x-y)<.004f;
        static ArenaPetBond Bond(int id) => new ArenaPetBond {PetId=id,PetLevel=130,PetRank=12,Level=100};
        static ArenaMember Member(int id,int rank=1,int skill=0,int level=1,int pet=0) => new ArenaMember {
            UnitId=id,Level=130,Stars=3,Rank=rank,PetBond=pet==0?null:Bond(pet),
            Skills=skill==0?Array.Empty<ArenaSkillLevel>():new[]{new ArenaSkillLevel{SkillId=skill,Level=level}}
        };

        static void TestArena(FighterCatalog catalog,bool mirror,int version)
        {
            var sourceTeam=new ArenaParty {Members=new[]{Member(12,7,124,41),Member(536,12,5365,61),
                Member(555,7,5554,41),Member(7,1,pet:5101)}};
            var opponent=new ArenaParty {Members=new[]{Member(13,1,pet:5106)}};
            var b=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirror?opponent:sourceTeam,mirror?sourceTeam:opponent,
                72,100,20,version);
            var friends=mirror?b.Enemies:b.Heroes; var outsiders=mirror?b.Heroes:b.Enemies;
            var kitty=friends[0]; var warden=friends[1]; var brothers=friends[2]; var hunter=friends[3]; var panda=outsiders[0];
            var events=new List<(long Tick,BattleEvent E)>();
            b.EventRaised+=e=>{if(e.IsRecovery) events.Add((b.ArenaBattle.CurrentTick,e));};
            foreach(var f in friends.Concat(outsiders)){f.StunRemaining=97;f.Health-=2000;}
            float hunterHp=hunter.Health, pandaHp=panda.Health;
            b.ArenaBattle.AdvanceArenaTo(29); Require(events.Count==0 && hunter.Health==hunterHp,"no initial pulse");
            b.ArenaBattle.AdvanceArenaTo(30);
            if(version<15)
            {
                b.ArenaBattle.AdvanceArenaTo(930); Require(events.Count==0 && hunter.Health==hunterHp && hunter.Energy==0,"legacy v14");
                return;
            }
            Require(Close(hunter.Health-hunterHp,123) && Close(hunter.Energy,62.45f) && panda.Health==pandaHp && panda.Energy==0,
                "healing/energy rate and boundary-only Rukh in one-round arena");
            Require(Close(hunter.GetAttribute("ENERGY_SUPPLY"),62.45f) && Close(hunter.GetAttribute("HEALTH_SUPPLY"),123) &&
                events.Any(t=>t.E.SkillId==51015 && t.E.Actor==hunter && t.E.Target==hunter && Close(t.E.Amount,60.4f)) &&
                events.Any(t=>t.E.SkillId==124 && t.E.Actor==kitty && t.E.Target==hunter && Close(t.E.Amount,2.05f)) &&
                events.Any(t=>t.E.SkillId==5365 && t.E.Actor==warden && t.E.Target==hunter && t.E.Amount==123),"separate sources/attributes");
            kitty.CharmRemaining=3; warden.CharmRemaining=3;
            b.ArenaBattle.AdvanceArenaTo(60);
            Require(Close(hunter.Energy,122.85f) && Close(hunter.Health-hunterHp,123) &&
                Close(panda.Energy,2.05f) && Close(panda.Health-pandaHp,123),"converted sources follow current side");
            warden.Health=0; kitty.Health=0; panda.Health=panda.MaxHealth; hunter.Energy=hunter.MaxEnergy-.5f;
            b.ArenaBattle.AdvanceArenaTo(90);
            Require(Close(hunter.Energy,hunter.MaxEnergy) && events.Any(t=>t.Tick==90 && t.E.Target==hunter && t.E.Amount==.5f) &&
                !events.Any(t=>t.Tick==90 && (t.E.SkillId==124 || t.E.SkillId==5365)),"cap and dead sources");
            b.ArenaBattle.AdvanceArenaTo(899); Require(events.All(t=>t.E.SkillId!=5554) && !warden.IsAlive && !kitty.IsAlive,"no early renewal or revival");
            float e0=brothers.Energy;
            b.ArenaBattle.AdvanceArenaTo(900);
            Require(Close(brothers.Energy-e0,14) && events.Count(t=>t.Tick==900 && t.E.SkillId==5554 && t.E.Actor==brothers && t.E.Target==brothers)==1,
                "30-second personal renewal");
        }

        static BattleSession CampaignFixture(FighterCatalog catalog,int poison=0)
        {
            var waves=Enumerable.Range(1,3).Select(i=>new CampaignWave {Id=i,TrialHealthSupply=poison,Enemies=new[]{
                new CampaignEnemy {UnitId=116,Slot=1,Level=2,Stars=1,HealthMultiplier=1,DamageMultiplier=1}
            }}).ToArray();
            var stage=new CampaignStage {Id=42,Waves=waves,EnergyGainMultiplier=1,TimeoutSeconds=90};
            return new BattleSession(catalog,CampaignCatalog.Load(),stage,new[]{7,536,12},_=>130,
                id=>id==7?new[]{0,0,0,0,0,107}:Array.Empty<int>(),id=>id==536?12:id==12?7:1,
                (id,skill)=>skill==5365?(poison==0?0:61):skill==124?41:0,petBondByHero:id=>id==7?Bond(5106):null);
        }

        public static void Run(FighterCatalog catalog)
        {
            foreach(bool mirror in new[]{false,true})
            { TestArena(catalog,mirror,14); TestArena(catalog,mirror,15); }
            foreach(var gate in new[]{(7,40,12,60,7,40),(6,41,11,61,6,41)})
            {
                var party=new ArenaParty {Members=new[]{Member(12,gate.Item1,124,gate.Item2),
                    Member(536,gate.Item3,5365,gate.Item4),Member(555,gate.Item5,5554,gate.Item6)}};
                var b=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,party,new ArenaParty{Members=new[]{Member(7)}},1,rulesVersion:15);
                Require(!b.Heroes[0].TryGetAbility(124,out _) && !b.Heroes[1].TryGetAbility(5365,out _) &&
                    !b.Heroes[2].TryGetAbility(5554,out _),"published rank and initial level");
            }
            var fight=CampaignFixture(catalog);var h=fight.Heroes[0];var other=fight.Heroes[1];
            var records=new List<BattleEvent>();fight.EventRaised+=e=>{if(e.IsWaveRecovery) records.Add(e);};
            Require(h.Energy==0 && h.Health==h.MaxHealth && h.GetAttribute("HP_RECOVERY")==214 &&
                h.GetAttribute("ENERGY_RECOVERY")==15,"knife 15/15 plus Rukh 199, no pulse on entry");
            foreach(var f in fight.Heroes.Concat(fight.Enemies)) f.StunRemaining=95;
            h.Health-=400; other.Health=0;
            for(int n=0;n<29;n++) fight.Tick(1f/30);
            Require(records.Count==0 && h.Health==h.MaxHealth-400,"flat recovery absent inside wave");
            fight.Enemies[0].Health=0;fight.Tick(1f/30);
            Require(fight.WaveNumber==2 && h.Health==h.MaxHealth-186 && Close(h.Energy,17.05f) &&
                    records.Any(e=>e.SkillId==51065 && e.Target==h && e.Amount==199) &&
                    records.Count(e=>e.Target==h && e.SkillId==0 && Close(e.Amount,15))==2 && !other.IsAlive,$"next wave {fight.WaveNumber}: HP {h.Health}/{h.MaxHealth}, MP {h.Energy}, dead={!other.IsAlive}, events {string.Join(",",records.Select(e=>$"{e.SkillId}/{e.Kind}/{e.Amount}"))}");
            h.Health=h.MaxHealth-3; h.Energy=h.MaxEnergy-2;fight.Enemies[0].Health=0;fight.Tick(1f/30);
            Require(fight.WaveNumber==3 && h.Health==h.MaxHealth && h.Energy==h.MaxEnergy && !other.IsAlive,"wave cap");
            int count=records.Count;h.Health-=100;h.Energy-=100;fight.Enemies[0].Health=0;fight.Tick(1f/30);
            Require(fight.Status==BattleStatus.Victory && records.Count==count && h.Health==h.MaxHealth-100,"no terminal pulse");
            foreach(int poison in new[]{-75,-123,-170})
            {
                var toxic=CampaignFixture(catalog,poison);var recipient=toxic.Heroes[0];
                foreach(var f in toxic.Heroes.Concat(toxic.Enemies)) f.StunRemaining=100;
                recipient.Health-=500;float before=recipient.Health;
                var pulses=new List<BattleEvent>();toxic.EventRaised+=e=>{if(e.Target==recipient && (e.Kind==BattleEventKind.Heal || e.Kind==BattleEventKind.Damage)) pulses.Add(e);};
                for(int n=0;n<30;n++) toxic.Tick(1f/30);
                Require(Close(recipient.Health-before,123+poison) && pulses.Count==(poison==-123?0:1),"one net poison pulse "+poison);
            }
        }
    }
}
#endif
