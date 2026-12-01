local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 150

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Thunder_damage
    L5_2.def = L6_2
    L6_2 = L2_2.position
    L5_2.origin = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 / 100
  L3_2.amount = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = L0_1
    if L10_2 < L11_2 then
      L12_2 = L9_2
      L11_2 = L9_2.take_damage
      L13_2 = L3_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Thunder_damage
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.on_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_die = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
