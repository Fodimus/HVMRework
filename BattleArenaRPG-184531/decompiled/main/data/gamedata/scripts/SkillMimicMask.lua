local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.clon_active
    if not L4_2 then
      L4_2 = A1_2.banishment_buff
      if L4_2 then
        L4_2 = A1_2.clon_position
        L3_2.position = L4_2
        L5_2 = L3_2
        L4_2 = L3_2.remove_buff
        L6_2 = A1_2.banishment_buff
        L4_2(L5_2, L6_2)
        L5_2 = L3_2
        L4_2 = L3_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.ForestPriestess_crab_disappear
        L6_2.def = L7_2
        L4_2(L5_2, L6_2)
        A1_2.update_all_time = false
      end
    end
    L4_2 = A1_2.clon_active
    if L4_2 then
      L4_2 = A1_2.banishment_buff
      if not L4_2 then
        L4_2 = A1_2.clon_active
        L5_2 = L4_2
        L4_2 = L4_2.do_die
        L4_2(L5_2)
        L5_2 = L3_2
        L4_2 = L3_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.ForestPriestess_crab_disappear
        L6_2.def = L7_2
        L4_2(L5_2, L6_2)
        A1_2.update_all_time = false
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.config
  L4_2 = L4_2.source_relic
  L4_2.clon_active = false
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.unit
  L4_2 = A0_2.unit
  L4_2 = L4_2.battle
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = A1_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A1_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L5_2.source_relic = A0_2
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A1_2.proto
  L7_2 = L7_2.id
  L8_2 = A1_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A1_2.proto
  L8_2 = L8_2.id
  L7_2.id = L8_2
  L8_2 = A1_2.level
  L7_2.level = L8_2
  L8_2 = A1_2.stars
  L7_2.stars = L8_2
  L8_2 = A1_2.rank
  L7_2.rank = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = A1_2.active_skin
  L7_2.active_skin = L8_2
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.shader_light_blue
  L8_2.def = L9_2
  L8_2.unremovable_effect = true
  L8_2.external = true
  if A2_2 then
    L9_2 = Unit
    L9_2 = L9_2.create
    L10_2 = L7_2
    L11_2 = L3_2.self_camp
    L12_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = override_method
    L11_2 = L9_2.on_end_battle
    L12_2 = L5_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_end_battle = L10_2
    L10_2 = override_method
    L11_2 = L9_2.do_die
    L12_2 = L4_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.do_die = L10_2
    L10_2 = L3_2.self_camp
    L9_2.direction = L10_2
    L10_2 = override_method
    L11_2 = L9_2.handle_unit_die_event
    L12_2 = L6_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.handle_unit_die_event = L10_2
    L11_2 = L4_2
    L10_2 = L4_2.summon_unit
    L12_2 = L9_2
    L13_2 = A2_2
    L14_2 = L3_2
    L15_2 = "Idle"
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = L9_2
    L10_2 = L9_2.add_effect
    L12_2 = {}
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.ForestPriestess_crab_disappear
    L12_2.def = L13_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.add_effect
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L9_2.manual_skill = nil
    L11_2 = L9_2
    L10_2 = L9_2.add_must_die
    L12_2 = {}
    L12_2.caster = A0_2
    L10_2(L11_2, L12_2)
    return L9_2
  end
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.clon_position
  L2_2.position = L3_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.source_relic
  L2_2.banishment_buff = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L8_2.is_boss = true
  L9_2 = Constants
  L9_2 = L9_2.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_random_target
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L6_2
  L6_2 = Unit
  L7_2 = L6_2
  L6_2 = L6_2.get_position_near_target
  L8_2 = L2_2.position
  L9_2 = L2_2.direction
  L10_2 = 0
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L4_2 or not L6_2 then
    return
  end
  L7_2 = L7_1
  L8_2 = A0_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  A0_2.clon_active = L7_2
  L7_2 = A0_2.clon_active
  if L7_2 then
    L7_2 = A0_2.clon_active
    L7_2 = L7_2.position
    A0_2.clon_position = L7_2
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = assert
    L9_2 = A0_2.def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2.time = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L2_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L2_2.delegate
    if L9_2 then
      L9_2 = L2_2.delegate
      L10_2 = L9_2
      L9_2 = L9_2.make_visible
      L11_2 = {}
      L11_2.alpha = 0
      L11_2.time = 0.5
      L9_2(L10_2, L11_2)
    end
    L10_2 = L2_2
    L9_2 = L2_2.add_hide_hp
    L9_2(L10_2)
    L8_2.source_relic = A0_2
    L9_2 = override_method
    L10_2 = L8_2.on_removed
    L11_2 = L9_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_removed = L9_2
    L9_2 = override_method
    L10_2 = L8_2.is_conflict_invulnerable
    L11_2 = L8_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.is_conflict_invulnerable = L9_2
    L9_2 = override_method
    L10_2 = L8_2.is_conflict_invincible
    L11_2 = L8_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.is_conflict_invincible = L9_2
    A0_2.banishment_buff = L8_2
    L10_2 = L2_2
    L9_2 = L2_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
    A0_2.update_all_time = true
  end
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.ForestPriestess_crab_disappear
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L2_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
