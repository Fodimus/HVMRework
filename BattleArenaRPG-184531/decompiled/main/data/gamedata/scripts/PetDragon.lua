local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A4_2.field
  if not L6_2 then
    L6_2 = "hp"
  end
  if 0 < L5_2 and L6_2 == "hp" then
    L7_2 = A1_2.damage_power
    L5_2 = L5_2 + L7_2
  end
  return L5_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = Buff
  L5_2 = A1_2.buff_def
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.def
  L6_2 = L3_2.attribs
  L7_2 = L5_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L5_2.plus_mul
  L8_2 = L6_2 * L7_2
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L9_2 = L9_2 + L8_2
  L4_2.damage_power = L9_2
  L9_2 = override_method
  L10_2 = L4_2.on_damaged
  L11_2 = L0_1
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.on_damaged = L9_2
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A4_2.field
  if not L6_2 then
    L6_2 = "hp"
  end
  if 0 < L5_2 and L6_2 == "hp" then
    L7_2 = A1_2.unit
    L8_2 = {}
    L9_2 = L7_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L11_2 = L7_2.self_camp
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = L12_2.buff_effects
      L13_2 = L13_2.untargetable
      if L13_2 then
      elseif L12_2 == L7_2 then
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L8_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    L9_2 = L8_2[1]
    if L9_2 then
      L9_2 = L7_2.battle
      L9_2 = L9_2.rand
      L11_2 = L9_2
      L10_2 = L9_2.random
      L12_2 = 1
      L13_2 = #L8_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L8_2[L10_2]
      L12_2 = A1_2.caster
      L13_2 = {}
      L14_2 = {}
      L15_2 = A1_2.damage_power
      L14_2.amount = L15_2
      L15_2 = Constants
      L15_2 = L15_2.damage_type
      L15_2 = L15_2.holy
      L14_2.damage_type = L15_2
      L14_2.field = "hp"
      L14_2.source = L12_2
      L13_2[L11_2] = L14_2
      L12_2.damage_list = L13_2
    end
  end
  return L5_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = Buff
  L5_2 = A1_2.buff_def
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.def
  L6_2 = L3_2.attribs
  L7_2 = L5_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L5_2.plus_mul
  L8_2 = L6_2 * L7_2
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L9_2 = L9_2 + L8_2
  L4_2.damage_power = L9_2
  L9_2 = override_method
  L10_2 = L4_2.on_damaged
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.on_damaged = L9_2
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.damage_list
  if L3_2 then
    L3_2 = pairs
    L4_2 = A1_2.damage_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L6_2
      L8_2 = L6_2.take_damage
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    A1_2.damage_list = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetDragon_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.create_buff
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetDragon_atk3
if L6_1 then
  L7_1 = pet
  L8_1 = override_method
  L9_1 = pet
  L9_1 = L9_1.update
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.update = L8_1
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
end
