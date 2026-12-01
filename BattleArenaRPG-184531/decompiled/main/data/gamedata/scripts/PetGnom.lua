local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)
L1_1 = 523
L2_1 = 524

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.target
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.enable_track
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.def
  L5_2 = L4_2.script_args
  L5_2 = L5_2[2]
  if L5_2 <= 0 then
    return L3_2
  end
  L6_2 = Engine
  L6_2 = L6_2.vec_sub
  L7_2 = L2_2.position
  L8_2 = L3_2.position
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2[1]
  L8_2 = L8_2 / L5_2
  L9_2 = L6_2[2]
  L9_2 = L9_2 / L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2.velocity = L7_2
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.reflection_damage
  L4_2 = {}
  L5_2 = A1_2.caster
  L5_2 = L5_2.skills
  L5_2 = L5_2.PetGnom_atk
  L4_2.skill = L5_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.position
  L4_2.position = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.attack_from_buff
  if not L4_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = Buff
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L1_1
      L7_2 = L7_2[L8_2]
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = override_method
      L8_2 = L6_2.on_removed_damage
      L9_2 = L4_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.on_removed_damage = L7_2
      L8_2 = L5_2
      L7_2 = L5_2.add_buff
      L9_2 = L6_2
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L4_2.support_skills
      L7_2 = L7_2.PetGnom_atk3
      if L7_2 then
        L9_2 = L7_2
        L8_2 = L7_2.take_effect_at
        L10_2 = L5_2.position
        L8_2(L9_2, L10_2)
      end
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.base_take_effect_on
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = L4_2.support_skills
    L6_2 = L6_2.PetGnom_atk2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if not A2_2 then
    return
  end
  L4_2 = A2_2.def
  L4_2 = L4_2.role
  L5_2 = Constants
  L5_2 = L5_2.unit_role
  L5_2 = L5_2.tank
  if L4_2 ~= L5_2 then
    return
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.PetGnom_atk
  L6_2 = L5_2.target
  if not A2_2 or not L6_2 then
    return
  end
  if A2_2 == L6_2 then
  else
    L7_2 = A1_2.buff_def
    L8_2 = Buff
    L8_2 = L8_2.check_add_buff
    L9_2 = L4_2.battle
    L9_2 = L9_2.rand
    L10_2 = L7_2
    L11_2 = A1_2.level
    L12_2 = A2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    if L8_2 then
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L11_2 = L2_1
      L10_2 = L10_2[L11_2]
      L11_2 = L0_1.create
      L12_2 = L10_2
      L13_2 = A2_2
      L14_2 = L4_2
      L15_2 = 70
      L16_2 = L6_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      L12_2 = Buff
      L12_2 = L12_2.create
      L13_2 = L7_2
      L14_2 = A2_2
      L15_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = A2_2
      L13_2 = A2_2.add_buff
      L15_2 = L12_2
      L16_2 = L4_2
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = A2_2
      L13_2 = A2_2.add_buff
      L15_2 = L11_2
      L16_2 = L4_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.skill
        if L8_2 then
          L8_2 = L7_2.position
          if L8_2 then
            L8_2 = L7_2.skill
            L8_2.attack_from_buff = true
            L8_2 = L7_2.skill
            L9_2 = L8_2
            L8_2 = L8_2.take_effect_at
            L10_2 = L7_2.position
            L8_2(L9_2, L10_2)
            L8_2 = L7_2.skill
            L8_2.attack_from_buff = nil
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

L10_1 = pet
L10_1 = L10_1.skills
L10_1 = L10_1.PetGnom_atk
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.create_projectile
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_projectile = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = L1_1
  L11_1(L12_1, L13_1)
  L11_1 = pet
  L12_1 = {}
  L11_1.reflection_damage = L12_1
  L11_1 = pet
  L12_1 = override_method
  L13_1 = pet
  L13_1 = L13_1.do_delay_damage
  L14_1 = L9_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_delay_damage = L12_1
end
L11_1 = pet
L11_1 = L11_1.support_skills
L11_1 = L11_1.PetGnom_atk2
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = pet
L12_1 = L12_1.support_skills
L12_1 = L12_1.PetGnom_atk3
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
