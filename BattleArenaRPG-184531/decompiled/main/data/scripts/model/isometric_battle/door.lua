local L0_155995 = require, "utils.common"
local L0_155995, L1_155996 = L0_155995("utils.common"), "utils.common"
L1_155996 = require
local L1_155996, L2_155997 = L1_155996("model.isometric_battle.interest_point"), "model.isometric_battle.interest_point"
L2_155997 = require
L2_155997 = L2_155997("model.constants")
local L3_155998 = L0_155995.class, L1_155996
local L3_155998, L4_155999 = L3_155998(L1_155996), L1_155996

function L4_155999(A0_156000, A1_156001, A2_156002, A3_156003)
  local L5_156004 = L3_155998.baseclass._init, A0_156000, A1_156001
  local L6_156005 = A0_156000, A1_156001, A2_156002
  local L7_156006 = A1_156001, A2_156002, A3_156003
  L5_156004(L6_156005, L7_156006, A2_156002, A3_156003)
  local L8_156007 = A2_156002
end

L3_155998._init = L4_155999

function L4_155999(A0_156008, A1_156009)
  if A0_156008.battle._point:is_completed() then
    local L2_156010, L3_156011 = A0_156008.battle.end_battle, A0_156008.battle, L2_155997.battle_result_code
    L2_156010(L3_156011, L2_155997.battle_result_code.win)
    local L4_156012 = L2_155997.battle_result_code.win
  end
end

L3_155998.interact = L4_155999

function L4_155999(A0_156013)
  return A0_156013.available
end

L3_155998.is_reachable = L4_155999
return L3_155998
