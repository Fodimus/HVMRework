local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.PetBug_atk
  L4_2 = L3_2.affected_unit
  L4_2[L2_2] = nil
  L4_2 = L2_2.support_skills
  L4_2 = L4_2.PetBug_atk2
  if L4_2 then
    L5_2 = A1_2.shield
    if L5_2 < 0 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A1_2.caster
      L6_2 = L6_2.reflection_damage
      L7_2 = {}
      L7_2.skill = L4_2
      L8_2 = A1_2.unit
      L7_2.target = L8_2
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.PetBug_atk
  L4_2 = L3_2.affected_unit
  L4_2[L2_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if 0 < L5_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A1_2.caster
    L7_2 = L7_2.reflection_damage
    L8_2 = {}
    L9_2 = A1_2.caster
    L9_2 = L9_2.support_skills
    L9_2 = L9_2.PetBug_atk3
    L8_2.skill = L9_2
    L9_2 = A4_2.source
    L8_2.target = L9_2
    L6_2(L7_2, L8_2)
  end
  return L5_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.skill
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 then
            L8_2 = L7_2.skill
            L9_2 = L8_2
            L8_2 = L8_2.take_effect_on
            L10_2 = L7_2.target
            L11_2 = A1_2
            L8_2(L9_2, L10_2, L11_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.affected_unit
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.remove_buff
    L5_2 = A1_2.affected_unit
    L5_2 = L5_2[A2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.support_skills
  L4_2 = L4_2.PetBug_atk3
  if L4_2 then
    L4_2 = override_method
    L5_2 = L3_2.on_damaged
    L6_2 = L3_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_damaged = L4_2
  end
  return L3_2
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetBug_atk
if L6_1 then
  L7_1 = {}
  L6_1.affected_unit = L7_1
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L0_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetBug_atk2
L8_1 = pet
L8_1 = L8_1.support_skills
L8_1 = L8_1.PetBug_atk3
if L7_1 or L8_1 then
  L9_1 = pet
  L10_1 = {}
  L9_1.reflection_damage = L10_1
  L9_1 = pet
  L10_1 = override_method
  L11_1 = pet
  L11_1 = L11_1.do_delay_damage
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_delay_damage = L10_1
end
