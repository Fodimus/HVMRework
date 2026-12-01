local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.skill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buff"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.pet_projectile"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.engine"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = nil
  L5_2 = A3_2.skill_level
  L6_2 = type
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  if L6_2 == "number" then
    L6_2 = assert
    L7_2 = L2_1.skills
    L7_2 = L7_2.by_id
    L7_2 = L7_2[A1_2]
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2
  else
    L4_2 = A1_2
  end
  A0_2.group_def = A2_2
  A0_2.level = L5_2
  L6_2 = {}
  A0_2.phase_list = L6_2
  A0_2.current_phase_elapsed = 0
  A0_2.paused = false
  A0_2.attack_counter = 0
  L7_2 = A0_2
  L6_2 = A0_2.init_target_selectors
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.init_target_special_selectors
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = L4_2.buff
  L9_2 = L0_1.copy_list
  L10_2 = L4_2.script_args
  L9_2 = L9_2(L10_2)
  L6_2.script_args = L9_2
  L9_2 = ipairs
  L10_2 = A2_2.growths
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.field
    if L14_2 then
      L15_2 = L5_2 - 1
      L16_2 = L13_2.value
      L15_2 = L15_2 * L16_2
      L16_2 = L4_2[L14_2]
      if L16_2 then
        L16_2 = L4_2[L14_2]
        L16_2 = L16_2 + L15_2
        L6_2[L14_2] = L16_2
      else
        if L8_2 then
          L16_2 = L8_2[L14_2]
          if L16_2 then
            L16_2 = L8_2[L14_2]
            L16_2 = L16_2 + L15_2
            L7_2[L14_2] = L16_2
        end
        else
          L16_2 = string
          L16_2 = L16_2.match
          L17_2 = L14_2
          L18_2 = "script_arg(%d)"
          L16_2 = L16_2(L17_2, L18_2)
          if L16_2 then
            L17_2 = L6_2.script_args
            L18_2 = tonumber
            L19_2 = L16_2
            L18_2 = L18_2(L19_2)
            L19_2 = L4_2.script_args
            L20_2 = tonumber
            L21_2 = L16_2
            L20_2 = L20_2(L21_2)
            L19_2 = L19_2[L20_2]
            L19_2 = L19_2 + L15_2
            L17_2[L18_2] = L19_2
          end
        end
      end
    end
  end
  L9_2 = setmetatable
  L10_2 = L6_2
  L11_2 = {}
  L11_2.__index = L4_2
  L9_2(L10_2, L11_2)
  A0_2.def = L6_2
  if L8_2 then
    L9_2 = setmetatable
    L10_2 = L7_2
    L11_2 = {}
    L11_2.__index = L8_2
    L9_2(L10_2, L11_2)
    A0_2.buff_def = L7_2
  end
  L9_2 = A0_2.def
  L9_2 = L9_2.max_range
  A0_2.max_range = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.min_range
  A0_2.min_range = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.name
  A0_2.name = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.init_cd
  A0_2.cd_remaining = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.set_aoe_shape_function
  L9_2(L10_2)
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = L1_2.cost_mp_select
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.stars
    L4_2 = L2_2[L3_2]
    if not L4_2 then
      L4_2 = #L2_2
      L4_2 = L2_2[L4_2]
    end
    return L4_2
  end
  L3_2 = L1_2.cost_mp
  return L3_2
end

L7_1.get_cost_mp = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.start
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.unit
  L4_2 = L3_2.delegate
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_pet
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.show_skill
      L6_2 = A0_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
    end
  end
end

L7_1.start = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = 0
  L3_2 = A0_2.unit
  if L3_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.attribs
    L4_2 = L1_2.plus_attr
    L3_2 = L3_2[L4_2]
    L2_2 = L3_2 or L2_2
    if not L3_2 then
      L2_2 = 0
    end
  end
  L3_2 = L1_2.plus_mul
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2 * L3_2
  return L4_2
