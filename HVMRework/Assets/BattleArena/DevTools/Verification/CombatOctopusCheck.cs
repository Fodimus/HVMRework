#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatOctopusCheck
    {
        static readonly CampaignPetLoadout Trained=new CampaignPetLoadout(5105,4,50,2,0,3,4,21);
        static void Check(bool ok,string reason)
        {
            if (!ok) throw new InvalidOperationException("Octopus: "+reason);
        }
        static bool Near(float a,float b,float tolerance=.02f) => Math.Abs(a-b)<=tolerance;

        static ArenaParty Side(CampaignPetLoadout pet,params int[] ids) => new ArenaParty { Companion=pet,
            Members=ids.Select(id=>new ArenaMember {UnitId=id,Rank=1,Level=40,Stars=2}).ToArray() };

        static BattleSession Stationary(FighterCatalog catalog,CampaignPetLoadout pet,bool right,int version=12)
        {
            var caster=Side(pet,1);
            var targets=Side(null,1,2);
            var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?targets:caster,right?caster:targets,1102,90,5,version);
            var victims=right?battle.Heroes:battle.Enemies;
            float sign=right?-1:1;
            foreach (var unit in battle.Heroes.Concat(battle.Enemies)) {unit.StunRemaining=200;unit.PositionY=0;}
            var casterHero=(right?battle.Enemies:battle.Heroes)[0];
            casterHero.PositionX=-200*sign;
            victims[0].PositionX=400*sign; // Exactly 800 from the pet.
            victims[1].PositionX=401*sign;
            return battle;
        }

        static void VerifyArena(FighterCatalog catalog,bool right)
        {
            var battle=Stationary(catalog,Trained,right);
            var baseline=Stationary(catalog,null,right);
            var peer=Stationary(catalog,Trained,right);
            var victims=right?battle.Heroes:battle.Enemies;
            var actor=battle.CompanionPart.PetActor(right);
            var target=victims[0];
            var untouched=victims[1];
            var control=(right?baseline.Heroes:baseline.Enemies)[0];
            var twin=(right?peer.Heroes:peer.Enemies)[0];
            float hp=target.Health,armor=target.GetAttribute("PHYSICAL_ARMOR"),resistance=target.GetAttribute("MAGIC_RESISTANCE");
            var times=new List<long>();
            int pulses=0,hudHits=0;
            battle.EventRaised+=e=>{
                if (e.Actor!=actor) return;
                Check(e.Target==target && e.SkillId==51051,"out-of-range or allied recipient");
                if (e.Kind==BattleEventKind.PetPulse) pulses++;
                if (e.Kind==BattleEventKind.Damage)
                {
                    Check(e.IsPeriodic,"unexpected initial direct hit"); hudHits++;
                }
                if (e.Kind==BattleEventKind.PeriodicDamage)
                {
                    Check(Near(e.Amount,560.85f) && Near(hp-target.Health,e.Amount),"reported HP loss");
                    hp=target.Health; times.Add(battle.ArenaBattle.CurrentTick);
                }
            };
            void Step(int tick)
            {
                battle.ArenaBattle.AdvanceArenaTo(tick); peer.ArenaBattle.AdvanceArenaTo(tick); baseline.ArenaBattle.AdvanceArenaTo(tick);
                Check(battle.ArenaBattle.ArenaStateHash()==peer.ArenaBattle.ArenaStateHash(),"replica hash at "+tick);
            }
            Step(389); Check(pulses==0 && target.BattleSessionOctopus.OctopusMovementFactor==1,"premature arming");
            Step(390);
            Check(pulses==1 && times.Count==0 && target.Health==hp && Near(target.BattleSessionOctopus.OctopusMovementFactor,.4f) &&
                Near(target.GetAttribute("PHYSICAL_ARMOR"),armor-13.32f) && Near(target.GetAttribute("MAGIC_RESISTANCE"),resistance-38.68f) &&
                untouched.BattleSessionOctopus.OctopusMovementFactor==1 && untouched.BattleSessionOctopus.OctopusArmorDelta==0,"contact radius and actual attributes");
            target.StunRemaining=control.StunRemaining=twin.StunRemaining=0;
            float originalX=target.PositionX;
            Step(391);
            Check(Math.Abs(control.PositionX-originalX)>.01f &&
                Near(target.PositionX-originalX,.4f*(control.PositionX-originalX),.001f),"actual measured walking speed");
            target.StunRemaining=control.StunRemaining=twin.StunRemaining=200;
            Step(419); Check(times.Count==0,"a tick before one second");
            Step(599);
            Check(hudHits==6 && Near(target.BattleSessionOctopus.OctopusMovementFactor,.4f),"early expiry");
            Step(600);
            Check(times.SequenceEqual(Enumerable.Range(0,7).Select(i=>420L+i*30)) && hudHits==7 &&
                target.BattleSessionOctopus.OctopusMovementFactor==1 && target.GetAttribute("PHYSICAL_ARMOR")==armor &&
                target.GetAttribute("MAGIC_RESISTANCE")==resistance,"all seven ticks and exact stat restoration");
            Step(700); Check(times.Count==7,"extra tick");
        }

        public static string Run()
        {
            var catalog=FighterCatalog.Load();
            VerifyArena(catalog,false); VerifyArena(catalog,true);
            var legacy=Stationary(catalog,Trained,false,11);
            var none=Stationary(catalog,null,false,11);
            legacy.ArenaBattle.AdvanceArenaTo(600); none.ArenaBattle.AdvanceArenaTo(600);
            Check(!legacy.CompanionPart.HasArmedMine && legacy.CompanionPart.CampaignPetId==0 && legacy.ArenaBattle.ArenaStateHash()==none.ArenaBattle.ArenaStateHash(),"v11 unchanged");
            var low=Stationary(catalog,new CampaignPetLoadout(5105,1,10,2,0,1,0),false);
            low.ArenaBattle.AdvanceArenaTo(390);
            Check(Near(low.Enemies[0].BattleSessionOctopus.OctopusMovementFactor,.4f) && low.Enemies[0].BattleSessionOctopus.OctopusArmorDelta==0 &&
                low.Enemies[0].BattleSessionOctopus.OctopusResistanceDelta==0,"locked supporting slots");
            var campaign=CampaignCatalog.Load();
            Check(campaign.TryGetStage(55,out var stage),"missing campaign stage");
            var live=new BattleSession(catalog,campaign,stage,new[]{1,2,4,8,45},_=>30,heroRankById:_=>3,heroStarsById:_=>2,companion:Trained);
            var affected=new HashSet<BattleFighter>(); var lastWave=new HashSet<BattleFighter>();
            int waves=0,ticks=0;
            live.EventRaised+=e=>{
                if (e.Kind==BattleEventKind.WaveStarted)
                {
                    Check(lastWave.All(t=>t.BattleSessionOctopus.OctopusMovementFactor==1 && t.BattleSessionOctopus.OctopusArmorDelta==0 && t.BattleSessionOctopus.OctopusResistanceDelta==0),"wave leaked debuffs");
                    lastWave.Clear(); waves++;
                }
                if (e.Kind==BattleEventKind.PetPulse) {lastWave.Add(e.Target);affected.Add(e.Target);}
                if (e.Kind==BattleEventKind.PeriodicDamage && e.SkillId==51051)
                {
                    Check(lastWave.Contains(e.Target),"tick crossed the wave barrier"); ticks++;
                }
            };
            for (int i=0;i<5400 && live.Status==BattleStatus.Running;i++) live.Tick(1f/30);
            Check(waves==3 && live.Status==BattleStatus.Victory && ticks>0 && affected.Count>1 &&
                affected.All(t=>t.BattleSessionOctopus.OctopusMovementFactor==1 && t.BattleSessionOctopus.OctopusArmorDelta==0 && t.BattleSessionOctopus.OctopusResistanceDelta==0),
                "campaign waves, death or terminal restoration");
            return $"Octopus: both seats, v11 replay, movement ×0.4, seven 560.85-HP ticks, stage 55: {affected.Count} distinct targets, {ticks} ticks";
        }
    }
}
#endif
