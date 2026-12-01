local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 454

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L2_2 = L0_1.get_ideal_bot
  L3_2 = L1_2.proto
  L3_2 = L3_2.id
  L4_2 = L1_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L1_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = L1_2.level
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  L3_2.rank = L4_2
  L4_2 = L2_2.equip
  L3_2.equip = L4_2
  L4_2 = L2_2.skills
  L3_2.skills = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L4_2 = L4_2 * 0.6
  L5_2 = {}
  L5_2.is_monster = true
  L5_2.hp_mod = L4_2
  L6_2 = L1_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L7_2 = L6_2
  L6_2 = L6_2.get_position_near_target
  L8_2 = L1_2.position
  L9_2 = L1_2.direction
  L10_2 = 0
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    return
  end
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.shader_red30
  L7_2.def = L8_2
  L7_2.unremovable_effect = true
  L7_2.external = true
  L8_2 = Unit
  L8_2 = L8_2.create
  L9_2 = L3_2
  L10_2 = L1_2.self_camp
  L11_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.on_end_battle
  L11_2 = L3_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_end_battle = L9_2
  L9_2 = L1_2.self_camp
  L8_2.direction = L9_2
  L9_2 = override_method
  L10_2 = L8_2.handle_unit_die_event
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.handle_unit_die_event = L9_2
  L9_2 = L1_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L8_2
  L12_2 = L6_2
  L13_2 = L1_2
  L14_2 = "Idle"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.HeroLizard_epic_1_sp3_goal
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L11_2 = L1_1
  L10_2 = L10_2[L11_2]
  L11_2 = L8_2
  L12_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L8_2
  L10_2 = L8_2.add_buff
  L12_2 = L9_2
  L13_2 = L1_2
  L10_2(L11_2, L12_2, L13_2)
  L8_2.manual_skill = nil
  L11_2 = L8_2
  L10_2 = L8_2.add_must_die
  L12_2 = {}
  L12_2.caster = A0_2
  L10_2(L11_2, L12_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = L2_2
    L2_2 = L2_2.check_alive_ally
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L4_1
      L4_2 = A1_2.source_relic
      L3_2(L4_2)
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = A0_2.def
    L7_2 = L7_2.skill
    L7_2 = L7_2.buff
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.time = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L4_2
    L9_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L6_2.source_relic = A0_2
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L5_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invulnerable
    L9_2 = L6_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invulnerable = L7_2
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invincible
    L9_2 = L6_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invincible = L7_2
    L8_2 = L4_2
    L7_2 = L4_2.add_buff
    L9_2 = L6_2
    L10_2 = L2_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroLizard_epic_1_sp3_goal
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.on_die
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.on_die = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
