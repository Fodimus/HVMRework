local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = A0_2[1]
  L2_2 = L2_2.attribs
  L2_2 = L2_2.PHYSICAL_ARMOR
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2.attribs
    L8_2 = L8_2.PHYSICAL_ARMOR
    if L2_2 > L8_2 then
      L8_2 = L7_2.attribs
      L2_2 = L8_2.PHYSICAL_ARMOR
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return L3_2
  end
  A1_2.target = nil
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
    else
      if L5_2 then
        L10_2 = A1_2.unit
        if L9_2 == L10_2 then
      end
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L6_2 = #L4_2
  if 0 < L6_2 then
    L6_2 = L0_1
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2[L6_2]
    A1_2.target = L7_2
  end
  L6_2 = A1_2.target
  return L6_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2.buff_effects
    L6_2 = L6_2.stun
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroRogue_atk5
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
    else
      if L5_2 then
        L10_2 = A1_2.unit
        if L9_2 == L10_2 then
      end
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L4_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.AGILITY
    L3_3 = A1_3.attribs
    L3_3 = L3_3.AGILITY
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = #L4_2
  if L6_2 == 0 then
    return
  end
  L6_2 = 3
  L7_2 = #L4_2
  if L6_2 > L7_2 then
    L6_2 = #L4_2
  end
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A1_2
    L11_2 = A1_2.take_effect_on
    L13_2 = L4_2[L10_2]
    L14_2 = A1_2.unit
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = 1
  L5_2 = A1_2.target
  if A3_2 ~= L5_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L5_2 / 100
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2 = L5_2 * L4_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroRogue_ult
L6_1 = override_method
L7_1 = L5_1.select_target
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.select_target = L6_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroRogue_atk2
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_at
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_at = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroRogue_atk3
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.power
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.power = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroRogue_atk5
if L8_1 then
  L9_1 = override_method
  L10_1 = L5_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L5_1.take_effect_on = L9_1
end
