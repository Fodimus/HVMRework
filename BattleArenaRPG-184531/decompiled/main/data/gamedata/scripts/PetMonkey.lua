local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = A1_2.unit
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = 1
  L8_2 = 2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L11_2 = L6_2.random
    L13_2 = 1
    L14_2 = #L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L5_2[L11_2]
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L5_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = L5_2[1]
    if not L13_2 then
      return
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.timer
  if 0 <= L2_2 then
    L2_2 = A1_2.caster
    L2_2 = L2_2.support_skills
    L2_2 = L2_2.PetMonkey_atk3
    L4_2 = L2_2
    L3_2 = L2_2.select_target
    L5_2 = nil
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.is_alive
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L2_2
        L4_2 = L2_2.power
        L6_2 = A1_2.unit
        L7_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        L6_2 = L3_2
        L5_2 = L3_2.take_heal
        L7_2 = L4_2
        L8_2 = "hp"
        L9_2 = A1_2.unit
        L5_2(L6_2, L7_2, L8_2, L9_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.support_skills
  L5_2 = L5_2.PetMonkey_atk3
  if L5_2 then
    L6_2 = override_method
    L7_2 = L4_2.on_removed_damage
    L8_2 = L1_1
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.on_removed_damage = L6_2
  end
  return L4_2
end

function L3_1(A0_2, A1_2, A2_2)
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetMonkey_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_at
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_at = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetMonkey_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.create_buff
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetMonkey_atk3
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_at
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
