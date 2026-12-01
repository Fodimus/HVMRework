local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2[1]
  if L6_2 then
    L6_2 = L4_2.battle
    L6_2 = L6_2.rand
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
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
      L13_2 = L5_2[L12_2]
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L5_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
      L15_2 = A1_2
      L14_2 = A1_2.take_effect_on
      L16_2 = L13_2
      L17_2 = L4_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L8_2 = L4_2.opp_camp
  L8_2 = -L8_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2[1]
  if L7_2 then
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = L6_2
    
    function L9_2(A0_3, A1_3)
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
    
    L7_2(L8_2, L9_2)
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L9_2 = #L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = 1
    L9_2 = L7_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L6_2[L11_2]
      L14_2 = A1_2
      L13_2 = A1_2.take_effect_on
      L15_2 = L12_2
      L16_2 = L4_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.self_camp
  L6_2 = L4_2.opp_camp
  if L5_2 == L6_2 then
    L6_2 = A1_2
    L5_2 = A1_2.base_take_effect_on
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = L4_2.support_skills
      L6_2 = L6_2.PetLion_atk2
      if L6_2 then
        L7_2 = Defs
        L7_2 = L7_2.buffs
        L7_2 = L7_2.by_id
        L8_2 = L6_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[2]
        L7_2 = L7_2[L8_2]
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A2_2
        L11_2 = L4_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = common
        L9_2 = L9_2.is_element_in_table
        L10_2 = A2_2.def
        L10_2 = L10_2.tags
        L11_2 = "hunter"
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L10_2 = A2_2
          L9_2 = A2_2.take_damage
          L11_2 = {}
          L12_2 = L6_2.def
          L12_2 = L12_2.script_args
          L12_2 = L12_2[1]
          L11_2.amount = L12_2
          L12_2 = Constants
          L12_2 = L12_2.damage_type
          L12_2 = L12_2.holy
          L11_2.damage_type = L12_2
          L11_2.field = "mp"
          L12_2 = A1_2.unit
          L11_2.source = L12_2
          L9_2(L10_2, L11_2)
        end
      end
      L7_2 = L4_2.support_skills
      L7_2 = L7_2.PetLion_atk3
      if L7_2 then
        L9_2 = L7_2
        L8_2 = L7_2.take_effect_on
        L10_2 = A2_2
        L11_2 = A3_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  else
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[3]
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.shield_value = L8_2
    L5_2 = L5_2(L6_2, L7_2)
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
    L7_2 = L7_2.PetLion_atk2
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = L4_2.support_skills
    L8_2 = L8_2.PetLion_atk3
    if L8_2 then
      L10_2 = A2_2
      L9_2 = A2_2.remove_negative_buffs
      L9_2(L10_2)
    end
  end
end

L2_1 = pet
L2_1 = L2_1.skills
L2_1 = L2_1.PetLion_atk
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.take_effect_on
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_on = L3_1
  L3_1 = override_method
  L4_1 = L2_1.take_effect_at
  L5_1 = L0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_at = L3_1
end
