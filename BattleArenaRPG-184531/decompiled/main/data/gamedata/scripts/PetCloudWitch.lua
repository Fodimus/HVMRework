local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 574

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = #A0_2
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2
    L10_2 = A0_2[L8_2]
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = A0_2[L8_2]
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = A0_2[L8_2]
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1
  L7_2 = L5_2
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.unit_type
    L2_3 = Constants
    L2_3 = L2_3.unit_type
    L2_3 = L2_3.hero
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2.unit
  L8_2 = L8_2.battle
  L8_2 = L8_2.rand
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = #L6_2
    if 0 < L14_2 then
      L15_2 = L8_2
      L14_2 = L8_2.random
      L16_2 = 1
      L17_2 = #L6_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = A0_2
      L16_2 = A1_2
      L17_2 = L6_2[L14_2]
      L17_2 = L17_2.position
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L6_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    else
      L14_2 = #L7_2
      if 0 < L14_2 then
        L15_2 = L8_2
        L14_2 = L8_2.random
        L16_2 = 1
        L17_2 = #L7_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L15_2 = A0_2
        L16_2 = A1_2
        L17_2 = L7_2[L14_2]
        L17_2 = L17_2.position
        L18_2 = L4_2
        L15_2(L16_2, L17_2, L18_2)
        L15_2 = table
        L15_2 = L15_2.remove
        L16_2 = L7_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      else
        L14_2 = #L5_2
        if 0 < L14_2 then
          L15_2 = L8_2
          L14_2 = L8_2.random
          L16_2 = 1
          L17_2 = #L5_2
          L14_2 = L14_2(L15_2, L16_2, L17_2)
          L15_2 = A0_2
          L16_2 = A1_2
          L17_2 = L5_2[L14_2]
          L17_2 = L17_2.position
          L18_2 = L4_2
          L15_2(L16_2, L17_2, L18_2)
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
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
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.def
  L4_2 = L4_2.role
  L5_2 = Constants
  L5_2 = L5_2.unit_role
  L5_2 = L5_2.tank
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L5_1 = pet
L5_1 = L5_1.skills
L5_1 = L5_1.PetCloudWitch_atk
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.take_effect_at
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_at = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetCloudWitch_atk2
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetCloudWitch_atk3
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
