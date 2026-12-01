local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = 569

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.get_heroes_list
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L6_2 = L6_2.rand
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = #L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L6_2
    L12_2 = L6_2.random
    L14_2 = 1
    L15_2 = #L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L5_2[L12_2]
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L5_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.self_camp
  L6_2 = L4_2.opp_camp
  if L5_2 == L6_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L0_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L4_2.support_skills
    L7_2 = L7_2.PetMoose_atk3
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L6_2 = A1_2
    L5_2 = A1_2.base_take_effect_on
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = L4_2.support_skills
      L6_2 = L6_2.PetMoose_atk2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

L3_1 = pet
L3_1 = L3_1.skills
L3_1 = L3_1.PetMoose_atk
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.take_effect_at
  L6_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.take_effect_at = L4_1
  L4_1 = override_method
  L5_1 = L3_1.take_effect_on
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.take_effect_on = L4_1
end
