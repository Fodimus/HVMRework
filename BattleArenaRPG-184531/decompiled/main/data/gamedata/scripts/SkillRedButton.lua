local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 45
L1_1 = 50
L2_1 = 0.3

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = math
  L2_2 = L2_2.huge
  L3_2 = nil
  L5_2 = A1_2
  L4_2 = A1_2.foreach_alive_unit
  L6_2 = A0_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_linear
    L9_2 = L7_2.position
    L10_2 = A0_2.position
    L8_2 = L8_2(L9_2, L10_2)
    if L2_2 > L8_2 then
      L2_2 = L8_2
      L3_2 = L7_2
    end
  end
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.position
  L4_2 = L4_2[1]
  return L4_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L3_1
  L3_2 = A0_2.unit
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2.unit
  L3_2 = L3_2.direction
  L4_2 = 380 * L3_2
  L4_2 = 400 + L4_2
  L5_2 = L4_2 - L2_2
  L5_2 = L5_2 / 5
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L2_2 + L5_2
  L10_2 = -20
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = 2 * L5_2
  L10_2 = L2_2 + L10_2
  L11_2 = 10
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = 3 * L5_2
  L11_2 = L2_2 + L11_2
  L12_2 = -40
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = 4 * L5_2
  L12_2 = L2_2 + L12_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = {}
  L13_2 = 5 * L5_2
  L13_2 = L2_2 + L13_2
  L14_2 = -30
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  A0_2.rocket_position = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = 1
  L9_2 = 5
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = 4
  L10_2 = 3
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = 2
  L11_2 = 6
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  A0_2.rocket_for_event = L6_2
  L6_2 = L1_2.delegate
  if L6_2 then
    L6_2 = 1
    L7_2 = 5
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = 1
      L11_2 = 2
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = L1_2.delegate
        L15_2 = L14_2
        L14_2 = L14_2.add_effect
        L16_2 = {}
        L17_2 = Defs
        L17_2 = L17_2.effects
        L17_2 = L17_2.by_name
        L18_2 = "Dawn_ult_explosion_"
        L19_2 = L13_2
        L18_2 = L18_2 .. L19_2
        L17_2 = L17_2[L18_2]
        L16_2.def = L17_2
        L17_2 = A0_2.rocket_position
        L17_2 = L17_2[L9_2]
        L16_2.origin = L17_2
        L17_2 = A0_2.unit
        L17_2 = L17_2.direction
        L16_2.dir = L17_2
        L14_2(L15_2, L16_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1
  L3_2 = L1_1
  L4_2 = {}
  L5_2 = 1
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.position
  L5_2 = L5_2[1]
  L6_2 = A0_2.position
  L6_2 = L6_2[1]
  if L5_2 == L6_2 then
    L5_2 = Engine
    L5_2 = L5_2.vec_normalize
    L6_2 = {}
    L7_2 = A0_2.direction
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L5_2 = Engine
    L5_2 = L5_2.vec_normalize
    L6_2 = Engine
    L6_2 = L6_2.vec_comp_mult
    L7_2 = {}
    L8_2 = 1
    L9_2 = 0
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = Engine
    L8_2 = L8_2.vec_sub
    L9_2 = A1_2.position
    L10_2 = A0_2.position
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = L5_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.knock_up
  L7_2 = L2_2
  L8_2 = Engine
  L8_2 = L8_2.vec_mult
  L9_2 = L4_2
  L10_2 = L3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = Constants
  L3_2 = L3_2.damage_type
  L3_2 = L3_2.magic
  L2_2.damage_type = L3_2
  L2_2.field = "hp"
  L3_2 = A0_2.unit
  L2_2.source = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.amount = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = A0_2.unit
  L5_2 = L5_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.do_damage
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = L6_1
      L11_2 = A0_2.unit
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Dawn_ult_explosion_1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Dawn_ult_explosion_2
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
L11_1 = L11_1.update
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0.6
L12_1.name = "animation"
L12_1.on_start = L4_1
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L9_1.stages = L10_1
