local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 10
L1_1 = require
L2_1 = "model.battle.area"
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.dmg_data
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = A1_2.buff
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.hit
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.battle
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L7_2 = A1_2.source
  L6_2.source = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L7_2 = 40 + L7_2
  L7_2 = L7_2 * 0.5
  L8_2 = {}
  L9_2 = 0
  L10_2 = L7_2 - 30
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = L4_2.position
  L10_2 = L10_2[1]
  L11_2 = L7_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = A1_2.opp_camp
  L10_2.affected_camp = L11_2
  L10_2.position = L8_2
  L10_2.effect = "animation_HeroVikings_sp3_axe"
  L10_2.interval = 0
  L10_2.time = 4
  L10_2.z = 5
  L10_2.reflection = true
  L11_2 = {}
  L12_2 = {}
  L13_2 = 600
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.velocity = L12_2
  L11_2.start_position = L8_2
  L11_2.end_position = L9_2
  L11_2.aoe = 50
  L12_2 = A1_2.source
  L11_2.caster = L12_2
  L12_2 = A1_2.relic_def
  L12_2 = L12_2.skill
  L12_2 = L12_2.buff
  L11_2.buff = L12_2
  L11_2.dmg_data = L6_2
  L12_2 = L1_1.create
  L13_2 = A1_2.source
  L14_2 = L10_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = override_method
  L14_2 = L12_2.take_effect_at
  L15_2 = L2_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.take_effect_at = L13_2
  L13_2 = override_method
  L14_2 = L12_2.take_effect_on
  L15_2 = L3_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.take_effect_on = L13_2
  L12_2.triggered_unit = L4_2
  L14_2 = L2_2
  L13_2 = L2_2.add_area
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroVikings_sp3_axe"
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.hit
  L3_2(L4_2, L5_2)
end

L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.update
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.apply
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.put_in_battle
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.put_in_battle = L9_1
