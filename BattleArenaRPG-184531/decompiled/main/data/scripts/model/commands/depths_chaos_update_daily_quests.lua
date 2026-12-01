local L0_130354, L2_130356 = require, "utils.common"
L0_130354 = L0_130354(L2_130356)
L2_130356 = L0_130354.class
local L3_130357 = require("model.commands.base")
L2_130356 = L2_130356(L3_130357, require("model.commands.base"))
L3_130357 = {}
L2_130356.arguments_def = L3_130357

function L3_130357(A0_130358, A1_130359)
  local L3_130360 = L1_130355.baseclass._init, A0_130358, "depths_chaos_update_daily_quests"
  local L4_130361 = A0_130358, "depths_chaos_update_daily_quests", A1_130359
  L3_130360(L4_130361, "depths_chaos_update_daily_quests", A1_130359)
  local L5_130362 = "depths_chaos_update_daily_quests"
end

L2_130356._init = L3_130357

function L3_130357(A0_130363, A1_130364)
  if not A1_130364.ds.actions.depths_chaos:get_info(A1_130364.exec_time).active then
    local L2_130365 = A0_130363.throw, "depths_chaos is not active"
    L2_130365("depths_chaos is not active")
  end
  L2_130365 = A1_130364.ds
  L2_130365 = L2_130365.depths_chaos_quests
  if not L2_130365:need_reset(A1_130364.exec_time) then
    A0_130363.throw("no need update depths_chaos quests")
  end
  L2_130365:update_daily_quests(A1_130364)
  local L3_130366, L4_130367 = A1_130364.emmit_event, A1_130364, {
    name = "update_depths_chaos_daily_quests"
  }
  L3_130366(L4_130367, {
    name = "update_depths_chaos_daily_quests"
  })
  local L5_130368 = {
    name = "update_depths_chaos_daily_quests"
  }
end

L2_130356.execute_impl = L3_130357
return L2_130356
