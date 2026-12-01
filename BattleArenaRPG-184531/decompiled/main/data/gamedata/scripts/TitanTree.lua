local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = "TitanTree_area"
L2_1 = "TitanTree#animation_TitanTree_area"

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = Engine
    L6_2 = L6_2.calc_distance_sq
    L7_2 = L5_2.position
    L8_2 = A1_2.position
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2 ^ 0.5
    L7_2 = A1_2.aoe
    if L6_2 > L7_2 then
      L7_2 = A1_2.affected_unit
      L7_2 = L7_2[L5_2]
      if L7_2 then
        L8_2 = L5_2
        L7_2 = L5_2.remove_buff
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L5_2]
        L7_2(L8_2, L9_2)
      end
    else
      L7_2 = L5_2.buff_effects
      L7_2 = L7_2.untargetable
      if not L7_2 then
        L7_2 = A1_2.execute_units
        L7_2 = L7_2[L5_2]
        if not L7_2 then
          L8_2 = A1_2
          L7_2 = A1_2.take_effect_on
          L9_2 = L5_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.area
  if L2_2 then
    L2_2 = A1_2.area
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.area
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
      L2_2 = A1_2.area
      L2_2 = L2_2.execute_units
      L3_2 = A1_2.unit
      L2_2[L3_2] = true
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.area
  if L2_2 then
    L2_2 = A1_2.area
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.area
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.area
  if L2_2 then
    L2_2 = A1_2.area
    L2_2 = L2_2.support_affected_unit
    if L2_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = A1_2.area
      L3_2 = L3_2.support_affected_unit
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.unit
    L5_2 = L5_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = A1_2.ally_buff_def
      L6_2 = A2_2
      L7_2 = A1_2.unit
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L4_2.area = A1_2
      L5_2 = override_method
      L6_2 = L4_2.on_added
      L7_2 = L4_1
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.on_added = L5_2
      L5_2 = override_method
      L6_2 = L4_2.on_removed
      L7_2 = L5_1
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.on_removed = L5_2
      L6_2 = A2_2
      L5_2 = A2_2.add_buff
      L7_2 = L4_2
      L8_2 = A1_2.unit
      L5_2(L6_2, L7_2, L8_2)
    else
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = A1_2.enemy_buff_def
      L6_2 = A2_2
      L7_2 = A1_2.unit
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L4_2.area = A1_2
      L5_2 = override_method
      L6_2 = L4_2.on_added
      L7_2 = L4_1
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.on_added = L5_2
      L5_2 = override_method
      L6_2 = L4_2.on_removed
      L7_2 = L5_1
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.on_removed = L5_2
      L6_2 = A2_2
      L5_2 = A2_2.add_buff
      L7_2 = L4_2
      L8_2 = A1_2.unit
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = A1_2.ult_support
      if L5_2 then
        L5_2 = A2_2.attribs
        L5_2 = L5_2.PHYSICAL_DAMAGE
        if not L5_2 then
          L5_2 = 0
        end
        L6_2 = A1_2.ult_support
        L5_2 = L5_2 * L6_2
        L6_2 = A2_2.attribs
        L6_2 = L6_2.MAGIC_STRENGTH
        if not L6_2 then
          L6_2 = 0
        end
        L7_2 = A1_2.ult_support
        L6_2 = L6_2 * L7_2
        if L5_2 < 0 then
          L5_2 = 0
        end
        if L6_2 < 0 then
          L6_2 = 0
        end
        L7_2 = common
        L7_2 = L7_2.wraptable
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L8_2 = L8_2[1017]
        L9_2 = {}
        L10_2 = -L5_2
        L9_2.PHYSICAL_DAMAGE = L10_2
        L10_2 = -L6_2
        L9_2.MAGIC_STRENGTH = L10_2
        L10_2 = A1_2.area_time
        L9_2.time = L10_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A2_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L6_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L10_2 = L10_2[1016]
        L11_2 = A2_2
        L12_2 = A1_2.unit
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = A1_2.area_time
        L9_2.time = L10_2
        L9_2.area = A1_2
        L10_2 = override_method
        L11_2 = L9_2.on_added
        L12_2 = L6_1
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.on_added = L10_2
        L11_2 = A2_2
        L10_2 = A2_2.add_buff
        L12_2 = L9_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = A1_2.support_affected_unit
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2 = L2_2(L3_2)
      if L2_2 then
        return
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = common
  L3_2 = L3_2.copy
  L4_2 = L2_2.position
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.time
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = {}
  L7_2.shield_value = 0
  L7_2.shield_type = nil
  L7_2.effect_name = "shader_green"
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.shader_green
  L7_2.effect = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A1_2.buff_def
  L8_2 = {}
  L8_2.HEALTH_SUPPLY = 0
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.camp
  L8_2 = L8_2.both
  L7_2.affected_camp = L8_2
  L7_2.position = L3_2
  L8_2 = L2_1
  L7_2.effect = L8_2
  L7_2.time = L4_2
  L7_2.interval = 0.1
  L7_2.z = -1
  L8_2 = L2_2.direction
  if L8_2 == -1 then
    L7_2.reflection = true
  else
    L7_2.reflection = false
  end
  L8_2 = {}
  L8_2.area_time = L4_2
  L8_2.caster = L2_2
  L9_2 = L2_2.direction
  L8_2.direction = L9_2
  L9_2 = A1_2.def
  L9_2 = L9_2.aoe_radius
  L8_2.aoe = L9_2
  L8_2.enemy_buff_def = L5_2
  L8_2.ally_buff_def = L6_2
  L9_2 = {}
  L8_2.affected_unit = L9_2
  L9_2 = {}
  L8_2.execute_units = L9_2
  L9_2 = A1_2.unit
  L9_2 = L9_2.support_skills
  L9_2 = L9_2.TitanTree_ult_support
  if L9_2 then
    L10_2 = L9_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L10_2 = L10_2 * 0.01
    L8_2.ult_support = L10_2
    L10_2 = {}
    L8_2.support_affected_unit = L10_2
  end
  L10_2 = L0_1.create
  L11_2 = L2_2
  L12_2 = L7_2
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_at
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_at = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L7_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L8_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = L2_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 * 0.01
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L6_2 = L5_2
  L5_2 = L5_2.rand
  L5_2 = L5_2(L6_2)
  if L4_2 >= L5_2 then
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    return L6_2(L7_2, L8_2, L9_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = 0
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.TitanTree_ult
  if not L3_2 then
    return L2_2
  end
  L4_2 = L3_2.buff_def
  L4_2 = L4_2.time
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L5_2 = L5_2 * 0.01
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L6_2 = L6_2.MAGIC_STRENGTH
  L7_2 = A1_2.unit
  L7_2 = L7_2.attribs
  L7_2 = L7_2.PHYSICAL_DAMAGE
  L2_2 = L6_2 + L7_2
  L6_2 = L2_2 * L5_2
  L2_2 = L6_2 * L4_2
  L6_2 = 100
  L7_2 = 10 * L4_2
  L7_2 = L7_2 - 1
  L7_2 = L7_2 * 0.04
  L7_2 = 1 + L7_2
  L8_2 = A1_2.level
  L8_2 = L8_2 * L6_2
  L8_2 = L8_2 * L7_2
  L2_2 = L2_2 + L8_2
  L10_2 = L3_2
  L9_2 = L3_2.calc_aoe_multiplier
  L9_2 = L9_2(L10_2)
  L10_2 = 0.2
  L11_2 = L3_2.gs_cd
  if L11_2 then
    L12_2 = L3_2
    L11_2 = L3_2.calc_skill_portion
    L11_2 = L11_2(L12_2)
    L10_2 = L11_2
  end
  L11_2 = L2_2 * L9_2
  L2_2 = L11_2 * L10_2
  return L2_2
end

L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanTree_ult
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1[L1_1]
  L13_1(L14_1, L15_1)
end
L13_1 = titan
L13_1 = L13_1.support_skills
L13_1 = L13_1.TitanTree_atk_support
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = titan
L14_1 = L14_1.support_skills
L14_1 = L14_1.TitanTree_ult_support
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = 1016
  L15_1(L16_1, L17_1)
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = 1017
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.calc_support_gs
  L17_1 = L11_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_support_gs = L15_1
end
