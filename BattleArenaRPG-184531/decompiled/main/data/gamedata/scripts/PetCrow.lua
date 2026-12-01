local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L7_2 = A2_2
    L6_2 = A2_2.take_heal
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L9_2 = "mp"
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetCrow_atk2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L4_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.support_skills
  L2_2 = L2_2.PetCrow_atk2
  if L2_2 then
    L3_2 = A1_2.shield
    if L3_2 < 0 then
      L3_2 = A1_2.caster
      L3_2 = L3_2.support_skills
      L3_2 = L3_2.PetCrow_atk3
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2.caster
      L5_2 = L5_2.need_cast
      L6_2 = {}
      L6_2.skill = L3_2
      L7_2 = A1_2.unit
      L6_2.target = L7_2
      L4_2(L5_2, L6_2)
    end
    L3_2 = L2_2.affected_unit
    L4_2 = A1_2.unit
    L3_2[L4_2] = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.affected_unit
  L4_2 = L4_2[A2_2]
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.remove_buff
    L6_2 = A1_2.affected_unit
    L6_2 = L6_2[A2_2]
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2.affected_unit
  L4_2[A2_2] = L3_2
  return L3_2
end

function L3_1(A0_2, A1_2, A2_2)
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
            L8_2 = L8_2.take_effect_at
            L10_2 = L7_2.target
            L10_2 = L10_2.position
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.need_cast = L3_2
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetCrow_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetCrow_atk2
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetCrow_atk3
if L5_1 and L6_1 then
  L7_1 = {}
  L5_1.affected_unit = L7_1
  L7_1 = override_method
  L8_1 = L5_1.create_buff
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L5_1.create_buff = L7_1
  L7_1 = pet
  L8_1 = {}
  L7_1.need_cast = L8_1
  L7_1 = pet
  L8_1 = override_method
  L9_1 = pet
  L9_1 = L9_1.do_delay_damage
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.do_delay_damage = L8_1
end
