local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A1_2.relic_def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A1_2
  L6_2 = A1_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L3_2
    L11_2 = L8_2
    L12_2 = A1_2.source
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.add_buff
    L12_2 = L9_2
    L13_2 = A1_2.source
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L8_2
    L10_2 = L8_2.add_effect
    L12_2 = {}
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.DarkLord_explosion
    L12_2.def = L13_2
    L12_2.external = true
    L10_2(L11_2, L12_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.activate
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.DarkLord_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = 3
end

L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.preload_resources
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.on_unit_ult_casting
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_ult_casting = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.put_in_battle
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.put_in_battle = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L0_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1
