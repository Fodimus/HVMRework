using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Server;
using BattleArena.Tables;

class Program
{
    // Impact-specific branches in ResolveImpacts and ApplyImpact. Target selection,
    // presentation and shared casts are independent of this annotation.
    static readonly HashSet<int> NamedImpacts = new() {20, 42, 102, 163, 180, 320, 392, 5163, 5182, 5400, 5472, 5500, 5733, 6460, 6570, 7002, 7010};
    static readonly HashSet<int> ControlBuffs = new() {3,5,6,7,10,14,18,21,32,33,35,52,68,258,1010};
    static readonly HashSet<string> PetCombatStats = new() {
        "HP","STRENGTH","INTELLIGENCE","AGILITY","PHYSICAL_DAMAGE","MAGIC_STRENGTH",
        "PHYSICAL_ARMOR","MAGIC_RESISTANCE","IGNORE_MAGIC_RESISTANCE","HEAL_MOD","HIT","PHYSICAL_CRIT","MAGICAL_CRIT",
        "VAMPIREV","HP_RECOVERY","ENERGY_SUPPLY"
    };

    static string PetRoute(FighterCatalog catalog, PetDefinition pet)
    {
        var ownerId = pet.HeroIds.First(id => catalog.TryGetFighter(id, out _));
        catalog.TryGetFighter(ownerId, out var owner);
        var bond = new ArenaPetBond { PetId=pet.Id, PetLevel=130, PetRank=12, Level=3 };
        var actor = new BattleFighter(catalog, owner, 1, 130, 1, true, false, 0, 1, 1, null,
            default, _ => true, petBond: bond);
        if (actor.BondPetId != pet.Id || actor.BondAttribute != pet.ConnectionStat ||
            actor.BondAmount != pet.ConnectionBase + 2 * pet.ConnectionGrowth)
            throw new InvalidDataException("Pet bond unavailable to the compatible owner: " + pet.Id);
        return PetCombatStats.Contains(actor.BondAttribute) ? "pet_bond_combat_stat" : "pet_bond_attribute_only";
    }

    static string ImpactComponent(int unitId, FighterSkill skill, string route)
    {
        if (route != "basic" && route != "manual" && route != "automatic") return route;
        if (skill.Id == BattleSession.EnchantressVolley) return "five_shot_critical_volley";
          if (ProjectilesPartComponent.IsEarlyHomingSkill(skill.Id)) return "aimed_projectile";
          if (StunningStrikesPart.IsInterruptStrike(skill.Id)) return "area_attack_interrupt";
        if (skill.Id==5502 || skill.Id==5823) return "targeted_critical_shot";
        if (SingleLinkSpellsPart.IsSingleLinkSpell(skill.Id)) return "single_link_impact";
        if (PiercingPart.IsPiercingSpell(skill.Id)) return "piercing_projectile";
        if (StunningStrikesPart.IsStunningStrike(skill.Id)) return skill.Id==502 ? "area_stun" : "stun_and_knockback";
        if (PeriodicEffectCatalog.TryGet(unitId, skill.Id, out var periodic))
            return periodic.HasDirectHit ? "direct_and_periodic_damage" : "periodic_damage";
        if (NamedImpacts.Contains(skill.Id) || KnockbackPart.IsKnockbackStrike(skill.Id)) return "named_impact";
        var fields = skill.Fields;
        int damage = (int)fields.Number("damage_type");
        if (ControlBuffs.Contains((int)fields.Number("buff_id"))) return "known_buff";
        bool positive = fields.Number("base_value") > 0 || (fields.Number("plus_mul") > 0 && fields.Text("plus_attr").Length > 0);
        if (positive && (damage == 1 || damage == 2)) return "generic_direct_damage";
        if (positive && damage == 3) return "generic_healing";
        return "other_or_no_base_impact";
    }

