local L0_131360 = require, "utils.common"
local L0_131360, L1_131361 = L0_131360("utils.common"), "utils.common"
L1_131361 = require
L1_131361 = L1_131361("model.commands.base")
local L2_131362 = L0_131360.class, L1_131361
local L2_131362, L3_131363 = L2_131362(L1_131361), L1_131361
L3_131363 = {}
L2_131362.arguments_def = L3_131363

function L3_131363(A0_131364, A1_131365)
  local L3_131366 = L2_131362.baseclass._init, A0_131364, "festive_update_daily_quests"
  local L4_131367 = A0_131364, "festive_update_daily_quests", A1_131365
  L3_131366(L4_131367, "festive_update_daily_quests", A1_131365)
  local L5_131368 = "festive_update_daily_quests"
end

L2_131362._init = L3_131363

function L3_131363(A0_131369, A1_131370)
  local L2_131371
  L2_131371 = A1_131370.ds
  L2_131371 = L2_131371.actions
  L2_131371 = L2_131371.festive_event
  if not L2_131371:is_active(A1_131370.exec_time) then
    local L3_131372 = log.error, "festive daily_quests cant be update - event is over"
    L3_131372("festive daily_quests cant be update - event is over")
    return
  end
  L3_131372 = A1_131370.ds
  L3_131372 = L3_131372.festive_quests
  if not L3_131372:need_reset(A1_131370.exec_time) then
    A0_131369.throw("dnt need update")
  end
  L3_131372:update_daily_quests(A1_131370)
  local L4_131373, L5_131374 = A1_131370.emmit_event, A1_131370, {
    name = "update_festive_daily_quests"
  }
  L4_131373(L5_131374, {
    name = "update_festive_daily_quests"
  })
  local L6_131375 = {
    name = "update_festive_daily_quests"
  }
end

L2_131362.execute_impl = L3_131363
return L2_131362
