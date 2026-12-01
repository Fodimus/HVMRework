local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 5

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = L7_2.attribs
    L9_2 = L9_2.HEAL_MOD
    L9_2 = L9_2 + 1
    L11_2 = A1_2
    L10_2 = A1_2.get_arg0
    L10_2 = L10_2(L11_2)
    L10_2 = L10_2 * 0.01
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 ~= 0 then
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = A1_2.relic_def
      L10_2 = L10_2.skill
      L10_2 = L10_2.buff
      L11_2 = {}
      L12_2 = -L8_2
      L11_2.HEAL_MOD = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L7_2
      L13_2 = nil
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L7_2
      L11_2 = L7_2.add_buff
      L13_2 = L10_2
      L14_2 = nil
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = L7_2
      L11_2 = L7_2.add_effect
      L13_2 = {}
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.atk_HeroVampire_explosion
      L13_2.def = L14_2
      L13_2.external = true
      L11_2(L12_2, L13_2)
    end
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
  L5_2 = L5_2.atk_HeroVampire_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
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
