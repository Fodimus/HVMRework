local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = Constants
  L8_2 = L8_2.camp
  L8_2 = L8_2.both
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.unit_type
    L11_2 = Constants
    L11_2 = L11_2.unit_type
    L11_2 = L11_2.pet
    if L10_2 ~= L11_2 then
      L10_2 = L9_2.config
      L10_2 = L10_2.is_summoned
      if not L10_2 then
        L10_2 = #L5_2
        L10_2 = L10_2 + 1
        L5_2[L10_2] = L9_2
      end
    end
  end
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

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.base_take_effect_on
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L8_2 = A1_2
    L7_2 = A1_2.calc_add_value
    L7_2 = L7_2(L8_2)
    L8_2 = A2_2.self_camp
    L9_2 = L4_2.opp_camp
    if L8_2 == L9_2 then
      L9_2 = A2_2
      L8_2 = A2_2.take_damage
      L10_2 = {}
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.holy
      L10_2.damage_type = L11_2
      L10_2.field = "hp"
      L10_2.source = L4_2
      L11_2 = A1_2.def
      L11_2 = L11_2.base_value
      L11_2 = L11_2 + L7_2
      L10_2.amount = L11_2
      L8_2(L9_2, L10_2)
    else
      L9_2 = A2_2
      L8_2 = A2_2.take_heal
      L10_2 = A1_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L10_2 = L10_2 + L7_2
      L11_2 = "hp"
      L12_2 = L4_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    L8_2 = L4_2.support_skills
    L8_2 = L8_2.PetEye_atk2
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.take_effect_on
      L11_2 = A2_2
      L12_2 = A3_2
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = L4_2.support_skills
    L9_2 = L9_2.PetEye_atk3
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.take_effect_on
      L12_2 = A2_2
      L13_2 = A3_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.unit
  L5_2 = L5_2.opp_camp
  if L4_2 == L5_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = {}
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2.amount = L7_2
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.holy
    L6_2.damage_type = L7_2
    L6_2.field = "mp"
    L7_2 = A1_2.unit
    L6_2.source = L7_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.buff_def
  L5_2 = A1_2
  L4_2 = A1_2.calc_add_value
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2.self_camp
  L6_2 = A1_2.unit
  L6_2 = L6_2.opp_camp
  if L5_2 == L6_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.base_value
    L7_2.MAGIC_RESISTANCE = L8_2
    L7_2.effect_name = "HeroOlen_shield"
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroOlen_shield
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.buff_def = L5_2
    L4_2 = -L4_2
  else
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.MAGIC_RESISTANCE = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.buff_def = L5_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.get_buff_params
  L7_2 = A1_2.buff_def
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A1_2.buff_def
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L3_2
  L7_2 = Buff
  L8_2 = L6_2
  L9_2 = A2_2
  L10_2 = A1_2.unit
  return L7_2(L8_2, L9_2, L10_2)
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetEye_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_at
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_at = L5_1
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetEye_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.take_effect_on
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_on = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetEye_atk3
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.HeroOlen_shield
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
end
