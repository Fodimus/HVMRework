local L0_139815, L4_139819 = require, "utils.common"
L0_139815 = L0_139815(L4_139819)
L4_139819 = require
L4_139819 = L4_139819("model.commands.base")
local L2_139817 = L0_139815.class, L4_139819
local L2_139817, L3_139818 = L2_139817(L4_139819), L4_139819

function L3_139818(A0_139820, A1_139821)
  local L3_139822 = L2_139817.baseclass._init, A0_139820, "twiste_choose_rewards_set"
  local L4_139823 = A0_139820, "twiste_choose_rewards_set", A1_139821
  L3_139822(L4_139823, "twiste_choose_rewards_set", A1_139821)
  local L5_139824 = "twiste_choose_rewards_set"
end

L2_139817._init = L3_139818
L3_139818 = {}
L3_139818.pack_id = {type = "number"}
L3_139818.rewards = {type = "table"}
L2_139817.arguments_def = L3_139818

function L3_139818(A0_139825, A1_139826)
  local L2_139827, L3_139828, L4_139829
  L2_139827 = A0_139825.args
  L2_139827 = L2_139827.rewards
  L3_139828 = A0_139825.args
  L3_139828 = L3_139828.pack_id
  L4_139829 = A1_139826.ds
  L4_139829 = L4_139829.actions
  L4_139829 = L4_139829.twiste_choose
  if not L4_139829:is_active(A1_139826.exec_time) then
    A0_139825.throw("action not active")
  end
  local L7_139832 = A1_139826.ds.twiste_choose.set_rewards, A1_139826.ds.twiste_choose, L2_139827, L3_139828
  local L7_139832, L8_139833 = L7_139832(A1_139826.ds.twiste_choose, L2_139827, L3_139828), A1_139826.ds.twiste_choose
  if not L7_139832 then
    L7_139832 = A0_139825.throw
    L8_139833 = "wrong rewards"
    L7_139832(L8_139833)
  end
end

L2_139817.execute_impl = L3_139818
return L2_139817
