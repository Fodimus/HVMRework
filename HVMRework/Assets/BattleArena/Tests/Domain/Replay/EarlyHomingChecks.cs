using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class EarlyHomingChecks
{
    // Independent values from skills, skill_slots, animations and the published v26 survey.
    static readonly (int owner,int skill,string route,int rank,int level,int speed,int gap,int range,int radius,
        int mark,int second,string art)[] Inputs={
        (2,21,"basic",1,1,850,100,385,0,12,0,"AttackArrow"),
        (3,31,"basic",1,1,500,120,296,0,15,0,"animation_harpy_bullet"),
        (12,121,"basic",1,1,700,100,280,0,10,0,"animation_Karma_bullet"),
        (45,451,"basic",1,1,550,110,372,0,12,0,"animation_ForestPriestess_bullet_atk"),
        (2,22,"auto",2,1,600,100,475,0,27,0,"animation_Arrow_arrow"),
        (45,452,"auto",2,1,550,110,380,0,33,0,"animation_ForestPriestess_bullet_atk2"),
        (10,100,"manual",1,1,700,300,800,0,25,0,"animation_AccFang_sp1_spear"),
        (10,103,"auto",4,21,700,300,440,150,15,30,"animation_AccFang_sp3_spear")
    };

    static void Check(bool ok,string message)
    {
        if (!ok) throw new InvalidOperationException("Early homing projectiles: "+message);
    }

    class Fixture
    {
        internal readonly BattleSession Battle;
        internal readonly BattleFighter Actor, Support;
        internal readonly IReadOnlyList<BattleFighter> Targets;
        internal readonly List<(long tick,BattleEvent e)> Events=new List<(long,BattleEvent)>();
        internal readonly int Facing;
        internal readonly int Skill;

        internal Fixture(FighterCatalog catalog,int skill,bool right,int version,float distance=210,uint seed=779,bool combatRolls=false)
        {
            var spec=Inputs.Single(r=>r.skill==skill);
            Skill=skill;
            Facing=right?-1:1;
            ArenaMember Member(int id,int rank=1)=>new ArenaMember {UnitId=id,Level=65,Stars=2,Rank=rank};
            var party=new ArenaParty{Members=new[]{Member(spec.owner,Math.Max(spec.rank,2)),
                Member(combatRolls?19:spec.owner==2?39:2,7)}};
            var other=new ArenaParty{Members=new[]{Member(1),Member(4),Member(12)}};
            if(combatRolls)other.Companion=new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41);
            Battle=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?other:party,right?party:other,seed,90,80,version);
            var allies=right?Battle.Enemies:Battle.Heroes;
            Actor=allies[0];Support=allies[1];Targets=right?Battle.Heroes:Battle.Enemies;
            foreach(var unit in allies.Concat(Targets))
            {
                unit.PositionY=0;
                if(unit!=Actor)unit.StunRemaining=180;
                foreach(var ability in unit.AutomaticAbilities)
                    if(unit!=Actor || ability.SkillId!=skill)ability.CooldownRemaining=180;
            }
            Actor.PositionX=0;Support.PositionX=-90*Facing;
            Targets[0].PositionX=distance*Facing;
            Targets[1].PositionX=1300*Facing;Targets[2].PositionX=1400*Facing;
            if(spec.route!="basic")Actor.AttackTimer=180;
            if(spec.route=="manual")
            {
                Actor.Energy=Actor.MaxEnergy;
                Check(Battle.ArenaBattle.QueueArenaUltimate(100,right?1:0,Actor.UnitId),"queue "+skill);
            }
            Battle.EventRaised+=e=>
            {
                if(e.Actor!=Actor || e.SkillId!=skill)return;
                Events.Add((Battle.ArenaBattle.CurrentTick,e));
            };
        }

        internal void Until(Func<bool> condition,int maxTicks=460)
        {
            long end=Battle.ArenaBattle.CurrentTick+maxTicks;
            while(!condition()&&Battle.ArenaBattle.CurrentTick<end&&Battle.Status==BattleStatus.Running)
                Battle.ArenaBattle.AdvanceArenaTo(Battle.ArenaBattle.CurrentTick+1);
            Check(condition(),"timed out waiting for "+Skill+" at "+Battle.ArenaBattle.CurrentTick);
        }

        internal BattleProjectile FirstShot()
        {
            Until(()=>Events.Any(p=>p.e.Kind==BattleEventKind.ProjectileLaunched));
            return Events.First(p=>p.e.Kind==BattleEventKind.ProjectileLaunched).e.Projectile;
        }
    }

    static void Matrix(FighterCatalog catalog)
    {
        bool LearnsSpears(int heroLevel,int rank,int learned,int rules)
        {
            var owner=new ArenaMember{UnitId=10,Level=heroLevel,Rank=rank,Stars=2,
                Skills=learned<0?Array.Empty<ArenaSkillLevel>():new[]{new ArenaSkillLevel{SkillId=103,Level=learned}}};
            var other=new ArenaMember{UnitId=1,Level=23,Rank=1,Stars=1};
            return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,new ArenaParty{Members=new[]{owner}},new ArenaParty{Members=new[]{other}},
                177,rulesVersion:rules).Heroes[0].AutomaticAbilities.Any(a=>a.SkillId==103);
        }
        Check(LearnsSpears(21,4,21,27) && !LearnsSpears(21,4,20,27) && !LearnsSpears(20,4,-1,27) &&
            !LearnsSpears(21,3,21,27) && !LearnsSpears(21,4,0,27) && LearnsSpears(21,4,20,26),
            "two-spear rank/initial level/version");
        foreach(var spec in Inputs)
        {
            Check(catalog.TryGetFighter(spec.owner,out var definition) && global::BattleArena.Combat.ProjectilesPartComponent.IsEarlyHomingSkill(spec.skill),"owner "+spec.owner);
            var slot=definition.AssignedSkills.Single(a=>a.SkillId==spec.skill).Fields;
            Check(slot.Number("unlock")==spec.rank && slot.Number("init_level")==spec.level,"slot "+spec.skill);
            foreach(int version in new[]{26,27}) foreach(bool right in new[]{false,true})
            {
                var f=new Fixture(catalog,spec.skill,right,version,83);
                Check(f.Actor.TryGetAbility(spec.skill,out var ability),"missing learned attack "+spec.skill);
                var fields=ability.Skill.Fields;
                Check(fields.Number("track_type")==1 && fields.Flag("aim_target") && !fields.Flag("tile_piercing") &&
                    fields.Text("tile_art")==spec.art && fields.Number("tile_speed_xy")==spec.speed &&
                    fields.Number("tile_min_gap")==spec.gap && fields.Number("max_range")==spec.range &&
                    fields.Number("aoe_radius")==spec.radius && fields.Number("chain_jumps")==0 &&
                    fields.Number("tile_speed_z")==0 && fields.Number("tile_gravity")==0,"published flight row "+spec.skill);
                var action=spec.route=="manual"?BattleEventKind.Ultimate:BattleEventKind.Attack;
                f.Until(()=>f.Events.Any(p=>p.e.Kind==action));
                var cast=f.Events.First(p=>p.e.Kind==action);
                Check(cast.e.Target==f.Targets[0],"committed recipient "+spec.skill);
                if(spec.skill==103)
                {
                    // Both neighbours share the same X; Y alone determines which is
                    // included. Set positions at a completed simulation tick boundary.
                    f.Targets[1].PositionX=f.Targets[2].PositionX=f.Targets[0].PositionX;
                    f.Targets[1].PositionY=149;f.Targets[2].PositionY=151;
                }
                int places=spec.radius>0?2:1;
                var marks=spec.second==0?new[]{spec.mark}:new[]{spec.mark,spec.second};
                int travel=(int)Math.Ceiling(Math.Max(83,spec.gap)*30.0/spec.speed);
                f.Battle.ArenaBattle.AdvanceArenaTo(cast.tick+marks.Last()+(version==27?travel:0));
                var launches=f.Events.Where(p=>p.e.Kind==BattleEventKind.ProjectileLaunched).ToArray();
                var contacts=f.Events.Where(p=>p.e.Kind==BattleEventKind.Damage).ToArray();
                Check(launches.Length==(version==27?marks.Length:0) && contacts.Length==marks.Length*places,
                    $"v{version} count {spec.skill}/{right}: {launches.Length}/{contacts.Length}");
                for(int i=0;i<marks.Length;i++)
                {
                    long release=cast.tick+marks[i],arrival=release+(version==27?travel:0);
                    var shot=version==27?launches[i].e.Projectile:null;
                    if(shot!=null)Check(launches[i].tick==release && shot.LaunchTick==release && shot.ReleaseNumber==i+1 &&
                        shot.IsEarlyHoming && shot.Target==cast.e.Target && shot.BattleSessionPiercing.LaunchX==0 && shot.BattleSessionPiercing.LaunchY==0,
                        "wrong origin or authored release "+spec.skill);
                    var landed=contacts.Where(p=>p.tick==arrival).Select(p=>p.e).ToArray();
                    Check(landed.Length==places && landed.All(e=>e.Amount>0 && e.Projectile==shot) &&
                        landed.Select(e=>e.Target).SequenceEqual(f.Targets.Take(places)),"arrival timing/area "+spec.skill);
                    if(spec.skill==22 || spec.skill==100)
                    {
                        var control=f.Events.Single(p=>p.e.Kind==(spec.skill==22?BattleEventKind.Slow:BattleEventKind.Stun));
                        Check(control.tick==arrival && control.e.Projectile==shot && control.e.Amount==(spec.skill==22?5:2),"control timing");
                    }
                }
            }
        }
    }

    static void Lifetimes(FighterCatalog catalog)
    {
        foreach(bool right in new[]{false,true})
        {
            foreach(string end in new[]{"target died","target charmed","caster died","caster charmed","aura ended"})
            {
                var f=new Fixture(catalog,31,right,27,270);
                var shot=f.FirstShot();var victim=f.Targets[0];
                float before=victim.Health;float attackAtRelease=shot.Power;
                f.Battle.ArenaBattle.AdvanceArenaTo(shot.LaunchTick+2);
                float x=shot.X;victim.PositionY=90;
                f.Battle.ArenaBattle.AdvanceArenaTo(shot.LaunchTick+3);
                Check(shot.Y>0 && (shot.X-x)*f.Facing>0 && shot.IsFlying,"steering in X and Y");
                if(end=="target died")victim.Health=0;
                if(end=="target charmed")victim.CharmRemaining=60;
                if(end=="caster died")f.Actor.Health=0;
                if(end=="caster charmed")f.Actor.CharmRemaining=60;
                if(end=="aura ended")
                {
                    f.Support.Health=0;
                    Check(attackAtRelease>f.Actor.GetAttribute("PHYSICAL_DAMAGE"),"source attack aura did not change");
                }
                f.Until(()=>!shot.IsFlying,40);
                var hits=f.Events.Where(p=>p.e.Kind==BattleEventKind.Damage && p.e.Projectile==shot).ToArray();
                if(end.StartsWith("target",StringComparison.Ordinal))
                    Check(hits.Length==0 && victim.Health==(end=="target died"?0:before),"invalidated shot damaged someone");
                else
                {
                    Check(hits.Length==1 && hits[0].e.Target==victim && shot.X==victim.PositionX && shot.Y==victim.PositionY,
                        "lost released bolt or changed allegiance");
                    var e=hits[0].e;
                    float defense=Math.Max(0,victim.Armor-shot.Penetration);
                    float expected=(float)Math.Round(attackAtRelease*(e.IsCritical?1.5f:1)*100/(100+defense));
                    Check(e.Amount==expected && before-victim.Health==expected,"damage did not use release snapshot");
                }
            }
        }
    }

    static void Checkpoint(FighterCatalog catalog)
    {
        var live=new Fixture(catalog,103,false,27,318);
        long release=live.FirstShot().LaunchTick;
        live.Battle.ArenaBattle.AdvanceArenaTo(release+4);
        var restored=new Fixture(catalog,103,false,27,318);
        restored.Battle.ArenaBattle.AdvanceArenaTo(release+4);
        for(long tick=release+4;tick<=release+50;tick++)
        {
            live.Battle.ArenaBattle.AdvanceArenaTo(tick);restored.Battle.ArenaBattle.AdvanceArenaTo(tick);
            Check(live.Battle.ArenaBattle.ArenaStateHash()==restored.Battle.ArenaBattle.ArenaStateHash(),"cold replay tick "+tick);
        }
    }

    static void AreaAtContact(FighterCatalog catalog)
    {
        foreach(bool right in new[]{false,true})
        {
            var f=new Fixture(catalog,103,right,27,318);
            var first=f.FirstShot();
            var a=f.Targets[0];var b=f.Targets[1];var c=f.Targets[2];
            b.PositionX=c.PositionX=a.PositionX;
            b.PositionY=149;c.PositionY=151;
            f.Until(()=>!first.IsFlying);
            var recipients=f.Events.Where(p=>p.e.Projectile==first && p.e.Kind==BattleEventKind.Damage).Select(p=>p.e.Target);
            Check(recipients.SequenceEqual(new[]{a,b}),"first circle sampled before reaching its target");
            b.PositionY=151;c.PositionY=149;
            f.Until(()=>f.Events.Count(p=>p.e.Kind==BattleEventKind.ProjectileLaunched)==2);
            var second=f.Events.Last(p=>p.e.Kind==BattleEventKind.ProjectileLaunched).e.Projectile;
            f.Until(()=>!second.IsFlying);
            recipients=f.Events.Where(p=>p.e.Projectile==second && p.e.Kind==BattleEventKind.Damage).Select(p=>p.e.Target);
            Check(recipients.SequenceEqual(new[]{a,c}),"second circle reused the first recipients");
        }
    }

    static void ImpactRolls(FighterCatalog catalog)
    {
        bool normal=false,critical=false,miss=false;
        for(uint i=1;i<=96 && !(normal&&critical&&miss);i++)
        {
            var f=new Fixture(catalog,22,false,27,230,unchecked(i*2654435761u),true);
            f.Actor.Health=f.Actor.MaxHealth*.5f;
            var shot=f.FirstShot();
            Check(shot.LifeStealRating>0,"rank-four Dark Lord aura missing");
            f.Support.Health=0;
            Check(f.Actor.GetAttribute("VAMPIREV")<shot.LifeStealRating,"life steal must now depend on the release snapshot");
            f.Until(()=>!shot.IsFlying);
            var hit=f.Events.Where(p=>p.e.Projectile==shot && (p.e.Kind==BattleEventKind.Miss||p.e.Kind==BattleEventKind.Damage)).ToArray();
            Check(hit.Length==1 && hit[0].tick>shot.LaunchTick,"duplicate or early physical resolution");
            var slows=f.Events.Where(p=>p.e.Kind==BattleEventKind.Slow&&p.e.Projectile==shot).ToArray();
            var heals=f.Events.Where(p=>p.e.IsLifeSteal).ToArray();
            if(hit[0].e.Kind==BattleEventKind.Miss)
            {
                miss=true;Check(slows.Length==0&&heals.Length==0,"miss granted slowing or life steal");
            }
            else
            {
                critical|=hit[0].e.IsCritical;normal|=!hit[0].e.IsCritical;
                Check(slows.Length==1 && slows[0].tick==hit[0].tick && heals.Length==1 && heals[0].tick==hit[0].tick &&
                    heals[0].e.Amount==(float)Math.Round(hit[0].e.Amount*global::BattleArena.Combat.LifeStealPart.LifeStealFraction(shot.LifeStealRating,100)),
                    "physical hit did not grant exactly its own slow and heal");
            }
        }
        Check(normal&&critical&&miss,"no critical, normal, or evaded physical contact");
    }

    static void Campaigns(FighterCatalog catalog)
    {
        var stages=CampaignCatalog.Load();
        var measured=new HashSet<int>();
        void Play(int id,int[] members,int level,int rank,int[] required)
        {
            Check(stages.TryGetStage(id,out var stage),"campaign stage "+id);
            var b=new BattleSession(catalog,stages,stage,members,_=>level,null,_=>rank){AutoPartyUltimates=true};
            var launched=new Dictionary<BattleProjectile,int>();
            var contacts=new HashSet<int>();
            b.EventRaised+=e=>
            {
                if(e.Kind==BattleEventKind.WaveStarted)
                    Check(b.ProjectilesPartComponent.Projectiles.Count==0 && launched.All(p=>!p.Key.IsFlying),"shot leaked across waves");
                if(!global::BattleArena.Combat.ProjectilesPartComponent.IsEarlyHomingSkill(e.SkillId))return;
                if(e.Kind==BattleEventKind.ProjectileLaunched)
                {
                    Check(e.Projectile.IsFlying && e.Projectile.LaunchTick==b.ArenaBattle.CurrentTick,"launch event not at release");
                    launched.Add(e.Projectile,b.WaveNumber);
                }
                if(e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Miss)return;
                Check(e.Projectile!=null && launched.TryGetValue(e.Projectile,out int wave)&&wave==b.WaveNumber &&
                    b.ArenaBattle.CurrentTick>e.Projectile.LaunchTick && !e.Projectile.IsFlying,"early or stale campaign contact "+e.SkillId);
                if(e.Kind!=BattleEventKind.Damage || e.Amount<=0)return;
                contacts.Add(e.SkillId);
                if(measured.Add(e.SkillId))
                    Console.WriteLine($"EARLY_HOMING_CAMPAIGN stage={id} wave={b.WaveNumber} owner={e.Actor.UnitId} enemy={e.Actor.IsEnemy} skill={e.SkillId} target={e.Target.UnitId} release={e.Projectile.LaunchTick} hp_tick={b.ArenaBattle.CurrentTick} lost={e.Amount}");
            };
            for(int tick=0;tick<=stage.TimeoutSeconds*30 && b.Status==BattleStatus.Running;tick++)b.Tick(1f/30);
            Check(b.Status==BattleStatus.Victory && required.All(contacts.Contains) && !b.ProjectilesPartComponent.Projectiles.Any() &&
                launched.All(p=>!p.Key.IsFlying),"campaign finish/required shots on stage "+id);
        }
        Play(1,new[]{1,2,45},2,1,new[]{21,451});
        Play(1,new[]{1,3,12},2,1,new[]{31,121});
        Play(3,new[]{1,45},2,1,new[]{100});
        Play(9,new[]{1,2,45,4},8,2,new[]{22});
        Play(18,new[]{1,2,45,4},11,2,new[]{452});
        Play(27,new[]{31,10,14,1,45},25,4,new[]{103});
        Check(measured.Count==Inputs.Length,"missing real campaign hit");
    }

    internal static void Run(FighterCatalog catalog)
    {
        Matrix(catalog);
        Lifetimes(catalog);
        AreaAtContact(catalog);
        Checkpoint(catalog);
        ImpactRolls(catalog);
        Campaigns(catalog);
        Console.WriteLine("Ранние снаряды: проверены 8 действий в кампании и 32 зеркальных сценария v26/v27.");
    }
}