end

L7_1.calc_add_value = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.def
  L4_2 = L3_2.base_value
  if not L4_2 then
    L4_2 = 0
  end
  L6_2 = A0_2
  L5_2 = A0_2.calc_add_value
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 + L5_2
  L6_2 = L4_2
  L7_2 = 1
  return L6_2, L7_2
end

L7_1.power = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L5_1.attrib_names
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2[L8_2]
    if L9_2 and L9_2 ~= 0 then
      L10_2 = L9_2 + A2_2
      L3_2[L8_2] = L10_2
    end
  end
  L4_2 = A1_2.shield_value
  if L4_2 then
    L4_2 = A1_2.shield_value
    if 0 < L4_2 then
      L4_2 = A1_2.shield_value
      L4_2 = L4_2 + A2_2
      L3_2.shield_value = L4_2
    end
  end
  return L3_2
end

L7_1.get_buff_params = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.calc_add_value
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_buff_params
  L5_2 = A0_2.buff_def
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L0_1.wraptable
  L5_2 = A0_2.buff_def
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1
  L6_2 = L4_2
  L7_2 = A1_2
  L8_2 = A0_2.unit
  return L5_2(L6_2, L7_2, L8_2)
end

L7_1.create_buff = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.error
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "[interrupt] used for pet skill "
  L4_2 = A0_2.name
  L1_2(L2_2, L3_2, L4_2)
end

L7_1.interrupt = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.unit
  L2_2 = L2_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.gs_cd
    if not L6_2 then
      L8_2 = L5_2
      L7_2 = L5_2.get_cost_mp
      L7_2 = L7_2(L8_2)
      L5_2.gs_cd = L7_2
    end
  end
  L1_2 = A0_2.gs_cd
  L1_2 = 1 / L1_2
  if L1_2 < 0.1 then
    L1_2 = 0.1
  end
  L2_2 = L1_2 - 0.1
  L2_2 = L2_2 * 0.2
  L2_2 = 0.2 + L2_2
  return L2_2
end

L7_1.calc_skill_portion = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.take_effect_on
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L7_1.base_take_effect_on = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.base_take_effect_on
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = A0_2.unit
    L5_2 = ipairs
    L6_2 = L4_2.support_skill_list
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L9_2
      L10_2 = L9_2.take_effect_on
      L12_2 = A1_2
      L13_2 = A2_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  return L3_2
end

L7_1.take_effect_on = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L7_1.create_projectile = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.next_event
  if L2_2 ~= nil then
    L3_2 = L2_2.type
    if L3_2 == "attack" then
      goto lbl_12
    end
  end
  L3_2 = {}
  L3_2.x = 0
  L3_2.y = 75
  L2_2 = L3_2
  ::lbl_12::
  L3_2 = L1_2.skelet_scale
  L4_2 = {}
  L5_2 = L2_2.x
  L5_2 = L5_2 * L3_2
  L6_2 = L2_2.y
  L6_2 = L6_2 * L3_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L6_2 = L1_2
  L5_2 = L1_2.get_runtime_scale
  L5_2, L6_2 = L5_2(L6_2)
  L8_2 = L1_2
  L7_2 = L1_2.get_unit_scale
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = L1_2.position
  L9_2 = L9_2[1]
  L10_2 = L4_2[1]
  L10_2 = L10_2 * L5_2
  L10_2 = L10_2 * L7_2
  L9_2 = L9_2 + L10_2
  L10_2 = L1_2.position
  L10_2 = L10_2[2]
  L11_2 = L4_2[2]
  L11_2 = L11_2 * L5_2
  L11_2 = L11_2 * L7_2
  L10_2 = L10_2 + L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L4_2[2]
  L9_2 = L9_2 * L6_2
  L9_2 = L9_2 * L7_2
  L10_2 = L8_2
  L11_2 = L9_2
  return L10_2, L11_2
end

