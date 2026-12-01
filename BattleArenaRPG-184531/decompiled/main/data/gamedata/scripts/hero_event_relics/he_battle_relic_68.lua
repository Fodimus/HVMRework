local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
  if L3_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L4_2.relic_def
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
  L6_2 = L4_2.get_affected_camp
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
    L12_2 = L4_2.relic_def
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L5_2 = A0_2.battle
  L7_2 = A0_2
  L6_2 = A0_2.get_affected_camp
  L8_2 = A0_2.self_camp
  L8_2 = -L8_2
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = nil
  L8_2 = #L6_2
  if 0 < L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  else
    L9_2 = A0_2
    L8_2 = A0_2.get_affected_camp
    L10_2 = A0_2.self_camp
    L10_2 = -L10_2
    L11_2 = {}
    L11_2.is_summoned = true
    L11_2.is_boss = true
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2 = L9_2
  end
  if not L7_2 then
    return
  end
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L9_2 = L7_2.position
  L9_2 = L9_2[2]
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 * 0.5
  L9_2 = {}
  L10_2 = L4_2.position
  L10_2 = L10_2[1]
  L11_2 = L8_2 - 30
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L7_2.position
  L11_2 = L11_2[1]
  L12_2 = L8_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = L4_2.opp_camp
  L11_2.affected_camp = L12_2
  L11_2.position = L9_2
  L11_2.effect = "animation_HeroDemonHunter_arrow_sp2"
  L11_2.effect_scale = 0.14
  L11_2.interval = 0
  L11_2.time = 4
  L11_2.z = 5
  L12_2 = 300
  L13_2 = L4_2.position
  L13_2 = L13_2[1]
  L14_2 = L7_2.position
  L14_2 = L14_2[1]
  if L13_2 > L14_2 then
    L11_2.reflection = false
    L12_2 = -300
  else
    L11_2.reflection = true
  end
  L13_2 = {}
  L14_2 = {}
  L15_2 = L12_2
  L16_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.velocity = L14_2
  L13_2.start_position = L9_2
  L13_2.end_position = L10_2
  L13_2.aoe = 50
  L13_2.caster = L4_2
  L13_2.p_relic = A0_2
  L14_2 = L0_1.create
  L15_2 = L4_2
  L16_2 = L11_2
  L17_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = override_method
  L16_2 = L14_2.take_effect_at
  L17_2 = L2_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.take_effect_at = L15_2
  L15_2 = override_method
  L16_2 = L14_2.take_effect_on
  L17_2 = L3_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.take_effect_on = L15_2
  L14_2.triggered_unit = L7_2
  L16_2 = L5_2
  L15_2 = L5_2.add_area
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = L4_1
  L7_2 = A1_2
  L6_2(L7_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.limit = nil
end

L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.preload_resources
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.apply_start_changes
L13_1 = L5_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_changes = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.update
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.apply
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.put_in_battle
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.put_in_battle = L11_1
