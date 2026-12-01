local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.support_skills
  L4_2 = L4_2.PetLoki_atk2
  if L4_2 then
    L5_2 = {}
    L4_2.effects_list = L5_2
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2
    L8_2 = A1_2
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.target
    if L8_2 then
      L8_2 = A1_2.target
      L9_2 = L8_2
      L8_2 = L8_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.enable_track
        L10_2 = A1_2.target
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.target
        L7_2.my_target = L8_2
      end
    end
    L9_2 = A1_2
    L8_2 = A1_2.select_target
    L10_2 = nil
    L8_2(L9_2, L10_2)
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.add_projectile
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.phisical
  if A3_2 == L4_2 then
    L4_2 = A1_2.caster
    L4_2 = L4_2.support_skills
    L4_2 = L4_2.PetLoki_atk3
    L6_2 = L4_2
    L5_2 = L4_2.power
    L7_2 = A1_2.caster
    L8_2 = A1_2.unit
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A2_2 = A2_2 + L5_2
  end
  return A2_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.support_skills
  L2_2 = L2_2.PetLoki_atk2
  L3_2 = L2_2.effects_list
  L4_2 = A1_2.unit
  L3_2[L4_2] = true
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L5_2 = A1_2
  L4_2 = A1_2.calc_add_value
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_buff_params
  L7_2 = A1_2.buff_def
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2.MAGIC_SPEEDER = L6_2
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A1_2.buff_def
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L8_2 = L6_2
  L9_2 = A2_2
  L10_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_added
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_added = L8_2
  L8_2 = L3_2.support_skills
  L8_2 = L8_2.PetLoki_atk3
  if L8_2 then
    L8_2 = override_method
    L9_2 = L7_2.on_damaged
    L10_2 = L2_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_damaged = L8_2
  end
  return L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L4_2 = A1_2.effects_list
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L7_2 = A3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
end

L7_1 = pet
L7_1 = L7_1.skills
L7_1 = L7_1.PetLoki_atk
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.create_projectile
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.create_projectile = L8_1
  L8_1 = override_method
  L9_1 = L7_1.start
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.start = L8_1
end
L8_1 = pet
L8_1 = L8_1.support_skills
L8_1 = L8_1.PetLoki_atk2
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = pet
L9_1 = L9_1.support_skills
L9_1 = L9_1.PetLoki_atk3
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
