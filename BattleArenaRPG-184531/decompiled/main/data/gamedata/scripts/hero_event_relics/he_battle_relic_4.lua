local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 10

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_arg0
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * 0.01
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = math
    L9_2 = L9_2.abs
    L10_2 = L8_2.orig_attribs
    L10_2 = L10_2.PHYSICAL_ARMOR
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2 * L3_2
    L10_2 = math
    L10_2 = L10_2.abs
    L11_2 = L8_2.orig_attribs
    L11_2 = L11_2.MAGIC_RESISTANCE
    L10_2 = L10_2(L11_2)
    L10_2 = L10_2 * L3_2
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = A1_2.relic_def
    L12_2 = L12_2.skill
    L12_2 = L12_2.buff
    L13_2 = {}
    L14_2 = -L9_2
    L13_2.PHYSICAL_ARMOR = L14_2
    L14_2 = -L10_2
    L13_2.MAGIC_RESISTANCE = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L11_2
    L14_2 = L8_2
    L15_2 = nil
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = L8_2
    L13_2 = L8_2.add_buff
    L15_2 = L12_2
    L16_2 = nil
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L8_2
    L13_2 = L8_2.add_effect
    L15_2 = {}
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroForestWarden_Sp2_Teleport_appear
    L15_2.def = L16_2
    L15_2.external = true
    L13_2(L14_2, L15_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroForestWarden_Sp2_Teleport_appear
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
