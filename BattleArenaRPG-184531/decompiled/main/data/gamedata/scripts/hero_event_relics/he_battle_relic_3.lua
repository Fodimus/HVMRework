local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 10

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.get_affected_camp
    L5_2 = A1_2.opp_camp
    L6_2 = {}
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
  end
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L5_2 = nil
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
  L7_2 = common
  L7_2 = L7_2.is_element_in_table
  L8_2 = L3_2.def
  L8_2 = L8_2.tags
  L9_2 = "light"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = ipairs
    L8_2 = L2_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A1_2
      L12_2 = A1_2.do_damage
      L14_2 = L11_2
      L15_2 = L6_2
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L11_2
      L12_2 = L11_2.add_effect
      L14_2 = {}
      L15_2 = Defs
      L15_2 = L15_2.effects
      L15_2 = L15_2.by_name
      L15_2 = L15_2.HeroLordDemon_epic_6_Sp1_Meteor
      L14_2.def = L15_2
      L12_2(L13_2, L14_2)
    end
    L5_2 = true
  else
    L8_2 = A1_2
    L7_2 = A1_2.do_damage
    L9_2 = L3_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L3_2
    L7_2 = L3_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroLordDemon_epic_6_Sp1_Meteor
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroLordDemon_epic_6_Sp1_Meteor
  L3_2(L4_2, L5_2)
end

L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1
