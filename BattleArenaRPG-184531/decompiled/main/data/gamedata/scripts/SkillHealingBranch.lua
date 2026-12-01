local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = 2
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = false
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.remove
  L5_2 = L3_2
  L6_2 = L1_2
  L4_2(L5_2, L6_2)
  L4_2 = L1_2.attribs
  L4_2 = L4_2.HP
  L5_2 = L1_2.hp
  L4_2 = L4_2 - L5_2
  if 0 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.do_heal
    L6_2 = L1_2
    L8_2 = A0_2
    L7_2 = A0_2.get_arg0
    L7_2 = L7_2(L8_2)
    L8_2 = "hp"
    L9_2 = L1_2
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L5_2 = L1_2
    L4_2 = L1_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.heal_plus
    L6_2.def = L7_2
    L6_2.external = true
    L4_2(L5_2, L6_2)
    L2_2 = L2_2 - 1
  end
  L4_2 = 0
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L3_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L11_2 = A0_2
      L10_2 = A0_2.do_heal
      L12_2 = L8_2
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L14_2 = "hp"
      L15_2 = L1_2
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = L8_2
      L10_2 = L8_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.heal_plus
      L12_2.def = L13_2
      L12_2.external = true
      L10_2(L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L3_2 = relic
    L3_2.trigger_counter = 1
    return
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = L0_1
  if L3_2 == L4_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L3_1(A0_2, A1_2)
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
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
