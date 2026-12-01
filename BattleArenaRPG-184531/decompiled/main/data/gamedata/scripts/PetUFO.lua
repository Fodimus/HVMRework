local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if L4_2 < 1 then
    return
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.INTELLIGENCE
    L3_3 = A1_3.attribs
    L3_3 = L3_3.INTELLIGENCE
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L6_2 = 1
    L7_2 = L5_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L3_2[L9_2]
      A1_2.target = L10_2
      L10_2 = A0_2
      L11_2 = A1_2
      L10_2(L11_2)
    end
  else
    L6_2 = 1
    L7_2 = L4_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L3_2[L9_2]
      A1_2.target = L10_2
      L10_2 = A0_2
      L11_2 = A1_2
      L10_2(L11_2)
    end
    L6_2 = L5_2 - L4_2
    L7_2 = L2_2.battle
    L7_2 = L7_2.rand
    L8_2 = 1
    L9_2 = L6_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L7_2
      L12_2 = L7_2.random
      L14_2 = 1
      L15_2 = #L3_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L3_2[L12_2]
      A1_2.target = L13_2
      L13_2 = A0_2
      L14_2 = A1_2
      L13_2(L14_2)
    end
  end
  L6_2 = L2_2.support_skills
  L6_2 = L6_2.PetUFO_atk3
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.def
      L12_2 = L12_2.role
      L13_2 = Constants
      L13_2 = L13_2.unit_role
      L13_2 = L13_2.killer
      if L12_2 == L13_2 then
        L13_2 = L6_2
        L12_2 = L6_2.take_effect_on
        L14_2 = L11_2
        L15_2 = L2_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = Buff
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  return L3_2(L4_2, L5_2, L6_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetUFO_atk2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L4_2
end

L3_1 = pet
L3_1 = L3_1.skills
L3_1 = L3_1.PetUFO_atk
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.create_buff
  L6_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_buff = L4_1
  L4_1 = override_method
  L5_1 = L3_1.take_effect_on
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.take_effect_on = L4_1
  L4_1 = override_method
  L5_1 = L3_1.do_attack
  L6_1 = L0_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.do_attack = L4_1
end
