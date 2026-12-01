local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = "HeroSpider_spider_small"
L2_1 = "HeroSpider"

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.select_target
  L3_2 = L3_2(L4_2)
  A2_2 = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.ability
    if L4_2 then
      L4_2 = A1_2.ability
      L5_2 = L4_2
      L4_2 = L4_2.take_effect_on
      L6_2 = A2_2
      L7_2 = A1_2.unit
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.affected_target
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_12
    end
  end
  L2_2 = nil
  ::lbl_12::
  A1_2.target = L2_2
  L3_2 = A1_2.target
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L5_2 = L2_1
  L6_2 = "#animation_"
  L7_2 = L1_1
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = {}
  L7_2 = L4_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.effect = L5_2
  L6_2.interval = 1
  L6_2.time = 1.5
  L6_2.effect_scale = 0.2
  L7_2 = A1_2.target
  L7_2 = L7_2.direction
  if L7_2 == 1 then
    L6_2.reflection = true
  else
    L6_2.reflection = false
  end
  L7_2 = {}
  L7_2.z = 2
  L7_2.ability = A1_2
  L8_2 = L4_2.battle
  L8_2 = L8_2.alive_camps
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2[L9_2]
  L9_2 = {}
  L10_2 = 1
  L11_2 = 3
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L8_2[L13_2]
    if L14_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L9_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    else
      L15_2 = L4_2.battle
      L15_2 = L15_2.rand
      L17_2 = L15_2
      L16_2 = L15_2.random
      L18_2 = 1
      L19_2 = #L8_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L9_2
      L19_2 = L8_2[L16_2]
      L17_2(L18_2, L19_2)
    end
  end
  L10_2 = pairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L7_2.affected_target = L14_2
    L15_2 = common
    L15_2 = L15_2.copy
    L16_2 = L14_2.position
    L15_2 = L15_2(L16_2)
    L6_2.position = L15_2
    L15_2 = L0_1.create
    L16_2 = L4_2
    L17_2 = L6_2
    L18_2 = L7_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = override_method
    L17_2 = L15_2.take_effect_on
    L18_2 = L3_1
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.take_effect_on = L16_2
    L16_2 = override_method
    L17_2 = L15_2.select_target
    L18_2 = L4_1
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.select_target = L16_2
    L16_2 = L4_2.battle
    L17_2 = L16_2
    L16_2 = L16_2.add_area
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
end

L6_1 = ability
L7_1 = override_method
L8_1 = ability
L8_1 = L8_1.take_effect_at
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.take_effect_at = L7_1
L6_1 = ability
L7_1 = L6_1
L6_1 = L6_1.register_additional_effect
L8_1 = Defs
L8_1 = L8_1.effects
L8_1 = L8_1.by_name
L8_1 = L8_1.HeroSpider_spider_small
L6_1(L7_1, L8_1)