    static int Main(string[] args)
    {
        if (args.Length < 1 || args.Length > 2)
        {
            Console.Error.WriteLine("Pass the Fighters.battlefighters file and an optional output TSV path.");
            return 1;
        }
        var catalog = FileGameDataSource.Deserialize<FighterCatalog>(File.ReadAllText(args[0]));
        GameData.Source = new CoverageTables(catalog, new FileGameDataSource(AppContext.BaseDirectory));
        var companions = CompanionCoverage.Measure(catalog);
        BattleArena.Verification.JokerRuptureCheck.Run(catalog);
        BattleArena.Verification.CombatSingleLinkCheck.Run(catalog);
        BattleArena.Verification.CombatPiercingCheck.Run(catalog);
        BattleArena.Verification.CombatStunningStrikesCheck.Run(catalog);
        if (!RavenWoundsChecks.Measure(catalog)) throw new InvalidDataException("Raven's trained ultimate did not deal additional damage.");
        var entries = new List<(int Unit, int UnitType, int Slot, int Skill, string Route, string Name, int Buff, int Chain, string Description, string Impact)>();
        foreach (var fighter in catalog.Fighters)
        {
            // Both level and rank exceed all published gates. The enemy path avoids equipment
            // and rank stat asset loads. No positive rank threshold can filter an assignment.
            foreach (var assignment in fighter.AssignedSkills)
                foreach (var field in new[] { "unlock", "unlock_monster", "init_level" })
                    if (assignment.Fields.Number(field) > 1000) throw new InvalidDataException("Uncovered level/rank gate.");
            var actor = new BattleFighter(catalog, fighter, 1, 1000, 1, true, false, 0, 1, 1, null,
                default(CampaignRankStats), _ => true, fighterRank: 1000);
            var automatic = actor.AutomaticAbilities.Select(a => a.SkillId).ToHashSet();
            for (int index=0; index<fighter.AssignedSkills.Count; index++)
            {
                var assignment = fighter.AssignedSkills[index];
                if (!catalog.TryGetSkill(assignment.SkillId, out var skill)) throw new InvalidDataException("Missing referenced skill.");
                int type = (int)skill.Fields.Number("active_type");
                string route;
                if (skill.Id == fighter.BasicSkillId) route = "basic";
                else if (actor.UltimateSkillId == skill.Id) route = "manual";
                else if (automatic.Contains(skill.Id)) route = "automatic";
                else if (UltimateInjuryPart.TryGetUltimateInjury(fighter.UnitId,actor.UltimateSkillId,out var injury) &&
                    injury==skill.Id && actor.TryGetAbility(injury,out var learned) && learned.Level>=61)
                    route = "ultimate_periodic_injury";
                else if (UltimateDamageModifiersPart.TryGetUltimateDamageModifier(fighter.UnitId, actor.UltimateSkillId, out var modifier) &&
                    modifier == skill.Id && actor.TryGetAbility(modifier, out var upgrade) && upgrade.Level >= 61)
                    route = "ultimate_defense_bypass";
                else if (BattlePersonalPassives.Supports(skill, assignment,BattleSession.CurrentRulesVersion) && actor.TryGetAbility(skill.Id, out _)) route = "personal_stat";
                else if (AurasPart.SupportsEncounterAura(skill, assignment) && actor.TryGetAbility(skill.Id, out _)) route = "aura";
                else if (HostileAurasPart.SupportsHostileAura(skill, assignment, BattleSession.CurrentRulesVersion) && actor.TryGetAbility(skill.Id, out _)) route = "hostile_aura";
                else if (DeathEffectsPart.SupportsDeathEffect(skill, assignment, BattleSession.CurrentRulesVersion) && actor.DeathEffect?.Ability.SkillId == skill.Id) route = "death_effect";
                else if (skill.Id==5554 && actor.TryGetAbility(skill.Id,out var renewal) &&
                    renewal.Number("script_args[1]")>0 && renewal.Number("base_value")>0) route="personal_energy_recovery";
                else if (fighter.UnitId==578 && skill.Id==5785 && actor.TryGetAbility(skill.Id,out _)) route="physical_miss_support";
                else if (fighter.UnitId==4 && skill.Id==45 && actor.RavenEnergyWounds!=null) route="raven_ultimate_energy_burn";
                else if (fighter.UnitId==3 && skill.Id==34 && actor.TryGetAbility(34,out var ritual) &&
                    ritual.Level>=41 && ritual.Number("script_args[1]")>0) route="flame_attack_energy";
                else if (companions.TryGetValue(skill.Id,out var petAction)) route = petAction;
                else if (index == 4 && type == 6 && PetCatalog.Load().TryGet(fighter.UnitId, out var pet) && pet.ConnectionSkillId == skill.Id)
                    route = PetRoute(catalog, pet);
                else if (type == 1) route = "inactive_active";
                else if (type == 2) route = "inactive_passive";
                else if (type == 3) route = "inactive_aura";
                else route = "inactive_type_" + type;
                entries.Add((fighter.UnitId, fighter.UnitType, index+1, skill.Id, route, skill.DisplayName,
                    (int)skill.Fields.Number("buff_id"), (int)skill.Fields.Number("chain_jumps"), skill.RussianDescription ?? "",
                    route=="basic" && companions.ContainsKey(skill.Id) ? "companion_basic" :
                    skill.Id==5780 ? "joker_physical_burst" :
                    skill.Id==6964 && route=="hostile_aura" && actor.RecipientAura!=null ? "enemy_heal_mod_and_light_ally_life_steal" :
                    route=="aura" && actor.RecipientAura!=null && FactionAurasPart.TryGetFactionAura(skill.Id,out _,out _,out _)
                        ? "faction_ally_and_other_ally" :
                    route=="aura" && AllianceAurasPart.TryGetAllianceAura(skill.Id,out var allianceTag,out _)
                        ? (allianceTag.Length==0 ? "all_allies_stat_aura" : "tag_only_ally_stat_aura") :
                    ImpactComponent(fighter.UnitId,skill,route)));
            }
        }
        Console.WriteLine($"fighters={catalog.Fighters.Count}, slots={entries.Count}, assigned definitions={entries.Select(e=>e.Skill).Distinct().Count()}, catalog definitions={catalog.Skills.Count}");
        Console.WriteLine("route\tslots\tunique_skill_ids\thero_slots");
        foreach (var group in entries.GroupBy(e => e.Route).OrderBy(g => g.Key,StringComparer.Ordinal))
            Console.WriteLine($"{group.Key}\t{group.Count()}\t{group.Select(e=>e.Skill).Distinct().Count()}\t{group.Count(e=>e.UnitType==1)}");
        Console.WriteLine("impact_annotation\tbasic\tmanual\tautomatic");
        foreach (var group in entries.Where(e=>e.Route is "basic" or "manual" or "automatic").GroupBy(e=>e.Impact).OrderBy(g=>g.Key,StringComparer.Ordinal))
            Console.WriteLine($"{group.Key}\t{group.Count(e=>e.Route=="basic")}\t{group.Count(e=>e.Route=="manual")}\t{group.Count(e=>e.Route=="automatic")}");
        if (args.Length==2)
        {
            string Cell(string value) => value.Replace('\t',' ').Replace('\r',' ').Replace('\n',' ');
            using var outFile = new StreamWriter(args[1],false,new UTF8Encoding(false));
            outFile.WriteLine("unit_id\tunit_type\tslot_1based\tskill_id\troute\tname\tbuff_id\tchain_jumps\tdescription\timpact_annotation");
            foreach (var e in entries)
                outFile.WriteLine($"{e.Unit}\t{e.UnitType}\t{e.Slot}\t{e.Skill}\t{e.Route}\t{Cell(e.Name)}\t{e.Buff}\t{e.Chain}\t{Cell(e.Description)}\t{e.Impact}");
        }
        return 0;
    }
}

// The fighter catalog comes from the path on the command line; the other tables are copied next to the tool.
sealed class CoverageTables : IGameDataSource
{
    private readonly FighterCatalog fighters;
    private readonly IGameDataSource files;

    public CoverageTables(FighterCatalog fighters, IGameDataSource files)
    {
        this.fighters = fighters;
        this.files = files;
    }

    public T Read<T>(string key) where T : class => typeof(T) == typeof(FighterCatalog) ? fighters as T : files.Read<T>(key);
}
