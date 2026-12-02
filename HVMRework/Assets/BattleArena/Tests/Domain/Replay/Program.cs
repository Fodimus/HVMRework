using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class VerifyReplays
{
    private static ArenaParty Party(JToken party)
    {
        var pet = party["companion"];
        return new ArenaParty { Companion = pet == null || pet.Type==JTokenType.Null ? null : new CampaignPetLoadout((int)pet["unitId"],(int)pet["rank"],
            (int)pet["level"],(int)pet["stars"],(int)pet["equippedMask"],(int)pet["primaryLevel"],(int)pet["supportLevel"],
            pet.Value<int>("thirdLevel"),pet.Value<int>("auraLevel")),
            Members = party["heroes"].Select(h => new ArenaMember {
            UnitId = (int)h["unitId"], Level = (int)h["level"], Stars = (int)h["stars"], Rank = (int)h["rank"],
            Equipment = h["equipment"].Select(i => (int)i).ToArray(),
            Enchantments = h["enchantments"]?.Select(i => (int)i).ToArray(),
            PetBond = h.Value<int>("bondPetId") == 0 ? null : new ArenaPetBond {
                PetId = (int)h["bondPetId"], PetLevel = (int)h["bondPetLevel"],
                PetRank = (int)h["bondPetRank"], Level = (int)h["bondLevel"] },
            Skills = h["skills"].Select(s => new ArenaSkillLevel { SkillId = (int)s["skillId"], Level = (int)s["level"] }).ToArray()
        }).ToArray() };
    }

    internal static void Main(string[] args)
    {
        CultureInfo.CurrentCulture = CultureInfo.InvariantCulture;
        BattleArena.Tables.GameData.Source = new ToolGameDataSource(args[0]);
        var catalog = FighterCatalog.Load();
        Console.WriteLine($"Проверено сценариев ранения ультимейтами: {UltimateInjuryChecks.Run(catalog)}.");
        Console.WriteLine($"Девять усилений с обходом защиты: {UltimateBypassChecks.Run(catalog)} боевых сценария, плюс щиты, роли, порог HP, промахи и иммунитет.");
        EarlyHomingChecks.Run(catalog);
        InterruptStrikeChecks.Run(catalog);
        PetBondChecks.Run(catalog);
        CompanionChecks.Run(catalog);
        AccuracyBondChecks.Run(catalog);
        CriticalBondChecks.Run(catalog);
        ResourceBondChecks.Run(catalog);
        TaggedPetAuraChecks.Run(catalog, args.Length>11 ? args[11] : null);
        DefensivePetAuraChecks.Run(catalog, args.Length>13 ? args[13] : null);
        RavenWoundsChecks.Run(catalog, args.Length>15 ? args[15] : null);
        CriticalPetAuraChecks.Run(catalog,args.Length>18 ? args[18] : null);
        UtilityPetAuraChecks.Run(catalog,args.Length>19 ? args[19] : null);
        var matches = JArray.Parse(File.ReadAllText(args[1]));
        var events = new List<string> { "match_id\ttick\tseat\tskill_id\tactor_id\ttarget_id\thp_lost\ttarget_hp" };
        var mines = new List<string> { "match_id\ttick\tseat\tevent\tskill_id\ttarget_id\ttarget_role\thp_lost" };
        var companions = new List<string> { "match_id\ttick\tseat\tpet_id\tskill_id\tevent\ttarget_id\tamount\tis_periodic" };
        var accuracy = new List<string> { "match_id\trules\ttick\tseat\tactor_id\ttarget_id\tskill_id\tresult\thit\tdodge\tmiss_chance\thp_removed" };
        var critical = new List<string> { "match_id\trules\ttick\tseat\tactor_id\ttarget_id\tskill_id\tdamage_type\tresult\thp_removed\tcritical_rating\tcritical_coefficient\tcritical_chance" };
        var resources = new List<string> { ResourceTrace.Header };
        var factions = new List<string> { FactionAuraReplay.Header };
        var alliances = new List<string> { AllianceAuraReplay.Header };
        var enchantments = new List<string> { EnchantmentReplay.Header };
        var taggedPetMatches = new List<string> { TaggedPetMatchReplay.Header };
        var defensivePetMatches = new List<string> { DefensivePetMatchReplay.Header };
        var ravenWoundsMatches = new List<string> { RavenWoundsMatchReplay.Header };
        var factionSkillMatches = new List<string> { FactionSkillMatchReplay.Header };
        var utilityPetMatches = new List<string> { UtilityPetMatchReplay.Header };
        var areaControlMatches = new List<string> { AreaControlMatchReplay.Header };
        var injuryMatches = new List<string> { UltimateInjuryMatchReplay.Header };
        var bypassMatches = new List<string> { UltimateBypassMatchReplay.Header };
        var enchantressMatches = new List<string> { EnchantressVolleyMatchReplay.Header };
        var earlyHomingMatches = new List<string> { EarlyHomingMatchReplay.Header };
        foreach (JObject match in matches)
        {
            Replay(match, catalog, events, mines, companions, accuracy, critical, resources);
            if (match.Value<bool>("checkSplitFactionAuras"))
            {
                int rules=match["players"].Min(s=>(int)s["rulesVersion"]);
                FactionAuraReplay.Verify(match,catalog,rules,Party,factions);
            }
            if (match.Value<bool>("checkAllianceMagic"))
            {
                int rules=match["players"].Min(s=>(int)s["rulesVersion"]);
                AllianceAuraReplay.Verify(match,catalog,rules,Party,alliances);
            }
            if (match.Value<bool>("checkEquipmentEnchantments"))
                EnchantmentReplay.Verify(match,catalog,Party,enchantments);
            if (match.Value<bool>("checkTaggedPetAuras"))
                TaggedPetMatchReplay.Verify(match,catalog,Party,taggedPetMatches);
            if (match.Value<bool>("checkDefensivePetAuras"))
                DefensivePetMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),defensivePetMatches);
            if (match.Value<bool>("checkRavenWounds"))
                RavenWoundsMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),ravenWoundsMatches);
            if (match.Value<bool>("checkV22Skills"))
                FactionSkillMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),factionSkillMatches);
            if (match.Value<bool>("checkUtilityPetAuras"))
                UtilityPetMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),utilityPetMatches);
            if (match.Value<bool>("checkAreaControlSkills"))
                AreaControlMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),areaControlMatches);
            if (match.Value<bool>("checkUltimateInjuries"))
                UltimateInjuryMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),injuryMatches);
            if (match.Value<bool>("checkUltimateBypass"))
                UltimateBypassMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),bypassMatches);
            if (match.Value<bool>("checkEnchantressVolley"))
                EnchantressVolleyMatchReplay.Verify(catalog,match,match["players"].Select(Party).ToArray(),enchantressMatches);
            if (match.Value<bool>("checkEarlyHoming"))
                EarlyHomingMatchReplay.Check(catalog,match,match["players"].Select(Party).ToArray(),
                    match["players"].Min(p => (int)p["rulesVersion"]),earlyHomingMatches);
        }
        if (args.Length > 2 && !string.IsNullOrEmpty(args[2])) File.WriteAllLines(args[2], events);
        if (args.Length > 3 && !string.IsNullOrEmpty(args[3])) File.WriteAllLines(args[3], mines);
        if (args.Length > 4 && !string.IsNullOrEmpty(args[4])) File.WriteAllLines(args[4], companions);
        if (args.Length > 5 && !string.IsNullOrEmpty(args[5])) File.WriteAllLines(args[5], accuracy);
        if (args.Length > 6 && !string.IsNullOrEmpty(args[6])) File.WriteAllLines(args[6], critical);
        if (args.Length > 7 && !string.IsNullOrEmpty(args[7])) File.WriteAllLines(args[7], resources);
        if (args.Length > 8 && !string.IsNullOrEmpty(args[8])) File.WriteAllLines(args[8], factions);
        if (args.Length > 9 && !string.IsNullOrEmpty(args[9])) File.WriteAllLines(args[9], alliances);
        if (args.Length > 10 && !string.IsNullOrEmpty(args[10])) File.WriteAllLines(args[10], enchantments);
        if (args.Length > 12 && !string.IsNullOrEmpty(args[12])) File.WriteAllLines(args[12], taggedPetMatches);
        if (args.Length > 14 && !string.IsNullOrEmpty(args[14])) File.WriteAllLines(args[14], defensivePetMatches);
        if (args.Length > 16 && !string.IsNullOrEmpty(args[16])) File.WriteAllLines(args[16], ravenWoundsMatches);
        if (args.Length > 17 && !string.IsNullOrEmpty(args[17])) File.WriteAllLines(args[17], factionSkillMatches);
        if (args.Length > 20 && !string.IsNullOrEmpty(args[20])) File.WriteAllLines(args[20], utilityPetMatches);
        if (args.Length > 21 && !string.IsNullOrEmpty(args[21])) File.WriteAllLines(args[21], areaControlMatches);
        if (args.Length > 22 && !string.IsNullOrEmpty(args[22])) File.WriteAllLines(args[22], injuryMatches);
        if (args.Length > 23 && !string.IsNullOrEmpty(args[23])) File.WriteAllLines(args[23], bypassMatches);
        if (args.Length > 24 && !string.IsNullOrEmpty(args[24])) File.WriteAllLines(args[24], earlyHomingMatches);
        string volleyLog=Environment.GetEnvironmentVariable("BA_ENCHANTRESS_VOLLEY_LOG");
        if (!string.IsNullOrEmpty(volleyLog)) File.WriteAllLines(volleyLog,enchantressMatches);
        Console.WriteLine($"Совпали хеши и победители {matches.Count} матчей.");
    }

    private static void Replay(JObject match, FighterCatalog catalog, List<string> events, List<string> mines, List<string> companions, List<string> accuracy, List<string> critical, List<string> resources)
    {
        string id = (string)match["id"];
        var players = (JArray)match["players"];
        int version = players.Min(p => (int)p["rulesVersion"]);
        var session = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, Party(players[0]), Party(players[1]),
            (uint)match["seed"], match.Value<int?>("timeoutSeconds") ?? 90, rulesVersion: version);
        var resourceTrace = new ResourceTrace(session, id, version, resources);
        for (int seat = 0; seat < 2; seat++)
        {
            var side = seat == 0 ? session.Heroes : session.Enemies;
            foreach (var owner in players[seat]["heroes"])
            {
                int petId = version >= 10 ? owner.Value<int>("bondPetId") : 0;
                var actor = side.Single(h => h.UnitId == (int)owner["unitId"]);
                if (actor.BondPetId != petId)
                    throw new InvalidDataException("Incorrect pet bond in replay: " + id);
                if (petId == 0) continue;
                var pet = BattleArena.Pets.PetCatalog.Load().Get(petId);
                int level = (int)owner["bondLevel"];
                if (actor.BondAttribute != pet.ConnectionStat ||
                    Math.Abs(actor.BondAmount - (pet.ConnectionBase + (level - 1) * pet.ConnectionGrowth)) > 0.0001f)
                    throw new InvalidDataException("Incorrect pet attribute in replay: " + id);
                Console.WriteLine($"  pet={petId} seat={seat} owner={actor.UnitId} {actor.BondAttribute}+{actor.BondAmount}");
            }
        }
        int count = 0;
        var actors = new HashSet<bool>();
        var skills = new HashSet<int>();
        var primarySides = new HashSet<int>();
        var tankSides = new HashSet<int>();
        var petDamageSkills = new HashSet<int>();
        var missed=new int[2];
        var landed=new int[2];
        var jokerMisses=new HashSet<(long tick, int side, int target)>();
        bool recordAccuracy=version>=13 || match.Value<bool>("checkLegacyAccuracy");
        bool recordCritical=version>=14 || match.Value<bool>("checkLegacyCrits");
        var critSides=new HashSet<int>();
        var critTypes=new HashSet<int>();
        int ordinaryHits=0;
        session.EventRaised += e =>
        {
            if (e.IsCritical && (version<14 || e.IsPeriodic || e.Kind!=BattleEventKind.Damage))
                throw new InvalidDataException("Unexpected critical event: "+id);
            if (recordCritical && e.Actor!=null && e.Target!=null && e.Amount>0 && !e.IsPeriodic && e.Kind==BattleEventKind.Damage &&
                catalog.TryGetSkill(e.SkillId,out var damageDefinition))
            {
                int type=e.SkillId==5785 ? 2 : (int)damageDefinition.Fields.Number("damage_type");
                if (type==1 || type==2)
                {
                    int seat=e.Actor.IsEnemy ? 1 : 0;
                    float rating=e.Projectile?.CriticalRating ?? e.Actor.GetAttribute(type==1?"PHYSICAL_CRIT":"MAGICAL_CRIT");
                    float coefficient=e.Actor.TryGetAbility(e.SkillId,out var action) ? action.Number("crit") : damageDefinition.Fields.Number("crit");
                    // A death can remove an aura before this listener runs. Omit a recalculated
                    // melee rating on lethal hits; the engine's recorded critical flag remains exact.
                    bool known=e.Projectile!=null || e.Target.IsAlive;
                    bool hostile=(e.Projectile?.EnemySide ?? e.Actor.CombatEnemySide)!=e.Target.CombatEnemySide;
                    float chance=version<14 || !hostile ? 0 : global::BattleArena.Combat.CriticalPart.CriticalChance(rating,coefficient,e.SkillId);
                    critical.Add(string.Join("\t",id,version,session.ArenaBattle.CurrentTick,seat,e.Actor.UnitId,e.Target.UnitId,e.SkillId,
                        type==1 ? "physical" : "magical",e.IsCritical ? "critical" : "normal",e.Amount.ToString("R"),
                        known?rating.ToString("R"):"",coefficient.ToString("R"),known?chance.ToString("R"):""));
                    if(e.IsCritical){critSides.Add(seat);critTypes.Add(type);}
                    else ordinaryHits++;
                    if(version>=14 && hostile && e.SkillId==5823 && !e.IsCritical)
                        throw new InvalidDataException("A landed 5823 was not critical: "+id);
                }
            }
            if (e.Kind==BattleEventKind.Miss && version<13)
                throw new InvalidDataException("A legacy battle rolled for accuracy: "+id);
            if (recordAccuracy && e.Actor!=null && e.Target!=null && !e.IsPeriodic &&
                (e.Kind==BattleEventKind.Miss || e.Kind==BattleEventKind.Damage) &&
                catalog.TryGetSkill(e.SkillId,out var contact) &&
                (e.SkillId==5785 || contact.Fields.Number("damage_type")==1))
            {
                int side=e.Actor.IsEnemy ? 1 : 0;
                bool echo=e.SkillId==5785 && version>=13;
                string result=echo ? "magic_echo" : e.Kind==BattleEventKind.Miss ? "miss" : "hit";
                float hit=e.Projectile?.HitRating ?? e.Actor.GetAttribute("HIT");
                float dodge=e.Target.GetAttribute("DODGE");
                float chance=echo || version<13 ? 0f : global::BattleArena.Combat.AccuracyPart.PhysicalMissChance(hit,dodge);
                if (result=="miss")
                {
                    if (chance<=0 || e.Amount!=0) throw new InvalidDataException("Invalid physical miss: "+id);
                    missed[side]++;
                    if (e.SkillId==5780) jokerMisses.Add((session.ArenaBattle.CurrentTick,side,e.Target.Slot));
                }
                else if (echo)
                {
                    if (!jokerMisses.Remove((session.ArenaBattle.CurrentTick,side,e.Target.Slot)) || e.Amount<=0)
                        throw new InvalidDataException("Joker magic damage without a matching miss: "+id);
                }
                else landed[side]++;
                accuracy.Add(string.Join("\t",id,version,session.ArenaBattle.CurrentTick,side,e.Actor.UnitId,e.Target.UnitId,e.SkillId,
                    result,hit.ToString("R"),dodge.ToString("R"),chance.ToString("R"),e.Amount.ToString("R")));
            }
            if (session.CompanionPart.IsCampaignPet(e.Actor))
            {
                int seat = e.Actor.IsEnemy ? 1 : 0;
                if (version < 11 || (version == 11 && (e.Actor.UnitId != 5110 || (e.SkillId > 0 && e.SkillId != 51101 && e.SkillId != 51102))))
                    throw new InvalidDataException("Pet event above negotiated version in " + id);
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.PeriodicDamage)
                {
                    if (e.Target == null || e.Target.CombatEnemySide == e.Actor.CombatEnemySide)
                        throw new InvalidDataException("Incorrect pet damage target in " + id);
                    if (e.Amount > 0) petDamageSkills.Add(e.SkillId);
                }
                if (version >= 12)
                    companions.Add(string.Join("\t",id,session.ArenaBattle.CurrentTick,seat,e.Actor.UnitId,e.SkillId,e.Kind,
                        e.Target?.UnitId ?? 0,e.Amount.ToString("R"),e.IsPeriodic ? 1 : 0));
                if ((e.SkillId == 51101 || e.SkillId == 51102) &&
                    (e.Kind == BattleEventKind.PetMineArmed || e.Kind == BattleEventKind.PetMineExploded || e.Kind == BattleEventKind.Damage))
                {
                    int role = (int)e.Target.Definition.UnitFields.Number("role");
                    if (e.Kind == BattleEventKind.Damage && e.SkillId == BombardierMine.SkillId) primarySides.Add(seat);
                    if (e.Kind == BattleEventKind.Damage && e.SkillId == BombardierMine.TankSupportSkillId)
                    {
                        if (role != 2) throw new InvalidDataException("Tank bonus hit a different role.");
                        tankSides.Add(seat);
                    }
                    mines.Add(string.Join("\t", id, session.ArenaBattle.CurrentTick, seat, e.Kind, e.SkillId, e.Target.UnitId, role,e.Amount.ToString("R")));
                }
            }
            if (e.Kind != BattleEventKind.PeriodicDamage) return;
            if (e.Actor.IsEnemy == e.Target.IsEnemy || e.Amount <= 0) throw new InvalidDataException("Invalid HP loss: " + id);
            count++;
            actors.Add(e.Actor.IsEnemy);
            skills.Add(e.SkillId);
            events.Add(string.Join("\t", id, session.ArenaBattle.CurrentTick, e.Actor.IsEnemy ? 1 : 0, e.SkillId, e.Actor.UnitId,
                e.Target.UnitId, e.Amount.ToString("R"), e.Target.Health.ToString("R")));
        };

        int turn = 0;
        foreach (JArray choices in match["turns"])
        {
            if (choices.Count != 2) throw new InvalidDataException("Missing seat: " + id);
            for (int seat = 0; seat < choices.Count; seat++)
            {
                int unitId = (int)choices[seat];
                if (unitId != 0) session.ArenaBattle.QueueArenaUltimate(turn * 30L + 1, seat, unitId);
            }
            session.ArenaBattle.AdvanceArenaTo(++turn * 30L);
        }
        var winner = session.ArenaBattle.ArenaResult == ArenaBattleResult.Draw ? -1 :
            session.ArenaBattle.ArenaResult == ArenaBattleResult.LeftVictory ? 0 : 1;
        if (session.ArenaBattle.ArenaResult == ArenaBattleResult.Running || winner != (int)match["winnerSeat"] ||
            session.ArenaBattle.ArenaStateHash() != (string)match["stateHash"]) throw new InvalidDataException("Outcome differs: " + id);
        if (version < 9 && count != 0) throw new InvalidDataException("Historical match applied periodic damage: " + id);
        if (match.Value<bool>("checkDualMines") && (primarySides.Count!=2 || tankSides.Count!=2))
            throw new InvalidDataException("Both teams must deal mine and tank bonus damage in " + id);
        if (match["petDamageSkills"] is JArray expectedPetSkills && !petDamageSkills.SetEquals(expectedPetSkills.Select(x => (int)x)))
            throw new InvalidDataException("Unexpected companion damage skills in " + id);
        if (match.Value<bool>("checkPhysicalMisses") && (missed.Min()==0 || landed.Min()==0 || jokerMisses.Count!=0))
            throw new InvalidDataException("Missing misses, landed physical hits or Joker follow-up in "+id);
        if (match.Value<bool>("checkCriticalHits") && (critSides.Count!=2 || critTypes.Count!=2 || ordinaryHits==0))
            throw new InvalidDataException("Missing physical, magical, two-sided or non-critical hits in "+id);
        if (match.Value<bool>("checkResourceBonds")) resourceTrace.CheckBondedTeams();
        var expected = match["periodicSkills"];
        if (expected != null && (!skills.SetEquals(expected.Select(s => (int)s)) || actors.Count != 2))
            throw new InvalidDataException("Periodic skill or team differs: " + id);
        Console.WriteLine($"v{version} {id} turns={turn} ticks={count} teams={actors.Count} skills={string.Join(",",skills.OrderBy(s=>s))} hash={session.ArenaBattle.ArenaStateHash()}");
    }
}
