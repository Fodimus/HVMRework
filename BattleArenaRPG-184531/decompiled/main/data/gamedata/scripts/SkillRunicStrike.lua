local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 10

function L1_1(A0_2, A1_2, A2_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.search_all_targets
    L8_2 = L2_2.opp_camp
    L9_2 = {}
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  if not L4_2 then
    return
  end
  L6_2 = nil
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L2_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = common
  L8_2 = L8_2.is_element_in_table
  L9_2 = L4_2.def
  L9_2 = L9_2.tags
  L10_2 = "light"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.search_all_targets
    L10_2 = L2_2.opp_camp
    L11_2 = {}
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = A0_2
      L14_2 = A0_2.do_damage
      L16_2 = L13_2
      L17_2 = L7_2
      L14_2(L15_2, L16_2, L17_2)
      L15_2 = L13_2
      L14_2 = L13_2.add_effect
      L16_2 = {}
      L17_2 = Defs
      L17_2 = L17_2.effects
      L17_2 = L17_2.by_name
      L17_2 = L17_2.HeroLordDemon_epic_6_Sp1_Meteor
      L16_2.def = L17_2
      L14_2(L15_2, L16_2)
    end
    L6_2 = true
  else
    L9_2 = A0_2
    L8_2 = A0_2.do_damage
    L10_2 = L4_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L4_2
    L8_2 = L4_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.HeroLordDemon_epic_6_Sp1_Meteor
    L10_2.def = L11_2
    L8_2(L9_2, L10_2)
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
  L5_2 = L5_2.HeroLordDemon_epic_6_Sp1_Meteor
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
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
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
