local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 5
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
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L5_2 = A1_2.caster
    L4_2.source = L5_2
    L5_2 = A1_2.p_relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2.amount = L5_2
    L5_2 = A1_2.p_relic
    L6_2 = L5_2
    L5_2 = L5_2.do_damage
    L7_2 = A2_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = A1_2.p_relic
    L6_2 = L6_2.relic_def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2.battle
  L5_2 = L3_2.position
  L5_2 = L5_2[2]
  L5_2 = 40 + L5_2
  L5_2 = L5_2 * 0.5
  L6_2 = {}
  L7_2 = 0
  L8_2 = L5_2 - 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L3_2.position
  L8_2 = L8_2[1]
  L9_2 = L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = A1_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "animation_Arrow_arrow"
  L8_2.interval = 0
  L8_2.time = 4
  L8_2.z = 5
  L8_2.reflection = true
  L9_2 = {}
  L10_2 = {}
  L11_2 = 300
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.start_position = L6_2
  L9_2.end_position = L7_2
  L9_2.aoe = 50
  L10_2 = A1_2.source
  L9_2.caster = L10_2
  L9_2.p_relic = A1_2
  L10_2 = L1_1.create
  L11_2 = A1_2.source
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_at
  L13_2 = L2_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_at = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L10_2.triggered_unit = L3_2
  L12_2 = L4_2
  L11_2 = L4_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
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
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroNightKing_sp3_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Arrow_arrow"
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
