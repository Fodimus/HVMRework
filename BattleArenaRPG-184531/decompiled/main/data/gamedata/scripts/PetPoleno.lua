local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 4028

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 2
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

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A4_2.field
  if L5_2 == "hp" then
    L5_2 = A1_2.caster
    L5_2 = L5_2.support_skills
    L5_2 = L5_2.PetPoleno_atk3
    if L5_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.base_value
      L7_2 = A4_2.amount
      L6_2 = L6_2 * L7_2
      L6_2 = L6_2 * 0.01
      L7_2 = A1_2.caster
      L7_2 = L7_2.dmg_list
      L8_2 = A4_2.source
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L7_2 = A1_2.caster
        L7_2 = L7_2.dmg_list
        L8_2 = A4_2.source
        L9_2 = {}
        L9_2.amount = L6_2
        L9_2.damage_type = A3_2
        L9_2.field = "hp"
        L10_2 = A1_2.caster
        L9_2.source = L10_2
        L7_2[L8_2] = L9_2
      else
        L7_2 = A1_2.caster
        L7_2 = L7_2.dmg_list
        L8_2 = A4_2.source
        L7_2 = L7_2[L8_2]
        L8_2 = A1_2.caster
        L8_2 = L8_2.dmg_list
        L9_2 = A4_2.source
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.amount
        L8_2 = L8_2 + L6_2
        L7_2.amount = L8_2
      end
    end
  end
  return A2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.support_skills
  L5_2 = L5_2.PetPoleno_atk3
  if L5_2 then
    L5_2 = override_method
    L6_2 = L4_2.on_damaged
    L7_2 = L2_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.on_damaged = L5_2
  end
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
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
    L9_2 = A1_2.caster
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.caster
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = pairs
  L4_2 = A1_2.dmg_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L6_2
    L8_2 = L6_2.take_damage
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = {}
  A1_2.dmg_list = L3_2
  A1_2.dtt = 0
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetPoleno_atk
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_at
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_at = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetPoleno_atk2
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_buff
  L10_1 = L0_1
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
L8_1 = pet
L8_1 = L8_1.support_skills
L8_1 = L8_1.PetPoleno_atk3
if L8_1 then
  L9_1 = pet
  L10_1 = {}
  L9_1.dmg_list = L10_1
  L9_1 = pet
  L10_1 = override_method
  L11_1 = pet
  L11_1 = L11_1.update
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.update = L10_1
  L9_1 = override_method
  L10_1 = L6_1.create_buff
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L6_1.create_buff = L9_1
end
