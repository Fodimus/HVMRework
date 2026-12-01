local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.p_relic
  L5_2 = A1_2.caster
  if L3_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L4_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L7_2 = L7_2.id
      L6_2 = L6_2[L7_2]
      L7_2 = L1_1.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = L5_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.search_camp_targets
  L8_2 = L5_2.self_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.get_random_target
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = L4_2
    L8_2 = L4_2.do_heal
    L10_2 = L7_2
    L11_2 = L7_2.attribs
    L11_2 = L11_2.HP
    L12_2 = L4_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.script_args
    L12_2 = L12_2[1]
    L11_2 = L11_2 * L12_2
    L12_2 = "hp"
    L13_2 = L5_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = L7_2
    L8_2 = L7_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.heal_plus
    L10_2.def = L11_2
    L10_2.external = true
    L8_2(L9_2, L10_2)
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.self_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = #L3_2
  if 0 < L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.search_camp_targets
    L7_2 = L1_2.self_camp
    L7_2 = -L7_2
    L8_2 = {}
    L8_2.is_summoned = true
    L8_2.is_boss = true
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
  end
  if not L4_2 then
    return
  end
  L5_2 = L1_2.position
  L5_2 = L5_2[2]
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 * 0.5
  L6_2 = {}
  L7_2 = L1_2.position
  L7_2 = L7_2[1]
  L8_2 = L5_2 - 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L1_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "animation_HeroDemonHunter_arrow_sp2"
  L8_2.effect_scale = 0.14
  L8_2.interval = 0
  L8_2.time = 4
  L8_2.z = 5
  L9_2 = 300
  L10_2 = L1_2.position
  L10_2 = L10_2[1]
  L11_2 = L4_2.position
  L11_2 = L11_2[1]
  if L10_2 > L11_2 then
    L8_2.reflection = false
    L9_2 = -300
  else
    L8_2.reflection = true
  end
  L10_2 = {}
  L11_2 = {}
  L12_2 = L9_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.start_position = L6_2
  L10_2.end_position = L7_2
  L10_2.aoe = 50
  L10_2.caster = L1_2
  L10_2.p_relic = A0_2
  L11_2 = L0_1.create
  L12_2 = L1_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L2_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L11_2.triggered_unit = L4_2
  L13_2 = L2_2
  L12_2 = L2_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2.relic_tick_time = L2_2
  A1_2.update_all_time = true
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_tick_time
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L4_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_tick_time
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroDemonHunter_arrow_sp2"
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
