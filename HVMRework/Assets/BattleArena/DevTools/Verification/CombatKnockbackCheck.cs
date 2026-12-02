#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CombatKnockbackCheck
    {
        // Independent transcription from skills, skill_slots and the rig's atk2/atk3 marker.
        // id, release tick offset, push distance, air ticks, recipients, base, growth, coefficient, magic.
        static readonly (int id, int marker, int distance, int ticks, int hits, float power, float growth, float mul, bool magic)[] Cases =
        {
            (342,15,30,6,2,112,14.3f,.65f,false), (443,36,20,9,2,10.2f,10.2f,.85f,false),
            (5543,27,10,9,2,10,40,1,true), (5552,27,40,9,2,10,25,1,false),
            (5622,19,40,9,1,10,30,1,false), (5862,20,100,9,1,10,20,.5f,false),
            (6292,27,50,9,2,10,30,1,true), (6553,27,90,9,2,12,60,1.3f,false),
            (6632,27,90,15,2,10,40,1,false), (6713,21,100,15,2,10,40,1,true),
            (7193,21,90,9,2,20,70,1,false)
        };

        static ArenaMember Hero(int id, int rank = 7, int level = 41) =>
            new ArenaMember {UnitId = id, Level = level, Rank = rank, Stars = 1};
        static ArenaParty Team(params int[] ids) => new ArenaParty {Members = ids.Select(id => Hero(id)).ToArray()};
        static void Require(bool ok, string reason) { if (!ok) throw new InvalidOperationException("Knockback: " + reason); }
        static bool Close(float a, float b) => Math.Abs(a - b) < .005f;

        public static void Run()
        {
            Archive();
            VerifyReplacementAndDeath();
            var catalog = FighterCatalog.Load();
            foreach (var row in Cases)
            foreach (bool mirrored in new[] {false, true})
            {
                int id = row.id, rank = id % 10 == 3 ? 4 : 2;
                var party = Team(id / 10);
                var s = party.Members[0];
                s.Rank = rank-1;
                Require(!global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,party,Team(1),6).Heroes[0].AutomaticAbilities.Any(a=>a.SkillId==id), "locked rank " + id);
                s.Rank = rank;
                s.Skills = new[] {new ArenaSkillLevel {SkillId=id,Level=23}};
                var opponents = new ArenaParty {Members = new[] {Hero(1,1,23), Hero(2,1,23), Hero(4,1,23)}};
                var b = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirrored ? opponents : party,mirrored ? party : opponents,6,healthMultiplier:20);
                var actor = mirrored ? b.Enemies[0] : b.Heroes[0];
                var targets = mirrored ? b.Heroes : b.Enemies;
                var origins = new Dictionary<BattleFighter,(float x,float y)>();
                var amounts = new Dictionary<BattleFighter,BattleEvent>();
                var displacements = new HashSet<BattleFighter>();
                bool interrupted = false;
                int sign = mirrored ? -1 : 1;
                for (int i=0; i<targets.Count; i++)
                {
                    var target = targets[i];
                    target.PositionX = sign * (i==0 ? 70 : i==1 ? 115 : 1200);
                    target.PositionY = i==1 ? 35 : 0;
                    target.CastTime = target.GlobalTimer = 60;
                    origins[target] = (target.PositionX,target.PositionY);
                }
                actor.PositionX = actor.PositionY = actor.GlobalTimer = 0;
                actor.AttackTimer = 90;
                foreach (var a in actor.AutomaticAbilities) a.CooldownRemaining = a.SkillId==id ? 0 : 90;
                int castGeneration = targets[0].CastGeneration;
                b.EventRaised += e =>
                {
                    if(e.Actor!=actor || e.SkillId!=id) return;
                    if(e.Kind==BattleEventKind.Damage) amounts.Add(e.Target,e);
                    if(e.Kind!=BattleEventKind.Knockback) return;
                    Require(b.ArenaBattle.CurrentTick==row.marker+1 && e.Amount==row.distance && displacements.Add(e.Target), "release " + id);
                    interrupted |= e.Target.CastTime==0;
                };
                b.ArenaBattle.AdvanceArenaTo(row.marker);
                Require(amounts.Count==0 && displacements.Count==0, "premature " + id);
                b.ArenaBattle.AdvanceArenaTo(row.marker+1);
                Require(amounts.Count==row.hits && displacements.SetEquals(amounts.Keys) && displacements.Contains(targets[0]) &&
                    !displacements.Contains(targets[2]), "recipients " + id);
                Require(interrupted==(id==7193 || id==443) && (targets[0].CastGeneration!=castGeneration)==interrupted, "cast interruption " + id);
                Require((targets[0].StunRemaining==1)==(id==443), "separate stun " + id);
                foreach(var entry in amounts)
                {
                    var target=entry.Key;
                    float power = row.power + 22*row.growth + row.mul*actor.GetAttribute(row.magic?"MAGIC_STRENGTH":"PHYSICAL_DAMAGE");
                    float resist = row.magic ? target.Resistance-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE") :
                        target.Armor-actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION");
                    if (entry.Value.IsCritical) power *= 1.5f;
                    Require(entry.Value.Amount==Mathf.Round(power*100/(100+Math.Max(0,resist))), "damage " + id);
                }
                int middle = row.ticks/2;
                b.ArenaBattle.AdvanceArenaTo(row.marker+1+middle);
                foreach(var target in displacements)
                {
                    var pos=origins[target];
                    float progress=middle/(float)row.ticks;
                    float dx=target.PositionX-pos.x,dy=target.PositionY-pos.y;
                    Require(Close(Mathf.Sqrt(dx*dx+dy*dy),progress*row.distance) &&
                        Close(target.KnockbackLift,4*progress*(1-progress)) && dx*sign>0, "arc " + id);
                }
                b.ArenaBattle.AdvanceArenaTo(row.marker+1+row.ticks);
                foreach(var target in displacements)
                {
                    var pos=origins[target];
                    float dx=target.PositionX-pos.x,dy=target.PositionY-pos.y;
                    Require(Close(Mathf.Sqrt(dx*dx+dy*dy),row.distance) && target.KnockbackLift==0 &&
                        target.Displacement==null, "landing " + id);
                }
                if(!mirrored) Debug.Log($"KNOCKBACK skill={id} hits={displacements.Count} first={amounts[targets[0]].Amount} distance={row.distance} airTicks={row.ticks}");
            }
        }

        static void VerifyReplacementAndDeath()
        {
            var party=Team(663,719);
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),party,Team(1,2),91,healthMultiplier:20);
            var first=fight.Heroes[0]; var second=fight.Heroes[1];
            var target=fight.Enemies[0];
            target.PositionX=65; target.PositionY=0; target.CastTime=60;
            fight.Enemies[1].PositionX=1000; fight.Enemies[1].CastTime=60;
            foreach(var f in fight.Heroes)
            {
                f.AttackTimer=90; f.GlobalTimer=0; f.PositionX=f.PositionY=0;
                foreach(var a in f.AutomaticAbilities) a.CooldownRemaining=
                    a.SkillId==6632 ? 0 : a.SkillId==7193 ? .45f : 90;
            }
            float replacementX=0;
            fight.EventRaised+=e=>
            {
                if(e.Kind==BattleEventKind.Knockback && e.Actor==second && e.Target==target)
                    replacementX=target.PositionX;
            };
            fight.ArenaBattle.AdvanceArenaTo(35);
            Require(replacementX>65 && replacementX<155 && target.Displacement!=null, "replacement begins at the current position");
            fight.ArenaBattle.AdvanceArenaTo(44);
            Require(Close(target.PositionX,replacementX+90) && target.Displacement==null,"second push replaces first remainder");

            // Put a second legal cast through the same action -> marker -> damage path.
            first.GlobalTimer=first.CastTime=0;
            first.AutomaticAbilities.Single(a=>a.SkillId==6632).CooldownRemaining=0;
            target.CastTime=60; target.PositionX=80;
            fight.ArenaBattle.AdvanceArenaTo(73);
            Require(target.Displacement!=null && target.KnockbackLift>0, "second cast did not lift target");
            target.Health=0;
            fight.ArenaBattle.AdvanceArenaTo(74);
            Require(target.Displacement==null && target.KnockbackLift==0,"stale displacement after death");
        }

        static void Archive()
        {
            // Frozen initial and 480-tick hashes from the preceding v5 Mono assembly.
            string[] initial = {
                "f0c7850ae2369e46f7e6c7c721d06b647ab105fc6ef8994a55fe3d6d3a1f75c8",
                "a511d70c31957171bc564c91f352bd2a44bb599ac90ec14c5ed9da3d620c990f",
                "f017136fff91fa640e0f06d7494eaffbca846546894dfef2a5d0721749b637f7",
                "c5f1ffbddd2cfa47fd4622cf45b9edd13d781b023f5674e3e40e5143092b0bb0",
                "59e055ac3193804c38f20823a6db63cab74fd82f05032e4cba7d409fb743caf1",
                "b0c290aef0943bcaf9565b959aeb8a835dd1a7e1c3f12d34a936e0c4eaf181d0"};
            string[] later = {
                "71a070847ab5dc8223ba10df5a9830ec050db3327e9e3bb46d9e21aa543867ce",
                "bba21354a59599766c98166ef7a239742f13376e2dda25f018923a686a84e55a",
                "a3df950df25522b16c4998d4de0d3e7d0e4055928beaf69f1910965176f11dc9",
                "2b19b48a3b8e5d9db13506f78a4aa5ea19c053d49640eeefff1e15db30e21f5a",
                "38c6a86f13c39632519cab1728b22644dde6b432cc18f5bcafe205788d20bed6",
                "5deeec3c0caf75fa7d4b95d9bb76b6d9e6140b0bf43f2f84822f5e905bbfeee8"};
            for(int v=0;v<=5;v++)
            {
                var b=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),Team(34,719,593,10,660),Team(629,663,4,2,45),7193,90,4,v);
                Require(b.ArenaBattle.ArenaStateHash()==initial[v],"archived initial " + v);
                Require(!b.Heroes.Concat(b.Enemies).SelectMany(f=>f.AutomaticAbilities).Any(a=>global::BattleArena.Combat.KnockbackPart.IsKnockbackStrike(a.SkillId)),"archived slot " + v);
                b.ArenaBattle.AdvanceArenaTo(480);
                if(Type.GetType("Mono.Runtime")!=null) Require(b.ArenaBattle.ArenaStateHash()==later[v],"archived Mono tick 480 " + v);
            }
        }
    }
}
#endif
