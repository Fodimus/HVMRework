local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.skill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L4_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  if A4_2 and A4_2 ~= "" then
    L5_2 = L2_1.load_script
    L6_2 = A4_2
    L7_2 = L4_1
    L8_2 = "ability"
    L9_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    A0_2.script = L5_2
    L5_2 = A0_2.script
    if L5_2 then
      L5_2 = A0_2.script
      L5_2()
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "[Ability]"
      L7_2 = "failed loading Ability script "
      L8_2 = A4_2
      L7_2 = L7_2 .. L8_2
      L5_2(L6_2, L7_2)
    end
  end
  A0_2.cd_remaining = 0
  A0_2._skill_def = A1_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = "guild_boss_levels"
  return L1_2
end

L4_1.get_boss_levels_defs = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L1_2 = A0_2.get_boss_levels_defs
  L1_2 = L1_2(L2_2)
  L1_2 = L3_1[L1_2]
  L1_2 = L1_2.by_level
  L2_2 = A0_2.unit
  L2_2 = L2_2.level
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.ability_level
  L3_2 = A0_2._skill_def
  L4_2 = A0_2.group_def
  L5_2 = {}
  L6_2 = {}
  L7_2 = L3_2.buff
  L8_2 = L0_1.copy_list
  L9_2 = L3_2.script_args
  L8_2 = L8_2(L9_2)
  L5_2.script_args = L8_2
  L8_2 = ipairs
  L9_2 = L4_2.growths
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.field
    if L13_2 then
      L14_2 = L2_2 - 1
      L15_2 = L12_2.value
      L14_2 = L14_2 * L15_2
      L15_2 = L3_2[L13_2]
      if L15_2 then
        L15_2 = L3_2[L13_2]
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
            L18_2 = L3_2.script_args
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
  L10_2.__index = L3_2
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
end

L4_1.update_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  A0_2.phase_list = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = A0_2.unit
    L2_2 = L2_2.def
    L2_2 = L2_2.skelet
  end
  L3_2 = "ability"
  L4_2 = {}
  L4_2.action_name = L3_2
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.get_animations_info
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.anim
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L6_2 = L5_2.duration
    L4_2.duration = L6_2
    L6_2 = {}
    L7_2 = ipairs
    L8_2 = L5_2.events
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = {}
      L13_2 = L11_2.time
      L12_2.time = L13_2
      L12_2.type = "attack"
      L13_2 = L11_2.x
      L12_2.x = L13_2
      L13_2 = L11_2.y
      L12_2.y = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L6_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    L4_2.event_list = L6_2
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.phase_list
    L9_2 = L4_2
    L7_2(L8_2, L9_2)
  else
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "not found animation info for "
    L8_2 = L2_2
    L9_2 = "#"
    L10_2 = L3_2
    L11_2 = " for skill "
    L12_2 = A0_2.def
    L12_2 = L12_2.id
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L6_2(L7_2)
  end
end

L4_1.build_phase_list = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.deactivated = true
  L4_2 = A0_2
  L3_2 = A0_2.update_def
  L3_2(L4_2)
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.start
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.start = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.finish
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.unit
  L1_2.global_cd = 0
end

L4_1.finish = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_boss_levels_defs
  L3_2 = L3_2(L4_2)
  L3_2 = L3_1[L3_2]
  L3_2 = L3_2.by_level
  L4_2 = A0_2.unit
  L4_2 = L4_2.level
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.damage
  L5_2 = L3_2.abilities_mod
  L6_2 = L4_2 * L5_2
  L7_2 = 1
  return L6_2, L7_2
end

L4_1.power = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.deactivated
  return L1_2
end

L4_1.is_deactivated = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.deactivated = nil
end

L4_1.activated = L5_1
return L4_1
