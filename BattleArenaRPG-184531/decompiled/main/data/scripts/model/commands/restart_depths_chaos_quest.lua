local L0_134213, L4_134217 = require, "utils.common"
L0_134213 = L0_134213(L4_134217)
L4_134217 = require
local L4_134217, L2_134215 = L4_134217("model.constants"), "model.constants"
L2_134215 = require
local L2_134215, L3_134216 = L2_134215("model.defs"), "model.defs"
L3_134216 = L0_134213.class
local L5_134218 = require("model.commands.base")
L3_134216 = L3_134216(L5_134218, require("model.commands.base"))
L5_134218 = {}
L5_134218.id = "number"
L3_134216.arguments_def = L5_134218

function L5_134218(A0_134219, A1_134220)
  local L3_134221 = L3_134216.baseclass._init, A0_134219, "restart_depths_chaos_quest"
  local L4_134222 = A0_134219, "restart_depths_chaos_quest", A1_134220
  L3_134221(L4_134222, "restart_depths_chaos_quest", A1_134220)
  local L5_134223 = "restart_depths_chaos_quest"
end

L3_134216._init = L5_134218

function L5_134218(A0_134224, A1_134225)
  if not A1_134225.ds.actions.depths_chaos:is_active(A1_134225.exec_time) then
    local L2_134226 = A0_134224.throw, "depths_chaos is not active"
    L2_134226("depths_chaos is not active")
  end
  L2_134226 = A1_134225.ds
  L2_134226 = L2_134226.depths_chaos_quests
  local L3_134227 = L2_134226.need_reset, L2_134226, A1_134225.exec_time
  L3_134227 = L3_134227(L2_134226, A1_134225.exec_time)
  if L3_134227 then
    return
  end
  L3_134227 = L2_134215.depths_chaos_quests
  L3_134227 = L3_134227.by_id
  L3_134227 = L3_134227[A0_134224.args.id]
  if not L3_134227 or L3_134227.disabled then
    A0_134224.throw("depths_chaos quest is not available")
  end
  local L4_134228 = L2_134226.get, L2_134226, A0_134224.args
  L4_134228 = L4_134228(L2_134226, A0_134224.args.id)
  if L4_134228.show_id == 0 or L4_134228.state ~= L1_134214.quest_state.taken then
    A0_134224.throw("quest not completed")
  end
  local L5_134229, L6_134230 = L2_134226.try_add_quest, L2_134226, A0_134224.args
  L5_134229(L6_134230, A0_134224.args.id)
  local L7_134231 = A0_134224.args.id
end

L3_134216.execute_impl = L5_134218
return L3_134216
