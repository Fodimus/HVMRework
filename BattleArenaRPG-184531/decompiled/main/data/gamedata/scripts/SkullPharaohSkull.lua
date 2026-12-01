local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 634
L2_1 = 5851

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.life_time
    if L3_2 >= L4_2 then
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.get_arg0
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.battle
  L4_2 = L0_1.get_ideal_bot
  L5_2 = L1_1
  L6_2 = L1_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L1_1
  L5_2.id = L6_2
  L6_2 = L1_2.level
  L5_2.level = L6_2
  L6_2 = L1_2.stars
  L5_2.stars = L6_2
  L6_2 = L1_2.rank
  L5_2.rank = L6_2
  L6_2 = L2_1
  L5_2.active_skin = L6_2
  L6_2 = L4_2.equip
  L5_2.equip = L6_2
  L6_2 = L4_2.skills
  L5_2.skills = L6_2
  L6_2 = L1_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L7_2 = L1_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = L1_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L8_2 = L7_2
  L7_2 = L7_2.get_position_near_target
  L9_2 = L1_2.position
  L10_2 = L1_2.direction
  L11_2 = -70
  L12_2 = 0
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if not L7_2 then
    L8_2 = nil
    return L8_2
  end
  L8_2 = Unit
  L8_2 = L8_2.create
  L9_2 = L5_2
  L10_2 = L1_2.self_camp
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L1_2.self_camp
  L8_2.direction = L9_2
  L9_2 = override_method
  L10_2 = L8_2.on_end_battle
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_end_battle = L9_2
  L9_2 = override_method
  L10_2 = L8_2.handle_unit_die_event
  L11_2 = L5_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.handle_unit_die_event = L9_2
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L10_2 = L3_2
  L9_2 = L3_2.summon_unit
  L11_2 = L8_2
  L12_2 = L7_2
  L13_2 = L1_2
  L14_2 = "Idle"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2.life_time = L2_2
  L8_2.tick_time = 0
  L8_2.manual_skill = nil
  L10_2 = L8_2
  L9_2 = L8_2.add_must_die
  L11_2 = {}
  L11_2.caster = A0_2
  L9_2(L10_2, L11_2)
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.HeroHorus_ult
  L9_2.def = L10_2
  L9_2.unremovable_effect = true
  L9_2.external = true
  L11_2 = L8_2
  L10_2 = L8_2.add_effect
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  return L8_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = Defs
  L3_2 = L3_2.skins
  L3_2 = L3_2.by_id
  L4_2 = L2_1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.register_additional_skelet
    L6_2 = L3_2.skelet
    L7_2 = {}
    L8_2 = "Death"
    L9_2 = "Damaged"
    L10_2 = "Move"
    L11_2 = "Idle"
    L12_2 = "atk"
    L13_2 = "atk2"
    L14_2 = "atk3"
    L15_2 = "ult"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L7_2[6] = L13_2
    L7_2[7] = L14_2
    L7_2[8] = L15_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.register_additional_effect
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroHorus_ult
  L4_2(L5_2, L6_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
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
