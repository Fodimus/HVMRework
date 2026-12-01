local L0_134232 = require, "utils.common"
local L0_134232, L1_134233 = L0_134232("utils.common"), "utils.common"
L1_134233 = require
local L1_134233, L2_134234 = L1_134233("model.commands.base"), "model.commands.base"
L2_134234 = require
L2_134234 = L2_134234("model.constants")
local L3_134235 = L0_134232.class, L1_134233
local L3_134235, L4_134236 = L3_134235(L1_134233), L1_134233
L4_134236 = {}
L4_134236.id = "number"
L3_134235.arguments_def = L4_134236

function L4_134236(A0_134237, A1_134238)
  local L3_134239 = L3_134235.baseclass._init, A0_134237, "restart_festive_quest"
  local L4_134240 = A0_134237, "restart_festive_quest", A1_134238
  L3_134239(L4_134240, "restart_festive_quest", A1_134238)
  local L5_134241 = "restart_festive_quest"
end

L3_134235._init = L4_134236

function L4_134236(A0_134242, A1_134243)
  local L2_134244
  L2_134244 = A1_134243.ds
  L2_134244 = L2_134244.actions
  L2_134244 = L2_134244.festive_event
  local L3_134245 = L2_134244.get_info, L2_134244, A1_134243.exec_time
  L3_134245 = L3_134245(L2_134244, A1_134243.exec_time)
  if not L3_134245.active then
    local L4_134246 = A0_134242.throw, "event action not active"
    L4_134246("event action not active")
  end
  L4_134246 = A1_134243.ds
  L4_134246 = L4_134246.festive_quests
  if L4_134246:need_reset(A1_134243.exec_time) then
    log.info("festive quests need restart")
    return
  end
  local L5_134247 = L4_134246.get, L4_134246, A0_134242.args
  L5_134247 = L5_134247(L4_134246, A0_134242.args.id)
  if L5_134247.state ~= L2_134234.quest_state.taken then
    A0_134242.throw("quest not completed")
  end
  local L6_134248, L7_134249 = L4_134246.try_add_quest, L4_134246, A0_134242.args
  L6_134248(L7_134249, A0_134242.args.id)
  local L8_134250 = A0_134242.args.id
end

L3_134235.execute_impl = L4_134236
return L3_134235
