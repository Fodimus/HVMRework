local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 525

function L1_1(A0_2, A1_2, A2_2, A3_2)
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

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if 0 < A3_2 then
    L4_2 = A1_2.PetElfsDragon_atk3
    if L4_2 then
      L4_2 = A1_2.PetElfsDragon_atk3
      L4_2 = L4_2.skill
      L5_2 = A1_2.PetElfsDragon_atk3
      L5_2 = L5_2.caster
      L7_2 = L4_2
      L6_2 = L4_2.take_effect_on
      L8_2 = A2_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = {}
  A1_2.damage_list = L3_2
  L3_2 = L2_2.support_skills
  L3_2 = L3_2.PetElfsDragon_atk3
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = {}
    L5_2.skill = L3_2
    L5_2.caster = L2_2
    L4_2.PetElfsDragon_atk3 = L5_2
    L5_2 = override_method
    L6_2 = L4_2.notify_get_damage
    L7_2 = L2_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.notify_get_damage = L5_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.PetElfsDragon_atk3 = nil
end

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2.damage_list
  L7_2 = A4_2.source
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  return L5_2(L6_2, L7_2, L8_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.damage_list
  if L3_2 then
    L3_2 = A1_2.caster
    L4_2 = L3_2.support_skills
    L4_2 = L4_2.PetElfsDragon_atk2
    L5_2 = ipairs
    L6_2 = A1_2.damage_list
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L4_2
      L10_2 = L4_2.take_effect_on
      L12_2 = L9_2
      L13_2 = A1_2
      L10_2(L11_2, L12_2, L13_2)
    end
    L5_2 = {}
    A1_2.damage_list = L5_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.support_skills
  L4_2 = L4_2.PetElfsDragon_atk2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = override_method
    L7_2 = L5_2.on_added
    L8_2 = L3_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_added = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_removed
    L8_2 = L4_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_removed = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_damaged
    L8_2 = L5_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_damaged = L6_2
    L6_2 = override_method
    L7_2 = L5_2.update
    L8_2 = L6_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.update = L6_2
  end
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L0_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
  return L4_2
end

L9_1 = pet
L9_1 = L9_1.skills
L9_1 = L9_1.PetElfsDragon_atk
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L1_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L9_1.create_buff
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_buff = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L8_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
