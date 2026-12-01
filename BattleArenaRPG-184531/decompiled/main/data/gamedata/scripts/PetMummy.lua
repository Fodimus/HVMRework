local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 412

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.caster
  L4_2 = L3_2.support_skills
  L4_2 = L4_2.PetMummy_atk2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = L2_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L3_2.support_skills
  L5_2 = L5_2.PetMummy_atk3
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = L2_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L6_2(L7_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L0_1
    L6_2 = L6_2[L7_2]
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
  return L4_2
end

L5_1 = pet
L5_1 = L5_1.skills
L5_1 = L5_1.PetMummy_atk
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.take_effect_on
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_on = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetMummy_atk2
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetMummy_atk3
if L6_1 or L7_1 then
  L8_1 = override_method
  L9_1 = L5_1.create_buff
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L5_1.create_buff = L8_1
end
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
