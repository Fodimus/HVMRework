local L0_128261 = require, "utils.common"
local L0_128261, L1_128262 = L0_128261("utils.common"), "utils.common"
L1_128262 = require
L1_128262 = L1_128262("model.commands.base")
local L2_128263 = L0_128261.class, L1_128262
local L2_128263, L3_128264 = L2_128263(L1_128262), L1_128262
L3_128264 = {}
L2_128263.arguments_def = L3_128264

function L3_128264(A0_128265, A1_128266)
  local L3_128267 = L2_128263.baseclass._init, A0_128265, "bastion_rotten_cancel"
  local L4_128268 = A0_128265, "bastion_rotten_cancel", A1_128266
  L3_128267(L4_128268, "bastion_rotten_cancel", A1_128266)
  local L5_128269 = "bastion_rotten_cancel"
end

L2_128263._init = L3_128264

function L3_128264(A0_128270, A1_128271)
  local L2_128272
  L2_128272 = A1_128271.ds
  L2_128272 = L2_128272.bastion
  local L3_128273 = L2_128272:get_type_def()
  if not L3_128273 then
    local L4_128274 = log.info, "[bastion_rotten_cancel] bastion not active"
    L4_128274("[bastion_rotten_cancel] bastion not active")
    return
  end
  L4_128274 = A1_128271.ds
  L4_128274 = L4_128274.actions
  L4_128274 = L4_128274.bastion
  local L7_128277 = L4_128274:season_is_active(A1_128271.exec_time)
  if L7_128277 then
    L7_128277 = log
    L7_128277 = L7_128277.info
    L7_128277("[bastion_rotten_cancel] bastion event active")
    return
  end
  L7_128277 = L2_128272.clear_tournament
  L7_128277(L2_128272)
  local L6_128276 = L2_128272
end

L2_128263.execute_impl = L3_128264
return L2_128263
