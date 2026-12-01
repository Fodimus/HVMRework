local L0_140523, L4_140527 = require, "utils.common"
L0_140523 = L0_140523(L4_140527)
L4_140527 = require
L4_140527 = L4_140527("model.commands.base")
local L2_140525 = L0_140523.class, L4_140527
local L2_140525, L3_140526 = L2_140525(L4_140527), L4_140527

function L3_140526(A0_140528, A1_140529)
  local L3_140530 = L2_140525.baseclass._init, A0_140528, "vip_cache_rewards_set"
  local L4_140531 = A0_140528, "vip_cache_rewards_set", A1_140529
  L3_140530(L4_140531, "vip_cache_rewards_set", A1_140529)
  local L5_140532 = "vip_cache_rewards_set"
end

L2_140525._init = L3_140526
L3_140526 = {}
L3_140526.rewards = {type = "table"}
L2_140525.arguments_def = L3_140526

function L3_140526(A0_140533, A1_140534)
  local L2_140535, L3_140536
  L2_140535 = A0_140533.args
  L2_140535 = L2_140535.rewards
  L3_140536 = A1_140534.ds
  L3_140536 = L3_140536.actions
  L3_140536 = L3_140536.vip_cache
  if not L3_140536:is_active(A1_140534.exec_time) then
    A0_140533.throw("action not active")
  end
  local L6_140539 = L3_140536:set_rewards(L2_140535)
  if not L6_140539 then
    L6_140539 = A0_140533.throw
    L6_140539("wrong rewards")
    local L5_140538 = "wrong rewards"
  end
end

L2_140525.execute_impl = L3_140526
return L2_140525