L7_1.get_launch_point = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.base_value
  if not L4_2 then
    L4_2 = 0
  end
  if A3_2 then
    L5_2 = A3_2.attribs
    L6_2 = A0_2.plus_attr
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = A0_2.plus_mul
    if not L6_2 then
      L6_2 = 0
    end
    L7_2 = L5_2 * L6_2
    L4_2 = L4_2 + L7_2
  end
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A1_2.growths
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.field
    if L11_2 == "base_value" then
      L11_2 = L10_2.value
      L5_2 = L5_2 + L11_2
    end
  end
  L6_2 = A2_2 - 1
  L6_2 = L6_2 * L5_2
  L6_2 = L4_2 + L6_2
  return L6_2
end

L7_1.get_pasv_skill_value = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  L2_2 = L2_1.pet_skills_levelups
  L2_2 = L2_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.add_gs
  if not L3_2 then
    L3_2 = 0
  end
  L1_2 = L1_2 + L3_2
  return L1_2
end

L7_1.calc_gs = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  L2_2 = L2_1.pet_skills_levelups
  L2_2 = L2_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.add_gs
  if not L3_2 then
    L3_2 = 0
  end
  L1_2 = L1_2 + L3_2
  return L1_2
end

L7_1.calc_passive_gs = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L7_1.select_force_target = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2.unit
  L4_2 = L3_2.position
  L5_2 = L3_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = nil
  if A1_2 then
    L7_2 = math
    L7_2 = L7_2.huge
    L7_2 = -L7_2
    L8_2 = nil
    L9_2 = L3_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L12_2 = A0_2
    L11_2 = A0_2.target_camp
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = L12_2.buff_effects
      L13_2 = L13_2.untargetable
      if L13_2 then
      elseif L5_2 and L12_2 == L3_2 then
      else
        L13_2 = L6_1.calc_distance_linear
        L14_2 = L12_2.position
        L15_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = true
        L15_2 = A0_2.manual_position
        if L15_2 then
          L15_2 = L6_1.vec_sub
          L16_2 = L12_2.position
          L17_2 = A0_2.manual_position
          L15_2 = L15_2(L16_2, L17_2)
          L17_2 = A0_2
          L16_2 = A0_2.test_point_in_target_circle
          L18_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2)
          L14_2 = L16_2
        end
        L15_2 = A0_2.min_range
        if L13_2 >= L15_2 then
          L15_2 = A0_2.max_range
          if L13_2 <= L15_2 and L14_2 then
            L15_2 = A1_2
            L16_2 = L12_2
            L15_2 = L15_2(L16_2)
            if L7_2 < L15_2 then
              L7_2 = L15_2
              L8_2 = L12_2
            end
          end
        end
      end
    end
    L6_2 = L8_2
  elseif A2_2 then
    L7_2 = nil
    L8_2 = L3_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A0_2
    L10_2 = A0_2.target_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      elseif L5_2 and L11_2 == L3_2 then
      else
        L12_2 = L6_1.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = L4_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = true
        L14_2 = A0_2.manual_position
        if L14_2 then
          L14_2 = L6_1.vec_sub
          L15_2 = L11_2.position
          L16_2 = A0_2.manual_position
          L14_2 = L14_2(L15_2, L16_2)
          L16_2 = A0_2
          L15_2 = A0_2.test_point_in_target_circle
          L17_2 = L14_2
          L15_2 = L15_2(L16_2, L17_2)
          L13_2 = L15_2
        end
        L14_2 = A0_2.min_range
        if L12_2 >= L14_2 then
          L14_2 = A0_2.max_range
          if L12_2 <= L14_2 and L13_2 then
            L14_2 = A2_2
            L15_2 = L11_2
            L14_2 = L14_2(L15_2)
            if L14_2 then
              L7_2 = L11_2
            end
          end
        end
      end
    end
    L6_2 = L7_2
  end
  return L6_2
end

L7_1.select_special_target = L8_1
return L7_1
