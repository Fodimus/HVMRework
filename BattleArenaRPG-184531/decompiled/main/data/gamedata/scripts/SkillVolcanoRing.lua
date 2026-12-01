local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 140

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L2_2.position
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.Horn_lava
  L5_2.def = L6_2
  L5_2.origin = L4_2
  L6_2 = L3_2.delegate
  if L6_2 then
    L6_2 = L3_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.search_all_targets
  L9_2 = L2_2.opp_camp
  L10_2 = {}
  L10_2.enchanted = true
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = 0
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = Engine
    L14_2 = L14_2.calc_distance_sq
    L15_2 = L13_2.position
    L16_2 = L4_2
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2 ^ 0.5
    L15_2 = L0_1
    if L14_2 < L15_2 then
      L16_2 = A0_2
      L15_2 = A0_2.do_damage
      L17_2 = L13_2
      L18_2 = L6_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = L13_2.mp
      if 0 < L15_2 then
        L15_2 = {}
        L16_2 = Constants
        L16_2 = L16_2.damage_type
        L16_2 = L16_2.holy
        L15_2.damage_type = L16_2
        L15_2.field = "mp"
        L15_2.source = L2_2
        L16_2 = L13_2.mp
        L16_2 = L16_2 * 0.2
        L15_2.amount = L16_2
        L17_2 = A0_2
        L16_2 = A0_2.do_damage
        L18_2 = L13_2
        L19_2 = L15_2
        L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L17_2 or L18_2
        if not L17_2 then
          L18_2 = 0
        end
        L8_2 = L8_2 + L18_2
      end
    end
  end
  if 0 < L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.do_heal
    L11_2 = L2_2
    L12_2 = L8_2
    L13_2 = "mp"
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Horn_lava
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
