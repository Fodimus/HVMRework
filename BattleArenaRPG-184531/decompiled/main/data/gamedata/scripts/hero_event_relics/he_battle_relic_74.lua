local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  L2_2 = A0_2.relic_def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.activate
    L1_2(L2_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.aura_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  if L2_2 then
    L2_2 = A1_2.caster
    L2_2 = L2_2.aura_affected_unit
    if L2_2 then
      L2_2 = A1_2.caster
      L2_2 = L2_2.aura_affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.self_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= A1_2 then
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aura_aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.aura_affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = Buff
          L8_2 = L8_2.create
          L9_2 = A1_2.buff
          L10_2 = L6_2
          L11_2 = A1_2
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L9_2 = override_method
          L10_2 = L8_2.on_added
          L11_2 = L3_1
          L9_2 = L9_2(L10_2, L11_2)
          L8_2.on_added = L9_2
          L9_2 = override_method
          L10_2 = L8_2.on_removed
          L11_2 = L4_1
          L9_2 = L9_2(L10_2, L11_2)
          L8_2.on_removed = L9_2
          L10_2 = L6_2
          L9_2 = L6_2.add_buff
          L11_2 = L8_2
          L12_2 = A1_2.source
          L9_2(L10_2, L11_2, L12_2)
        end
      else
        L8_2 = A1_2.aura_affected_unit
        L8_2 = L8_2[L6_2]
        if L8_2 then
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff
          L10_2 = A1_2.aura_affected_unit
          L10_2 = L10_2[L6_2]
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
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
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = pairs
  L5_2 = A1_2.aura_affected_unit
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L7_2
    L9_2 = L7_2.remove_buff
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L5_2 = L4_2.battle
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L8_2 = L4_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A0_2.relic_def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L7_2.id = L8_2
  L8_2 = L4_2.level
  L7_2.level = L8_2
  L8_2 = L4_2.stars
  L7_2.stars = L8_2
  L8_2 = L4_2.rank
  L7_2.rank = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = L4_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = L4_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.hp_mod = L9_2
  L9_2 = L4_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = L4_2.position
  L12_2 = L4_2.direction
  L13_2 = 70
  L14_2 = 0
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    L10_2 = nil
    return L10_2
  end
  L10_2 = Unit
  L10_2 = L10_2.create
  L11_2 = L7_2
  L12_2 = L4_2.self_camp
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.on_end_battle
  L13_2 = L7_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.on_end_battle = L11_2
  L11_2 = L4_2.self_camp
  L10_2.direction = L11_2
  L11_2 = override_method
  L12_2 = L10_2.handle_unit_die_event
  L13_2 = L6_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.handle_unit_die_event = L11_2
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.do_die
  L13_2 = L8_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.do_die = L11_2
  L10_2.manual_skill = nil
  L11_2 = {}
  L10_2.aura_affected_unit = L11_2
  L11_2 = common
  L11_2 = L11_2.wraptable
  L12_2 = assert
  L13_2 = A0_2.relic_def
  L13_2 = L13_2.skill
  L13_2 = L13_2.buff
  L12_2 = L12_2(L13_2)
  L13_2 = {}
  L13_2.not_need_mod = true
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.buff = L11_2
  L12_2 = A0_2.relic_def
  L12_2 = L12_2.skill
  L12_2 = L12_2.script_args
  L12_2 = L12_2[3]
  L10_2.aura_aoe = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L10_2
  L15_2 = L9_2
  L16_2 = L4_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L12_2 = common
  L12_2 = L12_2.wraptable
  L13_2 = Defs
  L13_2 = L13_2.buffs
  L13_2 = L13_2.by_id
  L14_2 = A0_2.relic_def
  L14_2 = L14_2.skill
  L14_2 = L14_2.script_args
  L14_2 = L14_2[4]
  L13_2 = L13_2[L14_2]
  L14_2 = {}
  L16_2 = A0_2
  L15_2 = A0_2.get_arg0
  L15_2 = L15_2(L16_2)
  L14_2.shield_value = L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = Buff
  L13_2 = L13_2.create
  L14_2 = L12_2
  L15_2 = L10_2
  L16_2 = L4_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L15_2 = L10_2
  L14_2 = L10_2.add_buff
  L16_2 = L13_2
  L17_2 = L4_2
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = {}
  L15_2 = Defs
  L15_2 = L15_2.effects
  L15_2 = L15_2.by_name
  L15_2 = L15_2.shader_purple
  L14_2.def = L15_2
  L14_2.unremovable_effect = true
  L14_2.external = true
  L16_2 = L10_2
  L15_2 = L10_2.add_effect
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
  L16_2 = L10_2
  L15_2 = L10_2.add_effect
  L17_2 = {}
  L18_2 = Defs
  L18_2 = L18_2.effects
  L18_2 = L18_2.by_name
  L18_2 = L18_2.HeroBard_heroic_4_sp3_goal
  L17_2.def = L18_2
  L15_2(L16_2, L17_2)
  L16_2 = L10_2
  L15_2 = L10_2.add_must_die
  L17_2 = {}
  L17_2.caster = A0_2
  L15_2(L16_2, L17_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if not L5_2 then
    return
  end
  L7_2 = L5_2
  L6_2 = L5_2.check_alive_ally
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.check_alive_opponent
  L7_2 = L7_2(L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.is_alive
  L8_2 = L8_2(L9_2)
  if not L8_2 and not L6_2 then
    return
  end
  if not L7_2 then
    return
  end
  L8_2 = L9_1
  L9_2 = A1_2
  L8_2(L9_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBard_heroic_4_sp3_goal
  L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
end

L13_1 = he_relic
L14_1 = override_method
L15_1 = he_relic
L15_1 = L15_1.preload_resources
L16_1 = L11_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = he_relic
L14_1 = override_method
L15_1 = he_relic
L15_1 = L15_1.on_unit_die
L16_1 = L2_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.on_unit_die = L14_1
L13_1 = he_relic
L14_1 = override_method
L15_1 = he_relic
L15_1 = L15_1.put_in_battle
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.put_in_battle = L14_1
L13_1 = he_relic
L14_1 = override_method
L15_1 = he_relic
L15_1 = L15_1.apply
L16_1 = L10_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply = L14_1
