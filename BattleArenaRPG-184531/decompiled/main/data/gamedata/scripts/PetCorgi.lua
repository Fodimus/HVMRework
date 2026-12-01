local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.support_skills
    L5_2 = L5_2.PetCorgi_atk2
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A3_2.def
  L6_2 = L6_2.role
  L7_2 = Constants
  L7_2 = L7_2.unit_role
  L7_2 = L7_2.doctor
  if L6_2 == L7_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_cast
  L4_2 = {}
  L5_2 = A1_2.caster
  L5_2 = L5_2.support_skills
  L5_2 = L5_2.PetCorgi_atk3
  L4_2.skill = L5_2
  L5_2 = A1_2.unit
  L4_2.target = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.calc_add_value
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_buff_params
  L6_2 = A1_2.buff_def
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.create
  L7_2 = L5_2
  L8_2 = A2_2
  L9_2 = A1_2.unit
  L10_2 = A2_2.direction
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A1_2.unit
  L7_2 = L7_2.support_skills
  L7_2 = L7_2.PetCorgi_atk3
  if L7_2 then
    L8_2 = override_method
    L9_2 = L6_2.on_added
    L10_2 = L3_1
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.on_added = L8_2
  end
  return L6_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_cast
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.need_cast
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
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.need_cast = L3_2
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetCorgi_atk
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.power
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.power = L7_1
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetCorgi_atk2
if L7_1 then
  L8_1 = {}
  L7_1.affected_unit = L8_1
  L8_1 = override_method
  L9_1 = L7_1.create_buff
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.create_buff = L8_1
  L8_1 = pet
  L9_1 = {}
  L8_1.need_cast = L9_1
  L8_1 = pet
  L9_1 = override_method
  L10_1 = pet
  L10_1 = L10_1.do_delay_damage
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.do_delay_damage = L9_1
end
