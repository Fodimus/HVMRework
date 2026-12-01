local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 1023

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.aply_counter
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  A1_2.aply_counter = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.TitanPanda_atk
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = L4_2.aply_counter
  if not L6_2 then
    L6_2 = 0
  end
  if L5_2 <= L6_2 then
    L7_2 = L4_2.aply_counter
    L7_2 = L7_2 - L5_2
    L4_2.aply_counter = L7_2
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    return L7_2(L8_2, L9_2, L10_2)
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.is_reflection_damage
  if L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2.support_skills
  L2_2 = L2_2.TitanPanda_ult_support
  if L2_2 then
    L3_2 = L2_2.reflection_cast
    L4_2 = L2_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    if L3_2 < L4_2 then
      L3_2 = A0_2.damage_aoe
      if L3_2 then
        L3_2 = A0_2.damage_aoe
        L3_2 = L3_2.position
        if L3_2 then
          L3_2 = A0_2.damage_aoe
          L3_2 = L3_2.position
          L1_2.reflection_damage = L3_2
          L1_2.reflection_timer = 0.5
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.skill
  L4_2 = {}
  L4_2.projectile = A1_2
  L5_2 = {}
  L6_2 = A2_2.position
  L6_2 = L6_2[1]
  L7_2 = A2_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L3_2.damage_aoe = L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skill
  L3_2.damage_aoe = nil
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L6_2 = L3_1
      L7_2 = A1_2
      L6_2(L7_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = Engine
    L3_2 = L3_2.calc_distance_sq
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L5_2 = A1_2.target
    L5_2 = L5_2.position
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2 ^ 0.5
    L2_2._distance = L3_2
    L3_2 = override_method
    L4_2 = L2_2.hit
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.hit = L3_2
  end
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.support_skills
  L6_2 = L6_2.TitanPanda_ult_support
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = 1
  L8_2 = A1_2.damage_aoe
  if L8_2 then
    L8_2 = A1_2.damage_aoe
    L8_2 = L8_2.projectile
    L8_2 = L8_2.distance
    L9_2 = A1_2.damage_aoe
    L9_2 = L9_2.projectile
    L9_2 = L9_2._distance
    L8_2 = L8_2 / L9_2
    L7_2 = L7_2 + L8_2
    if 2 < L7_2 then
      L7_2 = 2
    end
  end
  L8_2 = L4_2 * L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_buffs
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_skill
  L2_2 = L2_2.affected_buffs
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.affected_buffs
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.remove_buff
    L5_2 = A1_2.affected_buffs
    L5_2 = L5_2[A2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.attack_skill = A1_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanPanda_ult
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanPanda_ult_support
  if L2_2 and L3_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L0_1
    L4_2 = L4_2[L5_2]
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[3]
    L7_2.time = L8_2
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2.MAGIC_RESISTANCE = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.buff_def = L5_2
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_timer
  if L3_2 then
    L3_2 = A1_2.reflection_timer
    L3_2 = L3_2 - A2_2
    A1_2.reflection_timer = L3_2
    L3_2 = A1_2.reflection_timer
    if L3_2 <= 0 then
      A1_2.reflection_timer = nil
      L3_2 = A1_2.reflection_damage
      if L3_2 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = A1_2.support_skills
          L3_2 = L3_2.TitanPanda_ult_support
          L4_2 = L3_2.reflection_cast
          L4_2 = L4_2 + 1
          L3_2.reflection_cast = L4_2
          L4_2 = A1_2.skills
          L4_2 = L4_2.TitanPanda_ult
          L4_2.is_reflection_damage = true
          L6_2 = L4_2
          L5_2 = L4_2.take_effect_at
          L7_2 = A1_2.reflection_damage
          L8_2 = A1_2
          L5_2(L6_2, L7_2, L8_2)
          L4_2.is_reflection_damage = nil
        end
      end
      A1_2.reflection_damage = nil
    end
  end
end

L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanPanda_atk
L14_1 = titan
L14_1 = L14_1.support_skills
L14_1 = L14_1.TitanPanda_atk_support
if L13_1 and L14_1 then
  L15_1 = override_method
  L16_1 = L13_1.take_effect_on
  L17_1 = L1_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanPanda_ult
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanPanda_ult_support
if L15_1 then
  L17_1 = override_method
  L18_1 = L15_1.take_effect_on
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L15_1.create_projectile
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.create_projectile = L17_1
  L17_1 = override_method
  L18_1 = L15_1.power
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.power = L17_1
  if L16_1 then
    L17_1 = {}
    L15_1.affected_buffs = L17_1
    L16_1.reflection_cast = 0
    L17_1 = override_method
    L18_1 = L15_1.create_buff
    L19_1 = L10_1
    L17_1 = L17_1(L18_1, L19_1)
    L15_1.create_buff = L17_1
    L18_1 = L15_1
    L17_1 = L15_1.register_additional_buff
    L19_1 = L0_1
    L17_1(L18_1, L19_1)
    L17_1 = titan
    L18_1 = override_method
    L19_1 = titan
    L19_1 = L19_1.reset
    L20_1 = L11_1
    L18_1 = L18_1(L19_1, L20_1)
    L17_1.reset = L18_1
    L17_1 = titan
    L18_1 = override_method
    L19_1 = titan
    L19_1 = L19_1.do_delay_damage
    L20_1 = L12_1
    L18_1 = L18_1(L19_1, L20_1)
    L17_1.do_delay_damage = L18_1
  end
end
