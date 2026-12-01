local L0_134268 = require, "utils.common"
local L0_134268, L1_134269 = L0_134268("utils.common"), "utils.common"
L1_134269 = require
L1_134269 = L1_134269("model.commands.base")
local L2_134270 = L0_134268.class, L1_134269
local L2_134270, L3_134271 = L2_134270(L1_134269), L1_134269
L3_134271 = {}
L2_134270.arguments_def = L3_134271

function L3_134271(A0_134272, A1_134273)
  local L3_134274 = L2_134270.baseclass._init, A0_134272, "rewards_road_collect_reward"
  local L4_134275 = A0_134272, "rewards_road_collect_reward", A1_134273
  L3_134274(L4_134275, "rewards_road_collect_reward", A1_134273)
  local L5_134276 = "rewards_road_collect_reward"
end

L2_134270._init = L3_134271

function L3_134271(A0_134277, A1_134278)
  local L2_134279
  L2_134279 = A1_134278.ds
  L2_134279 = L2_134279.actions
  L2_134279 = L2_134279.rewards_road
  local L3_134280 = L2_134279.get_info, L2_134279, A1_134278.exec_time
  L3_134280 = L3_134280(L2_134279, A1_134278.exec_time)
  if not L3_134280.active then
    A0_134277.throw("rewards_road action not active")
  end
  local L4_134281, L5_134282 = L2_134279.collect_reward, L2_134279, A1_134278
  local L6_134283 = A1_134278, A0_134277
  L4_134281(L5_134282, L6_134283, A0_134277)
  local L7_134284 = A0_134277
end

L2_134270.execute_impl = L3_134271
return L2_134270
