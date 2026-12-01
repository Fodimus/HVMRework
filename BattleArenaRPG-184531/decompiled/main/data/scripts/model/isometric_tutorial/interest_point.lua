local L0_157966 = require, "utils.common"
local L0_157966, L1_157967 = L0_157966("utils.common"), "utils.common"
L1_157967 = require
local L1_157967, L2_157968 = L1_157967("model.defs"), "model.defs"
L2_157968 = require
local L2_157968, L3_157969 = L2_157968("model.isometric_tutorial.activator"), "model.isometric_tutorial.activator"
L3_157969 = require
L3_157969 = L3_157969("model.isometric_battle.interest_point")
local L4_157970 = L0_157966.class, L3_157969
local L4_157970, L5_157971 = L4_157970(L3_157969), L3_157969

function L5_157971(A0_157972, ...)
  local L1_157973
  L1_157973 = L4_157970.baseclass
  L1_157973 = L1_157973._init
  L1_157973(A0_157972, ...)
  L1_157973 = A0_157972.activator
  if L1_157973 then
    L1_157973 = A0_157972.activator
    L1_157973._entity = nil
  end
  L1_157973 = L1_157967.depths_chaos_battle_settings
  L1_157973 = L1_157973.interact_radius
  local L2_157974 = L2_157968, A0_157972
  local L3_157975 = A0_157972, L1_157973
  local L2_157974, L4_157976 = L2_157974(L3_157975, L1_157973), L1_157973
  A0_157972.activator = L2_157974
end

L4_157970._init = L5_157971

function L5_157971(A0_157977)
  if not A0_157977.available then
    return
  end
  if not A0_157977.interacted then
    A0_157977.battle:point_interact(A0_157977)
    local L3_157980 = A0_157977.battle.point_interact
    A0_157977.interacted = true
    L3_157980 = A0_157977.delegate
    if L3_157980 then
      L3_157980 = A0_157977.delegate
      L3_157980 = L3_157980.interact
      L3_157980(L3_157980)
      local L2_157979 = L3_157980
    end
    L3_157980 = true
    return L3_157980
  end
  L3_157980 = false
  return L3_157980
end

L4_157970.interact = L5_157971

function L5_157971(A0_157981)
  local L1_157982
  A0_157981.available = true
end

L4_157970.set_available = L5_157971

function L5_157971(A0_157983)
  local L1_157984
  L1_157984 = A0_157983.interacted
  L1_157984 = not L1_157984
  return L1_157984
end

L4_157970.is_reachable = L5_157971

function L5_157971(A0_157985, A1_157986)
  L4_157970.baseclass.update(A0_157985, A1_157986)
  if A0_157985.activator and not A0_157985.interacted then
    local L3_157987 = A0_157985.activator.update, A0_157985.activator, A1_157986
    L3_157987(A0_157985.activator, A1_157986)
    local L4_157988 = A0_157985.activator
  end
end

L4_157970.update = L5_157971
return L4_157970
