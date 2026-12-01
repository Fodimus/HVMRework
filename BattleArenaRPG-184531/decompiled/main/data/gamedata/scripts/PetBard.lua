local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.PetBard_atk
  if L2_2 then
    L3_2 = A1_2.shield
    if L3_2 < 0 then
      L3_2 = A1_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.take_heal
      L5_2 = L2_2.def
      L5_2 = L5_2.base_value
      L6_2 = "hp"
      L7_2 = A1_2.caster
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
    L3_2 = L2_2.affected_unit
    L4_2 = A1_2.unit
    L3_2[L4_2] = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.affected_unit
  L4_2 = L4_2[A2_2]
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.remove_buff
    L6_2 = A1_2.affected_unit
    L6_2 = L6_2[A2_2]
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2.affected_unit
  L4_2[A2_2] = L3_2
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = #L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2[L10_2]
    L13_2 = A1_2
    L12_2 = A1_2.take_effect_on
    L14_2 = L11_2
    L15_2 = L4_2
    L12_2(L13_2, L14_2, L15_2)
  end
  L7_2 = L4_2.support_skills
  L7_2 = L7_2.PetBard_atk3
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.take_effect_on
    L10_2 = L5_2[1]
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetBard_atk2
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

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetBard_atk
if L4_1 then
  L5_1 = {}
  L4_1.affected_unit = L5_1
  L5_1 = override_method
  L6_1 = L4_1.create_buff
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_buff = L5_1
  L5_1 = override_method
  L6_1 = L4_1.take_effect_at
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_at = L5_1
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end
