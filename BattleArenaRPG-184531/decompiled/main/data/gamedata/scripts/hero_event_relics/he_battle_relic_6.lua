local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 20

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
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.affect_camp
    if L4_2 == L5_2 then
      L4_2 = A1_2.p_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A2_2
      L7_2 = A1_2.damage
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroNightKnight_sp1_explosion
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = A1_2.p_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A2_2
      L7_2 = A1_2.damage
      L7_2 = L7_2.amount
      L8_2 = "hp"
      L9_2 = A1_2.damage
      L9_2 = L9_2.source
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.heal_plus
      L6_2.def = L7_2
      L6_2.external = true
      L4_2(L5_2, L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.battle
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = L3_2[1]
  if L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  end
  if not L4_2 then
    return
  end
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L7_2 = {}
  L8_2 = 0
  L9_2 = L6_2 - 30
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L10_2 = L6_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = A1_2.opp_camp
  L9_2.affected_camp = L10_2
  L9_2.position = L7_2
  L9_2.effect = "animation_HeroNightKnight_sp1_bullet"
  L9_2.interval = 0
  L9_2.time = 4
  L9_2.z = 5
  L10_2 = 300
  L11_2 = {}
  L12_2 = Constants
  L12_2 = L12_2.damage_type
  L12_2 = L12_2.holy
  L11_2.damage_type = L12_2
  L11_2.field = "hp"
  L12_2 = A1_2.source
  L11_2.source = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.amount = L12_2
  L12_2 = {}
  L13_2 = {}
  L14_2 = L10_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.velocity = L13_2
  L12_2.start_position = L7_2
  L12_2.end_position = L8_2
  L12_2.aoe = 50
  L12_2.damage = L11_2
  L12_2.p_relic = A1_2
  L13_2 = L0_1.create
  L14_2 = A1_2.source
  L15_2 = L9_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.take_effect_at
  L16_2 = L2_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_at = L14_2
  L14_2 = override_method
  L15_2 = L13_2.take_effect_on
  L16_2 = L3_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_on = L14_2
  L13_2.triggered_unit = L4_2
  L15_2 = L2_2
  L14_2 = L2_2.add_area
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
    L3_2 = 5
    L1_1 = L3_2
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
  L5_2 = L5_2.HeroNightKnight_sp1_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroNightKnight_sp1_bullet"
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
