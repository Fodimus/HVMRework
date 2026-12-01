local L0_134251 = require, "utils.common"
local L0_134251, L1_134252 = L0_134251("utils.common"), "utils.common"
L1_134252 = require
L1_134252 = L1_134252("model.commands.base")
local L2_134253 = L0_134251.class, L1_134252
local L2_134253, L3_134254 = L2_134253(L1_134252), L1_134252
L3_134254 = {}
L2_134253.arguments_def = L3_134254

function L3_134254(A0_134255, A1_134256)
  local L3_134257 = L2_134253.baseclass._init, A0_134255, "rewards_path_collect_reward"
  local L4_134258 = A0_134255, "rewards_path_collect_reward", A1_134256
  L3_134257(L4_134258, "rewards_path_collect_reward", A1_134256)
  local L5_134259 = "rewards_path_collect_reward"
end

L2_134253._init = L3_134254

function L3_134254(A0_134260, A1_134261)
  local L2_134262
  L2_134262 = A1_134261.ds
  L2_134262 = L2_134262.actions
  L2_134262 = L2_134262.rewards_path
  local L3_134263 = L2_134262.get_info, L2_134262, A1_134261.exec_time
  L3_134263 = L3_134263(L2_134262, A1_134261.exec_time)
  if not L3_134263.active then
    A0_134260.throw("rewards_path action not active")
  end
  local L4_134264, L5_134265 = L2_134262.collect_reward, L2_134262, A1_134261
  local L6_134266 = A1_134261, A0_134260
  L4_134264(L5_134265, L6_134266, A0_134260)
  local L7_134267 = A0_134260
end

L2_134253.execute_impl = L3_134254
return L2_134253
