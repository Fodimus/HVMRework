local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
  end
end

function L1_1(A0_2, A1_2)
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
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = nil
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_all_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2[1]
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  end
  if not L3_2 then
    return
  end
  L7_2 = L3_2
  L6_2 = L3_2.add_effect
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.TitanDragon_goal
  L8_2.def = L9_2
  L8_2.external = true
  L6_2(L7_2, L8_2)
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
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_sq
    L13_2 = L11_2.position
    L14_2 = L3_2.position
    L12_2 = L12_2(L13_2, L14_2)
    L12_2 = L12_2 ^ 0.5
    L13_2 = A0_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.script_args
    L13_2 = L13_2[1]
    if L12_2 < L13_2 then
      L14_2 = A0_2
      L13_2 = A0_2.do_damage
      L15_2 = L11_2
      L16_2 = L6_2
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = common
      L13_2 = L13_2.is_element_in_table
      L14_2 = L11_2.def
      L14_2 = L14_2.tags
      L15_2 = "ordu"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = A0_2
        L13_2 = A0_2.do_damage
        L15_2 = L11_2
        L16_2 = {}
        L17_2 = Constants
        L17_2 = L17_2.damage_type
        L17_2 = L17_2.holy
        L16_2.damage_type = L17_2
        L16_2.field = "mp"
        L16_2.source = L2_2
        L17_2 = L11_2.mp
        L16_2.amount = L17_2
        L13_2(L14_2, L15_2, L16_2)
      end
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
  L5_2 = L5_2.TitanDragon_goal
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "apply"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
