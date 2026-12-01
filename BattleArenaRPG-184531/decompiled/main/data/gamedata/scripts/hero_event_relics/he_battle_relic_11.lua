local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 2
L2_1 = 10

function L3_1(A0_2, A1_2)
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2(L5_2, L6_2)
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroRagnaros_Sp2_Explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.p_relic
  L2_2 = L1_2.source
  L3_2 = L1_2.battle
  L5_2 = L1_2
  L4_2 = L1_2.get_affected_camp
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_random_target
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L7_2 = L5_2.position
  L7_2 = L7_2[2]
  L7_2 = L7_2 + 40
  L7_2 = L7_2 * 0.5
  L8_2 = {}
  L9_2 = L2_2.position
  L9_2 = L9_2[1]
  L10_2 = L7_2 - 30
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = L5_2.position
  L10_2 = L10_2[1]
  L11_2 = L7_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L1_2.opp_camp
  L10_2.affected_camp = L11_2
  L10_2.position = L8_2
  L10_2.effect = "animation_HeroCatSpy_grenade"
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
  L11_2.caster = L2_2
  L12_2 = A0_2.damage
  L11_2.damage = L12_2
  L12_2 = L0_1.create
  L13_2 = L2_2
  L14_2 = L10_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = override_method
  L14_2 = A0_2.take_effect_at
  L15_2 = L3_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.take_effect_at = L13_2
  L13_2 = override_method
  L14_2 = A0_2.take_effect_on
  L15_2 = L4_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.take_effect_on = L13_2
  L12_2.triggered_unit = L5_2
  L14_2 = L3_2
  L13_2 = L3_2.add_area
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.bombs_count
  L3_2 = L2_1
  if L2_2 >= L3_2 then
    L3_2 = A1_2
    L2_2 = A1_2.terminate
    L2_2(L3_2)
    return
  end
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.bombs_count
  L2_2 = L2_2 + 1
  A1_2.bombs_count = L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = A1_2.opp_camp
  L2_2.affect_camp = L3_2
  L3_2 = A1_2.source
  L3_2 = L3_2.position
  L2_2.position = L3_2
  L2_2.interval = 0.5
  L2_2.time = 5.5
  L2_2.timer = 0.5
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L4_2 = A1_2.source
  L3_2.source = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L4_2 = {}
  L5_2 = A1_2.source
  L4_2.caster = L5_2
  L4_2.damage = L3_2
  L4_2.p_relic = A1_2
  L5_2 = A1_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.bombs_count = 0
  L5_2 = L0_1.create
  L6_2 = A1_2.source
  L7_2 = L2_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.take_effect_at
  L8_2 = L6_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.take_effect_at = L6_2
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_area
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.dead_units_count
    L4_2 = L4_2 + 1
    A1_2.dead_units_count = L4_2
    L4_2 = A1_2.dead_units_count
    L5_2 = L1_1
    if L4_2 == L5_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroRagnaros_Sp2_Explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroCatSpy_grenade"
  L3_2(L4_2, L5_2)
end

L11_1 = he_relic
L12_1 = override_method
L13_1 = he_relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = he_relic
L12_1 = override_method
L13_1 = he_relic
L13_1 = L13_1.on_unit_die
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.on_unit_die = L12_1
L11_1 = he_relic
L12_1 = override_method
L13_1 = he_relic
L13_1 = L13_1.apply
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply = L12_1
L11_1 = he_relic
L12_1 = override_method
L13_1 = he_relic
L13_1 = L13_1.put_in_battle
L14_1 = L9_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.put_in_battle = L12_1
