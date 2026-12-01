local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  L2_2 = A0_2.def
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
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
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
          L12_2 = A1_2.unit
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = L0_1.get_ideal_bot
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = L1_2.level
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.id = L5_2
  L5_2 = L1_2.level
  L4_2.level = L5_2
  L5_2 = L1_2.stars
  L4_2.stars = L5_2
  L5_2 = L1_2.rank
  L4_2.rank = L5_2
  L5_2 = L3_2.equip
  L4_2.equip = L5_2
  L5_2 = L3_2.skills
  L4_2.skills = L5_2
  L5_2 = L1_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = L1_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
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
  L10_2 = 70
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    L7_2 = nil
    return L7_2
  end
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L4_2
  L9_2 = L1_2.self_camp
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = L1_2.self_camp
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.do_die
  L10_2 = L8_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.do_die = L8_2
  L7_2.manual_skill = nil
  L8_2 = {}
  L7_2.aura_affected_unit = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = assert
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.buff
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L10_2.not_need_mod = true
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.buff = L8_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L7_2.aura_aoe = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.summon_unit
  L11_2 = L7_2
  L12_2 = L6_2
  L13_2 = L1_2
  L14_2 = "Idle"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L11_2 = A0_2.def
  L11_2 = L11_2.skill
  L11_2 = L11_2.script_args
  L11_2 = L11_2[4]
  L10_2 = L10_2[L11_2]
  L11_2 = {}
  L13_2 = A0_2
  L12_2 = A0_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.shield_value = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = Buff
  L10_2 = L10_2.create
  L11_2 = L9_2
  L12_2 = L7_2
  L13_2 = L1_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.apply_buff
  L13_2 = L7_2
  L14_2 = L10_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.shader_purple
  L11_2.def = L12_2
  L11_2.unremovable_effect = true
  L11_2.external = true
  L13_2 = L7_2
  L12_2 = L7_2.add_effect
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L13_2 = L7_2
  L12_2 = L7_2.add_effect
  L14_2 = {}
  L15_2 = Defs
  L15_2 = L15_2.effects
  L15_2 = L15_2.by_name
  L15_2 = L15_2.HeroBard_heroic_4_sp3_goal
  L14_2.def = L15_2
  L12_2(L13_2, L14_2)
  L13_2 = L7_2
  L12_2 = L7_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.check_alive_opponent
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 and not L3_2 then
    return
  end
  if not L4_2 then
    return
  end
  L5_2 = L9_1
  L6_2 = A0_2
  L5_2(L6_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L5_2 = L5_2.HeroBard_heroic_4_sp3_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroTreant"
  L6_2 = {}
  L7_2 = "Death"
  L8_2 = "Move"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "atk"
  L12_2 = "atk2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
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
L14_1 = L14_1.on_unit_die
L15_1 = L2_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.on_unit_die = L13_1
L12_1 = relic
L12_1.dead_units_count = 0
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
