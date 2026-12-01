-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../../decompiled/disassembly/main/data/scripts/model/battle/skill.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.projectile"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.chain"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.buff"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = nil
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "number" then
    L5_2 = assert
    L6_2 = L2_1.skills
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A1_2]
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L4_2 = A1_2
  end
  A0_2.group_def = A2_2
  A0_2.level = A3_2
  L5_2 = {}
  A0_2.phase_list = L5_2
  A0_2.current_phase_elapsed = 0
  A0_2.paused = false
  A0_2.attack_counter = 0
  L6_2 = A0_2
  L5_2 = A0_2.init_target_selectors
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.init_target_special_selectors
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = L4_2.buff
  L8_2 = L0_1.copy_list
  L9_2 = L4_2.script_args
  L8_2 = L8_2(L9_2)
  L5_2.script_args = L8_2
  L8_2 = ipairs
  L9_2 = A2_2.growths
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.field
    if L13_2 then
      L14_2 = A3_2 - 1
      L15_2 = L12_2.value
      L14_2 = L14_2 * L15_2
      L15_2 = L4_2[L13_2]
      if L15_2 then
        L15_2 = L4_2[L13_2]
        L15_2 = L15_2 + L14_2
        L5_2[L13_2] = L15_2
      else
        if L7_2 then
          L15_2 = L7_2[L13_2]
          if L15_2 then
            L15_2 = L7_2[L13_2]
            L15_2 = L15_2 + L14_2
            L6_2[L13_2] = L15_2
        end
        else
          L15_2 = string
          L15_2 = L15_2.match
          L16_2 = L13_2
          L17_2 = "script_arg(%d)"
          L15_2 = L15_2(L16_2, L17_2)
          if L15_2 then
            L16_2 = L5_2.script_args
            L17_2 = tonumber
            L18_2 = L15_2
            L17_2 = L17_2(L18_2)
            L18_2 = L4_2.script_args
            L19_2 = tonumber
            L20_2 = L15_2
            L19_2 = L19_2(L20_2)
            L18_2 = L18_2[L19_2]
            L18_2 = L18_2 + L14_2
            L16_2[L17_2] = L18_2
          end
        end
      end
    end
  end
  L8_2 = setmetatable
  L9_2 = L5_2
  L10_2 = {}
  L10_2.__index = L4_2
  L8_2(L9_2, L10_2)
  A0_2.def = L5_2
  if L7_2 then
    L8_2 = setmetatable
    L9_2 = L6_2
    L10_2 = {}
    L10_2.__index = L7_2
    L8_2(L9_2, L10_2)
    A0_2.buff_def = L6_2
  end
  L8_2 = A0_2.def
  L8_2 = L8_2.target_select_type
  L9_2 = L3_1.skill_target_select_type
  L9_2 = L9_2.aoe_area
  if L8_2 == L9_2 then
    L8_2 = A0_2.def
    L8_2 = L8_2.target_select_radius
    if L8_2 then
      L8_2 = A0_2.def
      L8_2 = L8_2.target_select_radius
      if L8_2 ~= 0 then
        goto lbl_111
      end
    end
    L8_2 = A0_2.def
    L9_2 = A0_2.def
    L9_2 = L9_2.aoe_radius
    L8_2.target_select_radius = L9_2
  end
  ::lbl_111::
  L8_2 = A0_2.def
  L8_2 = L8_2.name
  A0_2.name = L8_2
  L8_2 = A0_2.def
  L8_2 = L8_2.max_range
  A0_2.max_range = L8_2
  L8_2 = A0_2.def
  L8_2 = L8_2.min_range
  A0_2.min_range = L8_2
  L8_2 = A0_2.def
  L8_2 = L8_2.init_cd
  if not L8_2 then
    L8_2 = 0
  end
  A0_2.cd_remaining = L8_2
  A0_2.need_effect_reflection = false
  L9_2 = A0_2
  L8_2 = A0_2.set_aoe_shape_function
  L8_2(L9_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.buffs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.effect
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.register_additional_effect
      L5_2 = L2_2.effect
      L3_2(L4_2, L5_2)
    end
  end
end

L7_1.register_additional_buff = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.additional_effects
  if not L2_2 then
    L2_2 = {}
    L3_2 = A1_2
    L2_2[1] = L3_2
    A0_2.additional_effects = L2_2
  else
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.additional_effects
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.register_additional_effect = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.base_value
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2.growths
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.field
    if L10_2 == "base_value" then
      L10_2 = L9_2.value
      L4_2 = L4_2 + L10_2
    end
  end
  L5_2 = L0_1.str_round
  L6_2 = A2_2 - 1
  L6_2 = L6_2 * L4_2
  L6_2 = L3_2 + L6_2
  return L5_2(L6_2)
end

L7_1.get_pasv_skill_value = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.def
  L2_2 = L2_2.target_select_radius
  if L2_2 and 0 < L2_2 then
    L3_2 = A1_2[1]
    L4_2 = A1_2[1]
    L3_2 = L3_2 * L4_2
    L4_2 = A1_2[2]
    L5_2 = A1_2[2]
    L4_2 = L4_2 * L5_2
    L3_2 = L3_2 + L4_2
    L4_2 = L2_2 * L2_2
    L3_2 = L3_2 <= L4_2
    return L3_2
  else
    L3_2 = false
    return L3_2
  end
end

L7_1.test_point_in_target_circle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.def
  L1_2 = L1_2.aoe_form
  if L1_2 ~= "" then
    L1_2 = A0_2.def
    L1_2 = L1_2.aoe_radius
    if not L1_2 then
      L1_2 = 0
    end
    if 0 < L1_2 then
      L1_2 = {}
      
      function L2_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3[1]
        L3_3 = A0_3[1]
        L2_3 = L2_3 * L3_3
        L3_3 = A0_3[2]
        L4_3 = A0_3[2]
        L3_3 = L3_3 * L4_3
        L2_3 = L2_3 + L3_3
        L3_3 = A1_3 * A1_3
        L2_3 = L2_3 <= L3_3
        return L2_3
      end
      
      L1_2.circle = L2_2
      
      function L2_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3[1]
        L2_3 = 0 <= L2_3
        return L2_3
      end
      
      L1_2.halfcircle = L2_2
      L2_2 = "return shape_functions:"
      L3_2 = A0_2.def
      L3_2 = L3_2.aoe_form
      L4_2 = "("
      L5_2 = A0_2.def
      L5_2 = L5_2.aoe_radius
      L6_2 = ")"
      L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
      L3_2 = {}
      L3_2.shape_functions = L1_2
      L4_2 = assert
      L5_2 = load
      L6_2 = L2_2
      L7_2 = "aoe_shape_"
      L8_2 = tostring
      L9_2 = A0_2.def
      L9_2 = L9_2.id
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 .. L8_2
      L8_2 = "t"
      L9_2 = L3_2
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L5_2 = assert
      L6_2 = load
      L7_2 = L2_2
      L8_2 = "aoe_shape_"
      L9_2 = tostring
      L10_2 = A0_2.def
      L10_2 = L10_2.id
      L9_2 = L9_2(L10_2)
      L8_2 = L8_2 .. L9_2
      L9_2 = "t"
      L10_2 = L3_2
      L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      
      function L6_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        if A1_3 then
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.test_point_in_target_circle
          L4_3 = A0_3
          return L2_3(L3_3, L4_3)
        else
          L2_3 = A0_3[1]
          L1_2[1] = L2_3
          L2_3 = A0_3[2]
          L1_2[2] = L2_3
          L2_3 = L5_2
          return L2_3()
        end
      end
      
      A0_2.test_point_in_shape = L6_2
  end
  else
    function L1_2(A0_3)
      local L1_3
      
      L1_3 = false
      return L1_3
    end
    
    A0_2.test_point_in_shape = L1_2
  end
end

L7_1.set_aoe_shape_function = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.paused = true
end

L7_1.pause = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.paused = false
end

L7_1.resume = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.random
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.battle
    L1_3 = L1_3.rand
    L2_3 = L1_3
    L1_3 = L1_3.rand
    return L1_3(L2_3)
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.weakest
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.hp
    L1_3 = -L1_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.HP
    L1_3 = L1_3 / L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.strongest
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.hp
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.nearest
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_1.calc_distance_sq
    L2_3 = A0_3.position
    L3_3 = A0_2.unit
    L3_3 = L3_3.position
    L1_3 = L1_3(L2_3, L3_3)
    L1_3 = -L1_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.farthest
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_1.calc_distance_sq
    L2_3 = A0_3.position
    L3_3 = A0_2.unit
    L3_3 = L3_3.position
    return L1_3(L2_3, L3_3)
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.maxint
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.attribs
    L1_3 = L1_3.INTELLIGENCE
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.maxphysdmg
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.attribs
    L1_3 = L1_3.PHYSICAL_DAMAGE
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.maxmstr
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.attribs
    L1_3 = L1_3.MAGIC_STRENGTH
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.minmagicresisit
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.attribs
    L1_3 = L1_3.MAGIC_RESISTANCE
    L1_3 = -L1_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.maxmp
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.mp
    L1_3 = L1_3 % 1000
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.minhp
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.hp
    L1_3 = -L1_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  A0_2.target_selectors = L1_2
end

L7_1.init_target_selectors = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.rtank
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.role
    L2_3 = L3_1.unit_role
    L2_3 = L2_3.tank
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.rsupport
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.role
    L2_3 = L3_1.unit_role
    L2_3 = L2_3.support
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.rdoctor
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.role
    L2_3 = L3_1.unit_role
    L2_3 = L2_3.doctor
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.rkiller
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.role
    L2_3 = L3_1.unit_role
    L2_3 = L2_3.killer
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.t_unholy
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L0_1.is_element_in_table
    L2_3 = A0_3.def
    L2_3 = L2_3.tags
    L3_3 = "unholy"
    return L1_3(L2_3, L3_3)
  end
  
  L1_2[L2_2] = L3_2
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.ut_hero
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.unit_type
    L2_3 = L3_1.unit_type
    L2_3 = L2_3.hero
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L1_2[L2_2] = L3_2
  A0_2.target_special_selectors = L1_2
end

L7_1.init_target_special_selectors = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.casting = false
  A0_2.target = nil
  A0_2.current_phase = nil
  A0_2.current_phase_elapsed = 0
  A0_2.next_event_idx = 0
  A0_2.next_event = nil
  A0_2.attack_counter = 0
end

L7_1.reset = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  A0_2.phase_list = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = A0_2.unit
    L2_2 = L2_2.def
    L2_2 = L2_2.skelet
  end
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.actions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L8_2.action_name = L7_2
    L9_2 = L2_1
    L10_2 = L9_2
    L9_2 = L9_2.get_animations_info
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2.anim
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L10_2 = L9_2.duration
      L8_2.duration = L10_2
      L10_2 = {}
      L11_2 = ipairs
      L12_2 = L9_2.events
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = {}
        L17_2 = L15_2.time
        L16_2.time = L17_2
        L16_2.type = "attack"
        L17_2 = L15_2.x
        L16_2.x = L17_2
        L17_2 = L15_2.y
        L16_2.y = L17_2
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L10_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
      L8_2.event_list = L10_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.phase_list
      L13_2 = L8_2
      L11_2(L12_2, L13_2)
    else
      L10_2 = log
      L10_2 = L10_2.debug
      L11_2 = "not found animation info for "
      L12_2 = L2_2
      L13_2 = "#"
      L14_2 = L7_2
      L15_2 = " for skill "
      L16_2 = A0_2.def
      L16_2 = L16_2.id
      L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      L10_2(L11_2)
    end
  end
end

L7_1.build_phase_list = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.unit = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.build_phase_list
  L4_2 = A1_2.def
  L4_2 = L4_2.skelet
  L2_2(L3_2, L4_2)
end

L7_1.attach = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.cost_mp
  return L1_2
end

L7_1.get_cost_mp = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.casting = true
  A0_2.target = A1_2
  if A2_2 then
    A0_2.manual_position = A2_2
    A0_2.manual_target = A1_2
    L3_2 = A0_2.unit
    L4_2 = L3_2.direction
    A0_2.start_dir = L4_2
    L4_2 = A0_2.manual_position
    L4_2 = L4_2[1]
    L5_2 = L3_2.position
    L5_2 = L5_2[1]
    L4_2 = L4_2 - L5_2
    L5_2 = L3_2.direction
    L5_2 = L5_2 * L4_2
    if L5_2 < 0 then
      L5_2 = L3_2.direction
      L5_2 = L5_2 * -1
      L3_2.direction = L5_2
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.select_target
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.cd
  A0_2.cd_remaining = L3_2
  L3_2 = A0_2.unit
  L4_2 = A0_2.def
  L4_2 = L4_2.global_cd
  L3_2.global_cd = L4_2
  A0_2.attack_counter = 0
  L3_2 = 1
  L4_2 = A0_2.phase_list
  L4_2 = L4_2[2]
  if L4_2 then
    L4_2 = A0_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.rand
    L6_2 = L4_2
    L5_2 = L4_2.random
    L7_2 = 1
    L8_2 = A0_2.phase_list
    L8_2 = #L8_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2 = L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_phase
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2.paused = false
  A0_2.cast_bonus_atk = nil
  L4_2 = A0_2.def
  L5_2 = A0_2.unit
  L6_2 = L4_2.global_cd
  L5_2.global_cd = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.set_mp
  L8_2 = L5_2.mp
  L10_2 = A0_2
  L9_2 = A0_2.get_cost_mp
  L9_2 = L9_2(L10_2)
  L10_2 = L5_2.attribs
  L10_2 = L10_2.REDUCE_ENERGY_CONSUMPTION
  L10_2 = L10_2 / 100
  L10_2 = 1 - L10_2
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 - L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_2.launch_effect
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.add_effect
    L8_2 = {}
    L9_2 = L4_2.launch_effect
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L5_2.delegate
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_hero
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_titan
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        goto lbl_95
      end
    end
    L6_2 = L5_2.basic_skill
    if A0_2 ~= L6_2 then
      L6_2 = L5_2.delegate
      L7_2 = L6_2
      L6_2 = L6_2.show_skill
      L8_2 = A0_2.def
      L8_2 = L8_2.id
      L6_2(L7_2, L8_2)
    end
  end
  ::lbl_95::
end

L7_1.start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.phase_list
  L2_2 = L2_2[A1_2]
  if L2_2 then
    A0_2.current_phase = L2_2
    A0_2.current_phase_elapsed = 0
    A0_2.next_event_idx = 1
    L3_2 = L2_2.event_list
    L3_2 = L3_2[1]
    A0_2.next_event = L3_2
    L3_2 = A0_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.set_action
    L5_2 = L2_2.action_name
    L6_2 = false
    L7_2 = true
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end

L7_1.start_phase = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L5_2 = A0_2
  L4_2 = A0_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.buff_effects
    L6_2 = L6_2.untargetable
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_force_target
      L8_2 = A0_2.unit
      L8_2 = L8_2.position
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L1_2 = L5_2
      end
    end
  end
  A0_2.target = L1_2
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
        L14_2 = L12_2
        L13_2 = L12_2.is_force_target
        L15_2 = L3_2.position
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L8_2 = L12_2
          break
        else
          L13_2 = L1_1.calc_distance_linear
          L14_2 = L12_2.position
          L15_2 = L4_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = true
          L15_2 = A0_2.manual_position
          if L15_2 then
            L15_2 = L1_1.vec_sub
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
        L13_2 = L11_2
        L12_2 = L11_2.is_force_target
        L14_2 = L3_2.position
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L7_2 = L11_2
          break
        else
          L12_2 = L1_1.calc_distance_linear
          L13_2 = L11_2.position
          L14_2 = L4_2
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = true
          L14_2 = A0_2.manual_position
          if L14_2 then
            L14_2 = L1_1.vec_sub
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
    end
    L6_2 = L7_2
  end
  return L6_2
end

L7_1.select_special_target = L8_1

function L8_1(A0_2, A1_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f18, listing line 1953, source lines 421-471.
  error("Unrecovered function: select_target", 2)
end

L7_1.select_target = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.casting
  if L3_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.current_skill
    if A0_2 == L3_2 then
      L3_2 = A0_2.unit
      L3_2 = L3_2.animation_speed
      if not L3_2 then
        L3_2 = 1
      end
      L4_2 = A0_2.current_phase_elapsed
      L5_2 = A1_2 * L3_2
      L4_2 = L4_2 + L5_2
      A0_2.current_phase_elapsed = L4_2
      L5_2 = A0_2.next_event
      while L5_2 do
        L6_2 = L5_2.time
        if not (L4_2 > L6_2) then
          break
        end
        L6_2 = L5_2.type
        if L6_2 == "attack" then
          L6_2 = A0_2.unit
          L6_2 = L6_2.delegate
          if L6_2 then
            L6_2 = A0_2.unit
            L6_2 = L6_2.delegate
            L7_2 = L6_2
            L6_2 = L6_2.set_action_elapsed
            L8_2 = A0_2.current_phase_elapsed
            L6_2(L7_2, L8_2)
          end
          L7_2 = A0_2
          L6_2 = A0_2.on_attack_frame
          L6_2(L7_2)
        end
        L6_2 = A0_2.next_event_idx
        L6_2 = L6_2 + 1
        L7_2 = A0_2.current_phase
        L7_2 = L7_2.event_list
        L5_2 = L7_2[L6_2]
        A0_2.next_event_idx = L6_2
        A0_2.next_event = L5_2
      end
  end
  else
    L3_2 = A0_2.cd_remaining
    L3_2 = L3_2 - A2_2
    A0_2.cd_remaining = L3_2
  end
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.current_phase
  L2_2 = L2_2.event_list
  L2_2 = L2_2[A1_2]
  L3_2 = A1_2 + 1
  A0_2.next_event_idx = L3_2
  L3_2 = A0_2.current_phase
  L3_2 = L3_2.event_list
  L4_2 = A1_2 + 1
  L3_2 = L3_2[L4_2]
  A0_2.next_event = L3_2
  L3_2 = L2_2.time
  A0_2.current_phase_elapsed = L3_2
  L3_2 = A0_2.unit
  L4_2 = A0_2.current_phase_elapsed
  L3_2.action_elapsed = L4_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.set_action_elapsed
    L5_2 = A0_2.current_phase_elapsed
    L3_2(L4_2, L5_2)
  end
end

L7_1.goto_event_idx = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.optional_type
  if not L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.target_type
  end
  L2_2 = L3_1.skill_target_type
  L2_2 = L2_2.random
  if L1_2 ~= L2_2 then
    L2_2 = A0_2.target
    if L2_2 ~= nil then
      L2_2 = A0_2.target
      L3_2 = L2_2
      L2_2 = L2_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_21
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.select_target
  L4_2 = nil
  L2_2(L3_2, L4_2)
  ::lbl_21::
  L2_2 = A0_2.target
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.can_cast_with_no_target
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2.unit
      if L2_2 then
        L2_2 = A0_2.current_phase
        if L2_2 then
          L2_2 = A0_2.current_phase
          L2_2 = L2_2.action_name
          if L2_2 == "ult" then
            L2_2 = A0_2.unit
            L3_2 = L2_2
            L2_2 = L2_2.search_target
            L2_2 = L2_2(L3_2)
            A0_2.target = L2_2
            L2_2 = A0_2.target
            if not L2_2 then
              L2_2 = false
              return L2_2
            end
            L3_2 = A0_2
            L2_2 = A0_2.select_target
            L4_2 = A0_2.target
            L2_2(L3_2, L4_2)
        end
      end
      else
        return
      end
    end
  end
  L2_2 = A0_2.target
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.can_cast_with_no_target
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L7_1.on_attack_frame_select_target = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L7_1.create_projectile = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L5_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L7_1.create_chain = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1
  L3_2 = A0_2.buff_def
  L4_2 = A1_2
  L5_2 = A0_2.unit
  return L2_2(L3_2, L4_2, L5_2)
end

L7_1.create_buff = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.def
  L1_2 = L1_2.track_type
  L2_2 = L3_1.skill_track_type
  L2_2 = L2_2.projectile
  if L1_2 == L2_2 then
    L2_2 = A0_2.target
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.tile_min_gap
      if L2_2 then
        L2_2 = A0_2.def
        L2_2 = L2_2.tile_min_gap
        if 0 < L2_2 then
          L2_2 = L1_1.vec_sub
          L3_2 = A0_2.target
          L3_2 = L3_2.position
          L4_2 = A0_2.unit
          L4_2 = L4_2.position
          L2_2 = L2_2(L3_2, L4_2)
          L3_2 = math
          L3_2 = L3_2.abs
          L4_2 = L2_2[1]
          L3_2 = L3_2(L4_2)
          L4_2 = A0_2.def
          L4_2 = L4_2.tile_min_gap
          if L3_2 < L4_2 then
            L4_2 = A0_2
            L3_2 = A0_2.take_effect_at
            L5_2 = A0_2.target
            L5_2 = L5_2.position
            L3_2(L4_2, L5_2)
            return
          end
        end
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.create_projectile
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2.unit
      L3_2 = L3_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.add_projectile
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  else
    L2_2 = L3_1.skill_track_type
    L2_2 = L2_2.chain
    if L1_2 == L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.create_chain
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = A0_2.unit
        L3_2 = L3_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.add_chain
        L5_2 = L2_2
        L3_2(L4_2, L5_2)
        L4_2 = L2_2
        L3_2 = L2_2.start
        L3_2(L4_2)
      end
    else
      L2_2 = L3_1.skill_track_type
      L2_2 = L2_2.basic
      if L1_2 == L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.take_effect_at
        L2_2(L3_2)
      else
        L2_2 = assert
        L3_2 = "unkonwn track_type: '"
        L4_2 = tostring
        L5_2 = L1_2
        L4_2 = L4_2(L5_2)
        L5_2 = "'"
        L3_2 = L3_2 .. L4_2 .. L5_2
        L2_2(L3_2)
      end
    end
  end
end

L7_1.do_attack = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.manually_casting
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.unfreeze
    L1_2(L2_2)
    L1_2 = A0_2.unit
    L1_2.manually_casting = false
  end
end

L7_1.reset_unit_manually_casting = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.attack_counter
  L1_2 = L1_2 + 1
  A0_2.attack_counter = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_unit_manually_casting
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_attack_frame_select_target
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.do_attack
  L1_2(L2_2)
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.set_mp
  L3_2 = A0_2.unit
  L3_2 = L3_2.mp
  L4_2 = A0_2.def
  L4_2 = L4_2.gain_mp
  L5_2 = A0_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.mp_bonus
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.def
  L1_2 = L1_2.move_forward
  if not L1_2 then
    L1_2 = 0
  end
  if L1_2 ~= 0 then
    L2_2 = A0_2.unit
    L3_2 = L2_2.position
    L4_2 = L2_2.position
    L4_2 = L4_2[1]
    L5_2 = L2_2.direction
    L5_2 = L1_2 * L5_2
    L4_2 = L4_2 + L5_2
    L3_2[1] = L4_2
  end
end

L7_1.on_attack_frame = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.finish
  L1_2(L2_2)
end

L7_1.on_phase_finished = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  A0_2.optional_type = nil
  A0_2.manual_position = nil
  A0_2.manual_target = nil
  A0_2.cast_bonus_atk = nil
  L1_2 = A0_2.start_dir
  if L1_2 then
    L1_2 = A0_2.unit
    L2_2 = A0_2.start_dir
    L1_2.direction = L2_2
    A0_2.start_dir = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.reset_unit_manually_casting
  L1_2(L2_2)
  A0_2.casting = false
  L1_2 = A0_2.unit
  L1_2.current_skill = nil
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.do_idle
  L1_2(L2_2)
end

L7_1.finish = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  if not A1_2 then
    L2_2 = A0_2.def
    A1_2 = L2_2.target_type
  end
  L2_2 = A0_2.target_selectors
  L2_2 = L2_2[A1_2]
  return L2_2
end

L7_1.target_selector = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  if not A1_2 then
    L2_2 = A0_2.def
    A1_2 = L2_2.target_type
  end
  L2_2 = A0_2.target_special_selectors
  L2_2 = L2_2[A1_2]
  return L2_2
end

L7_1.target_special_selector = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_manual_skill_select_type
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_manual_range
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.position
  L6_2 = math
  L6_2 = L6_2.huge
  L7_2 = {}
  L8_2 = A0_2.def
  L8_2 = L8_2.target_type
  L9_2 = nil
  L10_2 = L3_1.skill_target_type
  L10_2 = L10_2.target
  if L8_2 == L10_2 then
    L9_2 = L2_2.opp_camp
  else
    L10_2 = L3_1.skill_target_type
    L10_2 = L10_2.self
    if L8_2 == L10_2 then
      L9_2 = L2_2.self_camp
    else
      L11_2 = A0_2
      L10_2 = A0_2.target_camp
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    end
  end
  L10_2 = L2_2.buff_effects
  L10_2 = L10_2.enchanted
  L11_2 = L2_2.direction
  L12_2 = L2_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.foreach_alive_unit
  L14_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  for L15_2 in L12_2, L13_2, L14_2 do
    L16_2 = L15_2.buff_effects
    L16_2 = L16_2.untargetable
    if L16_2 then
    elseif L10_2 and L15_2 == L2_2 then
    else
      L16_2 = L15_2.def
      L16_2 = L16_2.unit_type
      L17_2 = L3_1.unit_type
      L17_2 = L17_2.pet
      if L16_2 == L17_2 then
      else
        L16_2 = L1_1.vec_sub
        L17_2 = L15_2.position
        L18_2 = A1_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = L16_2[1]
        L17_2 = L17_2 * L11_2
        L16_2[1] = L17_2
        L17_2 = L1_1.calc_distance_linear
        L18_2 = L15_2.position
        L19_2 = L5_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = A0_2.min_range
        if L17_2 >= L18_2 and L4_2 >= L17_2 then
          L18_2 = L3_1.skill_target_select_type
          L18_2 = L18_2.unit
          if L3_2 == L18_2 then
            L18_2 = L1_1.calc_distance_linear
            L19_2 = L15_2.position
            L20_2 = A1_2
            L18_2 = L18_2(L19_2, L20_2)
            if L6_2 > L18_2 then
              L6_2 = L18_2
              L7_2[1] = L15_2
            end
          else
            L18_2 = L3_1.skill_target_select_type
            L18_2 = L18_2.direction
            if L3_2 == L18_2 then
              L18_2 = L1_1.vec_sub
              L19_2 = A1_2
              L20_2 = L5_2
              L18_2 = L18_2(L19_2, L20_2)
              L18_2 = L18_2[1]
              if 0 < L18_2 then
                L18_2 = 1
                if L18_2 then
                  goto lbl_97
                end
              end
              L18_2 = -1
              ::lbl_97::
              L19_2 = L15_2.position
              L19_2 = L19_2[1]
              L20_2 = L5_2[1]
              L19_2 = L19_2 - L20_2
              L20_2 = L19_2 * L18_2
              if 0 < L20_2 then
                L20_2 = table
                L20_2 = L20_2.insert
                L21_2 = L7_2
                L22_2 = L15_2
                L20_2(L21_2, L22_2)
              end
            else
              L18_2 = L3_1.skill_target_select_type
              L18_2 = L18_2.area
              if L3_2 == L18_2 then
                L19_2 = A0_2
                L18_2 = A0_2.test_point_in_target_circle
                L20_2 = L16_2
                L18_2 = L18_2(L19_2, L20_2)
                if L18_2 then
                  L18_2 = table
                  L18_2 = L18_2.insert
                  L19_2 = L7_2
                  L20_2 = L15_2
                  L18_2(L19_2, L20_2)
                end
              else
                L18_2 = L3_1.skill_target_select_type
                L18_2 = L18_2.aoe_area
                if L3_2 == L18_2 then
                  L18_2 = A0_2.test_point_in_shape
                  L19_2 = L16_2
                  L20_2 = true
                  L18_2 = L18_2(L19_2, L20_2)
                  if L18_2 then
                    L18_2 = table
                    L18_2 = L18_2.insert
                    L19_2 = L7_2
                    L20_2 = L15_2
                    L18_2(L19_2, L20_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L12_2 = L3_1.skill_target_select_type
  L12_2 = L12_2.unit
  if L3_2 == L12_2 then
    L12_2 = L7_2[1]
    if L12_2 then
      L12_2 = A0_2.def
      L12_2 = L12_2.aoe_form
      if L12_2 then
        L12_2 = A0_2.def
        L12_2 = L12_2.aoe_form
        if L12_2 ~= "" then
          L12_2 = A0_2.def
          L12_2 = L12_2.aoe_radius
          if not L12_2 then
            L12_2 = 0
          end
          if 0 < L12_2 then
            L12_2 = L2_2.battle
            L13_2 = L12_2
            L12_2 = L12_2.foreach_alive_unit
            L14_2 = L9_2
            L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
            for L15_2 in L12_2, L13_2, L14_2 do
              L16_2 = L15_2.buff_effects
              L16_2 = L16_2.untargetable
              if L16_2 then
              elseif L10_2 and L15_2 == L2_2 then
              else
                L16_2 = L15_2.def
                L16_2 = L16_2.unit_type
                L17_2 = L3_1.unit_type
                L17_2 = L17_2.pet
                if L16_2 == L17_2 then
                else
                  L16_2 = L7_2[1]
                  if L15_2 == L16_2 then
                  else
                    L16_2 = L1_1.vec_sub
                    L17_2 = L15_2.position
                    L18_2 = L7_2[1]
                    L18_2 = L18_2.position
                    L16_2 = L16_2(L17_2, L18_2)
                    L17_2 = L16_2[1]
                    L17_2 = L17_2 * L11_2
                    L16_2[1] = L17_2
                    L17_2 = A0_2.test_point_in_shape
                    L18_2 = L16_2
                    L17_2 = L17_2(L18_2)
                    if L17_2 then
                      L17_2 = table
                      L17_2 = L17_2.insert
                      L18_2 = L7_2
                      L19_2 = L15_2
                      L17_2(L18_2, L19_2)
                    end
                  end
                end
              end
            end
            L12_2 = L7_2[1]
            L5_2 = L12_2.position
          end
        end
      end
    end
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L7_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L1_1.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L5_2
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L1_1.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L5_2
    L3_3 = L3_3(L4_3, L5_3)
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L12_2(L13_2, L14_2)
  return L7_2
end

L7_1.select_manual_target = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = false
  L4_2 = A0_2.def
  L5_2 = A0_2.unit
  L6_2 = nil
  L8_2 = A0_2
  L7_2 = A0_2.get_cost_mp
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2.attribs
  L8_2 = L8_2.REDUCE_ENERGY_CONSUMPTION
  L8_2 = L8_2 * 0.01
  L8_2 = 1 - L8_2
  L7_2 = L7_2 * L8_2
  L8_2 = L5_2.mp
  if L7_2 > L8_2 then
    L8_2 = false
    L9_2 = "mp"
    return L8_2, L9_2
  end
  L8_2 = A0_2.paused
  if L8_2 then
    L8_2 = false
    L9_2 = "paused"
    return L8_2, L9_2
  end
  L8_2 = A0_2.cd_remaining
  if 0 < L8_2 then
    L8_2 = false
    L9_2 = "cd"
    return L8_2, L9_2
  end
  L8_2 = A0_2.def
  L8_2 = L8_2.damage_type
  L9_2 = A0_2.unit
  L9_2 = L9_2.buff_effects
  L9_2 = L9_2.fear
  if L9_2 then
    L9_2 = false
    L10_2 = "fear"
    return L9_2, L10_2
  end
  L9_2 = L3_1.damage_type
  L9_2 = L9_2.phisical
  if L8_2 == L9_2 then
    L9_2 = A0_2.unit
    L9_2 = L9_2.buff_effects
    L9_2 = L9_2.disarm
    if L9_2 then
      L9_2 = false
      L10_2 = "disarm"
      return L9_2, L10_2
    end
  end
  L9_2 = L3_1.damage_type
  L9_2 = L9_2.phisical
  if L8_2 ~= L9_2 then
    L9_2 = A0_2.unit
    L9_2 = L9_2.buff_effects
    L9_2 = L9_2.silence
    if L9_2 then
      L9_2 = false
      L10_2 = "silence"
      return L9_2, L10_2
    end
  end
  L9_2 = L3_1.damage_type
  L9_2 = L9_2.heal
  if L8_2 == L9_2 then
    L9_2 = A0_2.unit
    L9_2 = L9_2.buff_effects
    L9_2 = L9_2.silenceHeal
    if L9_2 then
      L9_2 = false
      L10_2 = "silenceHeal"
      return L9_2, L10_2
    end
  end
  L9_2 = L5_2.manual_skill
  if A0_2 == L9_2 then
    L9_2 = A0_2.unit
    L9_2 = L9_2.buff_effects
    L9_2 = L9_2.no_cast_ult
    if L9_2 then
      L9_2 = false
      L10_2 = "no_cast_ult"
      return L9_2, L10_2
    end
  end
  L9_2 = L5_2.basic_skill
  if A0_2 ~= L9_2 then
    L9_2 = L5_2.buff_effects
    L9_2 = L9_2.death_bringer
    if not L9_2 then
      L9_2 = L5_2.buff_effects
      L9_2 = L9_2.onlyatk
      if not L9_2 then
        goto lbl_108
      end
    end
    L9_2 = false
    L10_2 = L5_2.buff_effects
    L10_2 = L10_2.death_bringer
    if L10_2 then
      L10_2 = "death_bringer"
      if L10_2 then
        goto lbl_107
      end
    end
    L10_2 = "onlyatk"
    ::lbl_107::
    return L9_2, L10_2
  end
  ::lbl_108::
  if not A2_2 then
    L9_2 = L4_2.target_type
    L10_2 = L3_1.skill_target_type
    L10_2 = L10_2.self
    if L9_2 == L10_2 then
      L10_2 = A0_2
      L9_2 = A0_2.select_target
      L11_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2)
      A1_2 = L9_2
    else
      L10_2 = A0_2
      L9_2 = A0_2.target_selector
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.select_target
        L11_2 = A1_2
        L9_2 = L9_2(L10_2, L11_2)
        A1_2 = L9_2
      end
    end
    if A1_2 then
      L10_2 = A1_2
      L9_2 = A1_2.is_alive
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.select_target
        L11_2 = nil
        L9_2 = L9_2(L10_2, L11_2)
        A1_2 = L9_2
        L6_2 = A1_2
      end
    end
    if not A1_2 then
      L9_2 = false
      L10_2 = "no target"
      return L9_2, L10_2
    end
    L9_2 = A1_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
      L9_2 = false
      L10_2 = "untargetable"
      return L9_2, L10_2
    end
    L9_2 = A1_2.self_camp
    L11_2 = A0_2
    L10_2 = A0_2.target_camp
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 * L10_2
    if L9_2 < 0 then
      L9_2 = false
      L10_2 = "target camp"
      return L9_2, L10_2
    end
    L9_2 = A1_2.define_out_of_view
    if L9_2 then
      L9_2 = false
      L10_2 = "out_of_view"
      return L9_2, L10_2
    end
    L9_2 = L1_1.calc_distance_linear
    L10_2 = A1_2.position
    L11_2 = A0_2.unit
    L11_2 = L11_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2.max_range
    if L9_2 > L10_2 then
      L10_2 = false
      L11_2 = "too far"
      return L10_2, L11_2
    end
    L10_2 = A0_2.min_range
    if L9_2 < L10_2 then
      L10_2 = false
      L11_2 = "too near"
      return L10_2, L11_2
    end
  end
  L9_2 = L4_2.outside_screen
  if not L9_2 then
    L10_2 = L5_2
    L9_2 = L5_2.is_out_of_view
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = false
      L10_2 = "outside stage"
      return L9_2, L10_2
    end
  end
  L9_2 = true
  L10_2 = nil
  L11_2 = L6_2
  return L9_2, L10_2, L11_2
end

L7_1.can_cast_with_target = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.will_cast = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.def
  L4_2 = L3_2.plus_mul
  L5_2 = A0_2.unit
  L5_2 = L5_2.attribs
  L6_2 = L3_2.plus_attr
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L4_2 * L5_2
  L7_2 = L3_2.base_value
  L6_2 = L6_2 + L7_2
  L7_2 = L6_2
  L8_2 = 1
  return L7_2, L8_2
end

L7_1.power = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.def
  L5_2 = L4_2.plus_mul
  L6_2 = L4_2.plus_attr
  L7_2 = L3_1.damage_type
  L7_2 = L7_2.magic
  if A3_2 == L7_2 then
    L6_2 = "MAGIC_STRENGTH"
  else
    L7_2 = L3_1.damage_type
    L7_2 = L7_2.phisical
    if A3_2 == L7_2 then
      L6_2 = "PHYSICAL_DAMAGE"
    end
  end
  L7_2 = A0_2.unit
  L7_2 = L7_2.attribs
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L5_2 * L7_2
  L9_2 = L4_2.base_value
  L8_2 = L8_2 + L9_2
  L9_2 = L8_2
  L10_2 = 1
  return L9_2, L10_2
end

L7_1.bonus_atk_power = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L8_2 = A1_2
  L7_2 = A1_2.take_damage
  L9_2 = {}
  L9_2.skill = A0_2
  L9_2.amount = A2_2
  L9_2.damage_type = A3_2
  L9_2.field = A4_2
  L9_2.source = A5_2
  L9_2.crit_mod = A6_2
  L10_2 = A0_2.def
  L10_2 = L10_2.manual
  L9_2.ult = L10_2
  L10_2 = A0_2.def
  L10_2 = L10_2.aoe_form
  L9_2.aoe = L10_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L10_2 = A5_2
    L9_2 = A5_2.notify_get_damage
    L11_2 = A1_2
    L12_2 = L7_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.get_bonus_damage
  L11_2 = L7_2
  L12_2 = L8_2
  L13_2 = A1_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  return L7_2
end

L7_1.get_damage = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if A1_2 and A1_2 ~= 0 then
    L4_2 = A0_2.cast_bonus_atk
    if not L4_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L5_2 = A3_2
  L4_2 = A3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.unit
  L5_2 = L0_1.is_element_in_table
  L6_2 = L4_2.def
  L6_2 = L6_2.bonus_atk
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = A0_2.def
  L7_2 = L7_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L5_2 = L4_2.def
  L5_2 = L5_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = L4_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      goto lbl_38
    end
  end
  do return end
  ::lbl_38::
  L5_2 = L4_2.atk_bonus
  if L5_2 <= 0 then
    return
  end
  A0_2.cast_bonus_atk = true
  if A2_2 then
    L6_2 = L2_1.units_settings
    L6_2 = L6_2.crit_potential_chance
    if L6_2 then
      goto lbl_51
    end
  end
  L6_2 = L2_1.units_settings
  L6_2 = L6_2.potential_chance
  ::lbl_51::
  L6_2 = L6_2 / 100
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L8_2 = L7_2
  L7_2 = L7_2.rand
  L7_2 = L7_2(L8_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "bonus_damage"
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  if 0 < L6_2 and L6_2 >= L7_2 then
    L8_2 = L4_2.def
    L8_2 = L8_2.basic_skill_id
    L9_2 = L4_2.skills
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = A0_2.def
      L11_2 = L10_2.damage_type
      L12_2 = L3_1.damage_type
      L12_2 = L12_2.heal
      if L11_2 == L12_2 then
        return
      end
      L12_2 = L0_1.iif
      L13_2 = L10_2.affect_mp
      L14_2 = "mp"
      L15_2 = "hp"
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = L9_2
      L13_2 = L9_2.bonus_atk_power
      L15_2 = L4_2
      L16_2 = A3_2
      L17_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L15_2 = A3_2
      L14_2 = A3_2.take_damage
      L16_2 = {}
      L17_2 = L13_2 * L5_2
      L16_2.amount = L17_2
      L16_2.damage_type = L11_2
      L16_2.field = L12_2
      L16_2.source = L4_2
      L16_2.crit_mod = 0
      L16_2.ult = false
      L17_2 = L9_2.def
      L17_2 = L17_2.aoe_form
      L16_2.aoe = L17_2
      L16_2.bonus_atk = true
      L14_2, L15_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L17_2 = L4_2
        L16_2 = L4_2.notify_get_damage
        L18_2 = A3_2
        L19_2 = L14_2
        L16_2(L17_2, L18_2, L19_2)
      end
      return L14_2
    end
  end
end

L7_1.get_bonus_damage = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.on_missed_hit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2
  L2_2 = A1_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.buff_def
    if L2_2 then
      L2_2 = L6_1.check_add_buff
      L3_2 = A0_2.unit
      L3_2 = L3_2.battle
      L3_2 = L3_2.rand
      L4_2 = A0_2.buff_def
      L5_2 = A0_2.level
      L6_2 = A1_2
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      if L2_2 then
        L5_2 = A1_2
        L4_2 = A1_2.add_buff
        L7_2 = A0_2
        L6_2 = A0_2.create_buff
        L8_2 = A1_2
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = A0_2.unit
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = A1_2.delegate
        if L4_2 then
          if L3_2 == "resist" then
            L4_2 = "resist"
            if L4_2 then
              goto lbl_34
            end
          end
          L4_2 = "miss"
          ::lbl_34::
          L6_2 = A1_2
          L5_2 = A1_2.add_info_popup
          L7_2 = {}
          L7_2.field = "damage"
          L8_2 = "battle.popup."
          L9_2 = L4_2
          L8_2 = L8_2 .. L9_2
          L7_2.key = L8_2
          L5_2(L6_2, L7_2)
        end
        L4_2 = false
        return L4_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L7_1.try_apply_buff = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A2_2 then
    A2_2 = A0_2.unit
  end
  L3_2 = assert
  L4_2 = A2_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.unit
  L4_2 = A0_2.def
  L5_2 = L4_2.damage_type
  L6_2 = L0_1.iif
  L7_2 = L4_2.affect_mp
  L8_2 = "mp"
  L9_2 = "hp"
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = 0
  L8_2 = L4_2.impact_effect
  if L8_2 then
    L8_2 = {}
    L9_2 = L4_2.impact_effect
    L8_2.def = L9_2
    L8_2.external = true
    L8_2.shader_finish = true
    L9_2 = A0_2.need_effect_reflection
    L8_2.reflection = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.add_effect
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  if L5_2 ~= 0 then
    L9_2 = A0_2
    L8_2 = A0_2.power
    L10_2 = A2_2
    L11_2 = A1_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L3_1.damage_type
    L10_2 = L10_2.heal
    if L5_2 == L10_2 then
      if L6_2 == "hp" then
        L10_2 = L3_2.attribs
        L10_2 = L10_2.HEAL
        if L10_2 then
          goto lbl_63
        end
      end
      L10_2 = 0
      ::lbl_63::
      L11_2 = L10_2 / 100
      L11_2 = 1 + L11_2
      L11_2 = L8_2 * L11_2
      L13_2 = A1_2
      L12_2 = A1_2.take_heal
      L14_2 = L11_2
      L15_2 = L6_2
      L16_2 = L3_2
      L12_2(L13_2, L14_2, L15_2, L16_2)
    else
      L10_2 = L3_1.damage_type
      L10_2 = L10_2.phisical
      if L5_2 == L10_2 then
        L10_2 = L4_2.no_dodge
        if not L10_2 then
          L10_2 = math
          L10_2 = L10_2.max
          L11_2 = 0
          L12_2 = A1_2.attribs
          L12_2 = L12_2.DODGE
          L13_2 = L3_2.attribs
          L13_2 = L13_2.HIT
          L12_2 = L12_2 - L13_2
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = 100 + L10_2
          L11_2 = L10_2 / L11_2
          L12_2 = A0_2.unit
          L12_2 = L12_2.battle
          L12_2 = L12_2.rand
          L13_2 = L12_2
          L12_2 = L12_2.rand
          L12_2 = L12_2(L13_2)
          L13_2 = L11_2 <= L12_2
          if not L13_2 then
            L15_2 = A1_2
            L14_2 = A1_2.on_hit_miss
            L16_2 = A0_2
            L14_2(L15_2, L16_2)
            L15_2 = A0_2
            L14_2 = A0_2.on_missed_hit
            L16_2 = A1_2
            L14_2(L15_2, L16_2)
            L15_2 = A1_2
            L14_2 = A1_2.add_dodge_popup
            L14_2(L15_2)
            L14_2 = false
            return L14_2
          end
        end
      end
      L11_2 = A0_2
      L10_2 = A0_2.get_damage
      L12_2 = A1_2
      L13_2 = L8_2
      L14_2 = L5_2
      L15_2 = L6_2
      L16_2 = L3_2
      L17_2 = L4_2.crit
      L17_2 = L17_2 / 100
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L7_2 = L10_2
      L10_2 = A1_2.buff_impact_effect
      if L10_2 then
        L11_2 = A1_2
        L10_2 = A1_2.add_effect
        L12_2 = {}
        L13_2 = A1_2.buff_impact_effect
        L12_2.def = L13_2
        L10_2(L11_2, L12_2)
      end
      if not L7_2 or L7_2 == 0 then
        L10_2 = false
        return L10_2
      end
      L10_2 = L4_2.vampirev_p
      if L10_2 then
        L10_2 = L4_2.vampirev_p
        if 0 < L10_2 then
          L10_2 = L3_2.attribs
          L10_2 = L10_2.VAMPIREV
          L11_2 = L7_2 * L10_2
          L12_2 = 100 + L10_2
          L13_2 = A1_2.level
          L12_2 = L12_2 + L13_2
          L11_2 = L11_2 / L12_2
          L12_2 = L4_2.vampirev_p
          L11_2 = L11_2 * L12_2
          L11_2 = L11_2 * 0.01
          if 1 < L11_2 then
            L13_2 = L3_2
            L12_2 = L3_2.take_heal
            L14_2 = L11_2
            L15_2 = L6_2
            L16_2 = L3_2
            L12_2(L13_2, L14_2, L15_2, L16_2)
          end
        end
      end
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.try_apply_buff
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.try_apply_knock
  L11_2 = A1_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = true
  L10_2 = L7_2
  return L9_2, L10_2
end

L7_1.take_effect_on = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.unit
  L4_2 = A0_2.def
  if A2_2 then
    L5_2 = L4_2.knock_up
    if not (0 < L5_2) then
      L5_2 = L4_2.knock_back
      if not (0 < L5_2) then
        goto lbl_51
      end
    end
    L5_2 = L4_2.knock_up
    L6_2 = L4_2.knock_back
    L7_2 = {}
    L8_2 = 1
    L9_2 = 0
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A1_2.position
    L8_2 = L8_2[1]
    L9_2 = L3_2.position
    L9_2 = L9_2[1]
    if L8_2 == L9_2 then
      L8_2 = L1_1.vec_normalize
      L9_2 = {}
      L10_2 = L3_2.direction
      L11_2 = 0
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2 = L8_2(L9_2)
      L7_2 = L8_2
    else
      L8_2 = L1_1.vec_normalize
      L9_2 = L1_1.vec_comp_mult
      L10_2 = {}
      L11_2 = 1
      L12_2 = 0
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L11_2 = L1_1.vec_sub
      L12_2 = A1_2.position
      L13_2 = L3_2.position
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L7_2 = L8_2
    end
    L9_2 = A1_2
    L8_2 = A1_2.knock_up
    L10_2 = L5_2
    L11_2 = L1_1.vec_mult
    L12_2 = L7_2
    L13_2 = L6_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  ::lbl_51::
end

L7_1.try_apply_knock = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.opp_camp
  L2_2 = A0_2.def
  L2_2 = L2_2.affected_camp
  L1_2 = L1_2 * L2_2
  L1_2 = L1_2 * -1
  return L1_2
end

L7_1.affected_camp = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.opp_camp
  L2_2 = A0_2.def
  L2_2 = L2_2.target_camp
  L1_2 = L1_2 * L2_2
  L1_2 = L1_2 * -1
  return L1_2
end

L7_1.target_camp = L8_1

function L8_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f45, listing line 4148, source lines 1011-1058.
  error("Unrecovered function: take_effect_at", 2)
end

L7_1.take_effect_at = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.attack_counter
  if L1_2 == 0 then
    L1_2 = A0_2.def
    L2_2 = L1_2.cd
    L2_2 = L2_2 * 0.5
    A0_2.cd_remaining = L2_2
    L2_2 = A0_2.unit
    L3_2 = L1_2.global_cd
    L3_2 = L3_2 * 0.5
    L2_2.global_cd = L3_2
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.on_skill_interrupt
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.finish
  L1_2(L2_2)
  L1_2 = A0_2.unit
  L1_2 = L1_2.delegate
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.interrupt_sound
    L1_2(L2_2)
  end
end

L7_1.interrupt = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.attack_counter
  if L1_2 == 0 then
    L1_2 = A0_2.def
    L2_2 = L1_2.cd
    L2_2 = L2_2 * 0.5
    A0_2.cd_remaining = L2_2
    L2_2 = A0_2.unit
    L3_2 = L1_2.global_cd
    L3_2 = L3_2 * 0.5
    L2_2.global_cd = L3_2
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.on_skill_interrupt
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit
  L1_2 = L1_2.delegate
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.interrupt_sound
    L1_2(L2_2)
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.add_info_popup
  L3_2 = {}
  L3_2.field = "buff"
  L3_2.key = "battle.popup.ult_interrupted"
  L1_2(L2_2, L3_2)
end

L7_1.ult_interrupt = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.next_event
  if L1_2 ~= nil then
    L2_2 = L1_2.type
    if L2_2 == "attack" then
      goto lbl_11
    end
  end
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 75
  L1_2 = L2_2
  ::lbl_11::
  L2_2 = 0.09
  L3_2 = {}
  L4_2 = L1_2.x
  L4_2 = L4_2 * L2_2
  L5_2 = L1_2.y
  L5_2 = L5_2 * L2_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = A0_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_runtime_scale
  L5_2, L6_2 = L5_2(L6_2)
  L8_2 = L4_2
  L7_2 = L4_2.get_unit_scale
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L10_2 = L3_2[1]
  L10_2 = L10_2 * L5_2
  L10_2 = L10_2 * L7_2
  L9_2 = L9_2 + L10_2
  L10_2 = L4_2.position
  L10_2 = L10_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L3_2[2]
  L9_2 = L9_2 * L6_2
  L9_2 = L9_2 * L7_2
  L10_2 = L8_2
  L11_2 = L9_2
  return L10_2, L11_2
end

L7_1.get_launch_point = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.unit
  L3_2 = L3_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_cost_mp
    L7_2 = L7_2(L8_2)
    if not L7_2 or L7_2 == 0 then
      L8_2 = L6_2.gs_cd
      if not L8_2 then
        L9_2 = math
        L9_2 = L9_2.max
        L10_2 = L6_2.def
        L10_2 = L10_2.cd
        L11_2 = L6_2.def
        L11_2 = L11_2.global_cd
        L9_2 = L9_2(L10_2, L11_2)
        L8_2 = L9_2
        if L8_2 <= 0 or 999 <= L8_2 then
          L8_2 = 15
        end
      end
      L9_2 = L6_2.def
      L9_2 = L9_2.gain_mp
      L9_2 = L9_2 / L8_2
      L1_2 = L1_2 + L9_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_cost_mp
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / L1_2
  return L2_2
end

L7_1.get_waited_manulal_cd = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 1
  L2_2 = A0_2.def
  L2_2 = L2_2.track_type
  L3_2 = L3_1.skill_track_type
  L3_2 = L3_2.projectile
  if L2_2 == L3_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.tile_piercing
    if L2_2 then
      L1_2 = 3
    end
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.track_type
  L3_2 = L3_1.skill_track_type
  L3_2 = L3_2.chain
  if L2_2 == L3_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.chain_jumps
    if 1 < L2_2 then
      L2_2 = A0_2.def
      L1_2 = L2_2.chain_jumps
    end
  end
  return L1_2
end

L7_1.calc_track_multiplier = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.aoe_radius
  if not L1_2 or L1_2 == 0 then
    L1_2 = 50
  end
  if 0 < L1_2 then
    L2_2 = L1_2 - 50
    L2_2 = L2_2 * 0.25
    L1_2 = 50 + L2_2
  end
  L1_2 = L1_2 / 50
  return L1_2
end

L7_1.calc_aoe_multiplier = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.phase_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.event_list
    L7_2 = #L7_2
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L7_1.calc_events_multiplier = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.unit
  L2_2 = L2_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.unit
    L6_2 = L6_2.basic_skill
    if L5_2 ~= L6_2 then
      L6_2 = L5_2.gs_cd
      if not L6_2 then
        L8_2 = L5_2
        L7_2 = L5_2.get_cost_mp
        L7_2 = L7_2(L8_2)
        if 0 < L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.get_waited_manulal_cd
          L7_2 = L7_2(L8_2)
          L6_2 = L7_2
        else
          L7_2 = math
          L7_2 = L7_2.max
          L8_2 = L5_2.def
          L8_2 = L8_2.cd
          L9_2 = L5_2.def
          L9_2 = L9_2.global_cd
          L7_2 = L7_2(L8_2, L9_2)
          L6_2 = L7_2
          if L6_2 <= 0 or 999 <= L6_2 then
            L6_2 = 12
          end
        end
        L5_2.gs_cd = L6_2
      end
    end
  end
  L1_2 = A0_2.gs_cd
  L1_2 = 5 / L1_2
  if L1_2 < 0.1 then
    L1_2 = 0.1
  end
  L2_2 = L1_2 - 0.1
  L2_2 = L2_2 * 0.2
  L2_2 = 0.2 + L2_2
  return L2_2
end

L7_1.calc_skill_portion = L8_1
L8_1 = {}
L8_1.stun = 100
L8_1.frozen = 100
L8_1.imprisonment = 90
L8_1.enchanted = 150
L8_1.silence = 70
L8_1.disarm = 50
L8_1.immoblilize = 30

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = 0
  L2_2 = A0_2.def
  L2_2 = L2_2.damage_type
  L3_2 = L3_1.damage_type
  L3_2 = L3_2.phisical
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.damage_type
    L3_2 = L3_1.damage_type
    L3_2 = L3_2.magic
    if L2_2 ~= L3_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.damage_type
      L3_2 = L3_1.damage_type
      L3_2 = L3_2.holy
      if L2_2 ~= L3_2 then
        goto lbl_31
      end
    end
  end
  L2_2 = 40
  L3_2 = A0_2.def
  L3_2 = L3_2.affect_mp
  if L3_2 then
    L2_2 = 400
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.base_value
  L4_2 = L3_2 * L2_2
  L1_2 = L1_2 + L4_2
  goto lbl_47
  ::lbl_31::
  L2_2 = A0_2.def
  L2_2 = L2_2.damage_type
  L3_2 = L3_1.damage_type
  L3_2 = L3_2.heal
  if L2_2 == L3_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.base_value
    L3_2 = 30
    L4_2 = A0_2.def
    L4_2 = L4_2.affect_mp
    if L4_2 then
      L3_2 = 300
    end
    L4_2 = L2_2 * L3_2
    L1_2 = L1_2 + L4_2
  end
  ::lbl_47::
  return L1_2
end

L7_1.gs_by_damage_type = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  L2_2 = A0_2.def
  L2_2 = L2_2.knock_back
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.knock_back
    if 0 < L2_2 then
      L2_2 = 50
      L3_2 = A0_2.def
      L3_2 = L3_2.knock_back
      L3_2 = L3_2 * L2_2
      L1_2 = L1_2 + L3_2
    end
  end
  return L1_2
end

L7_1.gs_by_knock = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = A0_2.buff_def
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.buff_def
    L3_2 = L3_2.control_effects
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L8_1[L6_2]
      if L7_2 then
        L8_2 = A0_2.buff_def
        L8_2 = L8_2.time
        if not L8_2 then
          L8_2 = 0
        end
        L9_2 = 10 * L8_2
        L9_2 = L9_2 - 1
        L9_2 = L9_2 * 0.04
        L8_2 = 1 + L9_2
        L9_2 = A0_2.level
        L9_2 = L9_2 * L7_2
        L9_2 = L9_2 * L8_2
        L1_2 = L1_2 + L9_2
      end
    end
    L2_2 = A0_2.buff_def
    L2_2 = L2_2.HEALTH_SUPPLY
    if L2_2 then
      L2_2 = A0_2.buff_def
      L2_2 = L2_2.HEALTH_SUPPLY
      if L2_2 ~= 0 then
        L2_2 = -10
        L3_2 = 5
        L4_2 = A0_2.buff_def
        L4_2 = L4_2.HEALTH_SUPPLY
        if L4_2 < 0 then
          L4_2 = A0_2.buff_def
          L4_2 = L4_2.HEALTH_SUPPLY
          L4_2 = L4_2 * L2_2
          if L4_2 then
            goto lbl_53
          end
        end
        L4_2 = A0_2.buff_def
        L4_2 = L4_2.HEALTH_SUPPLY
        L4_2 = L4_2 * L3_2
        ::lbl_53::
        L5_2 = A0_2.buff_def
        L5_2 = L5_2.time
        L5_2 = L4_2 * L5_2
        L4_2 = L5_2 or L4_2
        if not L5_2 then
          L4_2 = 0
        end
        L1_2 = L1_2 + L4_2
      end
    end
    L2_2 = A0_2.buff_def
    L2_2 = L2_2.shield_value
    if L2_2 then
      L2_2 = A0_2.buff_def
      L2_2 = L2_2.shield_value
      if 0 < L2_2 then
        L2_2 = 1.2
        L3_2 = 1
        L4_2 = 1
        L5_2 = A0_2.buff_def
        L5_2 = L5_2.shield_value
        L6_2 = A0_2.buff_def
        L6_2 = L6_2.time
        if not L6_2 then
          L6_2 = 0
        end
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2.buff_def
        L6_2 = L6_2.shield_type
        L7_2 = L3_1.shield_type
        L7_2 = L7_2.all
        if L6_2 == L7_2 then
          L5_2 = L5_2 * L2_2
        else
          L7_2 = L3_1.shield_type
          L7_2 = L7_2.phisical
          if L6_2 == L7_2 then
            L5_2 = L5_2 * L4_2
          else
            L7_2 = L3_1.shield_type
            L7_2 = L7_2.magic
            if L6_2 == L7_2 then
              L5_2 = L5_2 * L3_2
            end
          end
        end
        L1_2 = L1_2 + L5_2
      end
    end
  end
  return L1_2
end

L7_1.gs_by_buff = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = 0
  L3_2 = A0_2
  L2_2 = A0_2.gs_by_damage_type
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 + L2_2
  L3_2 = A0_2
  L2_2 = A0_2.gs_by_knock
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 + L2_2
  L3_2 = A0_2
  L2_2 = A0_2.gs_by_buff
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 + L2_2
  L3_2 = A0_2
  L2_2 = A0_2.calc_events_multiplier
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.calc_aoe_multiplier
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.calc_track_multiplier
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.calc_skill_portion
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2 * L2_2
  L6_2 = L6_2 * L3_2
  L6_2 = L6_2 * L5_2
  L1_2 = L6_2 * L4_2
  return L1_2
end

L7_1.calc_gs = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = assert
  L3_2 = A0_2.skill_info
  L3_2 = L3_2.passive_attr
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1.get_pasv_skill_value
  L4_2 = A0_2.skill_info
  L5_2 = A0_2.group_def
  L6_2 = A0_2.level
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.attrib_trans
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L4_2 = pairs
    L5_2 = A0_2.attrib_trans
    L5_2 = L5_2[L2_2]
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.attribs_gs
      L9_2 = L9_2[L7_2]
      L9_2 = L3_2 * L9_2
      L9_2 = L9_2 * L8_2
      L9_2 = L9_2 * 3
      L1_2 = L1_2 + L9_2
    end
  else
    L4_2 = A0_2.attribs_gs
    L4_2 = L4_2[L2_2]
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L3_2 * L4_2
    L1_2 = L4_2 * 3
  end
  L4_2 = A0_2.skill_info
  L4_2 = L4_2.active_type
  L5_2 = L3_1.skill_active_type
  L5_2 = L5_2.negative_aura
  if L4_2 == L5_2 then
    L1_2 = -L1_2
  end
  return L1_2
end

L7_1.calc_gs_for_aura = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L7_1.can_trigger = L9_1

function L9_1(A0_2)
  local L1_2
end

L7_1.trigger = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 or not A0_2 then
    L2_2 = false
    L3_2 = nil
    return L2_2, L3_2
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.aura_tag
  if L2_2 == "" then
    L3_2 = true
    L4_2 = 1
    return L3_2, L4_2
  end
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = L2_2
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L0_1.is_element_in_table
    L8_2 = A1_2.def
    L8_2 = L8_2.tags
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      L8_2 = 1
      return L7_2, L8_2
    end
  end
  L3_2 = true
  L4_2 = A0_2.def
  L4_2 = L4_2.aura_coeff
  return L3_2, L4_2
end

L7_1.check_aura_hero_tag = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.get_manual_skill_select_type
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_manual_now
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L3_1.skill_target_select_type
    L3_2 = L3_2.none
    L3_2 = L2_2 ~= L3_2
  end
  return L3_2
end

L7_1.can_cast_with_no_target = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_manual_now
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.unit
    L2_2 = L1_2
    L1_2 = L1_2.get_manual_skill_select_type
    L1_2 = L1_2(L2_2)
    L2_2 = L3_1.skill_target_select_type
    L2_2 = L2_2.aoe_area
    L1_2 = L1_2 == L2_2
  end
  return L1_2
end

L7_1.is_manual_aoe = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.manual
  if L1_2 then
    L1_2 = A0_2.casting
    if L1_2 then
      L1_2 = A0_2.manual_position
    end
  end
  return L1_2
end

L7_1.is_manual_now = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.manual
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.get_manual_skill_select_type
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.skill_target_select_type
  L2_2 = L2_2.aoe_area
  if L1_2 == L2_2 then
    L2_2 = A0_2.max_range
    L3_2 = A0_2.def
    L3_2 = L3_2.target_select_radius
    if not L3_2 then
      L3_2 = 0
    end
    L2_2 = L2_2 + L3_2
    return L2_2
  else
    L2_2 = L3_1.skill_target_select_type
    L2_2 = L2_2.direction
    if L1_2 == L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.aoe_radius
      if not L2_2 then
        L2_2 = A0_2.max_range
      end
      return L2_2
    else
      L2_2 = A0_2.max_range
      return L2_2
    end
  end
end

L7_1.get_manual_range = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  L4_2 = A0_2.level
  L5_2 = A1_2.level
  L7_2 = L3_2
  L6_2 = L3_2.rand
  L6_2 = L6_2(L7_2)
  if L6_2 < 0.3 then
    L6_2 = true
    return L6_2
  end
  if not A2_2 or A2_2 == 0 then
    L6_2 = true
    return L6_2
  end
  if L4_2 < 30 then
    L6_2 = L4_2 / 30
    L6_2 = L6_2 * 20
    L4_2 = 10 + L6_2
  end
  L7_2 = L3_2
  L6_2 = L3_2.rand
  L6_2 = L6_2(L7_2)
  A2_2 = A2_2 * L6_2
  L6_2 = L4_2 + A2_2
  L6_2 = L5_2 <= L6_2
  return L6_2
end

L7_1.check_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.load_skill_icon
  L4_2 = A0_2.group_def
  L4_2 = L4_2.icon
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.phase_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A1_2
    L7_2 = A1_2.add_skelet_action
    L9_2 = A0_2.unit
    L9_2 = L9_2.def
    L9_2 = L9_2.skelet
    L10_2 = L6_2.action_name
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.launch_effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.load_effect
    L4_2 = A0_2.def
    L4_2 = L4_2.launch_effect
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.impact_effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.load_effect
    L4_2 = A0_2.def
    L4_2 = L4_2.impact_effect
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.point_effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.load_effect
    L4_2 = A0_2.def
    L4_2 = L4_2.point_effect
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.tile_art
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.tile_art
    if L2_2 ~= "" then
      L3_2 = A1_2
      L2_2 = A1_2.load_art
      L4_2 = A0_2.def
      L4_2 = L4_2.tile_art
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.chain_effect
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.chain_effect
    if L2_2 ~= "" then
      L3_2 = A1_2
      L2_2 = A1_2.load_art
      L4_2 = A0_2.def
      L4_2 = L4_2.chain_effect
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.buff_def
  if L2_2 then
    L2_2 = A0_2.buff_def
    L2_2 = L2_2.effect
    if L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.load_effect
      L4_2 = A0_2.buff_def
      L4_2 = L4_2.effect
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.additional_effects
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.additional_effects
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A1_2
      L7_2 = A1_2.load_effect
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L7_1.preload_resources = L9_1
return L7_1
