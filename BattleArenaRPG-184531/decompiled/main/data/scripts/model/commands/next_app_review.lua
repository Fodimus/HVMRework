local L0_132830, L4_132834 = require, "utils.common"
L0_132830 = L0_132830(L4_132834)
L4_132834 = require
L4_132834 = L4_132834("model.commands.base")
local L2_132832 = L0_132830.class, L4_132834
local L2_132832, L3_132833 = L2_132832(L4_132834), L4_132834
L3_132833 = {}
L3_132833.next_time = {type = "int"}
L2_132832.arguments_def = L3_132833

function L3_132833(A0_132835, A1_132836)
  local L3_132837 = L2_132832.baseclass._init, A0_132835, "next_app_review"
  local L4_132838 = A0_132835, "next_app_review", A1_132836
  L3_132837(L4_132838, "next_app_review", A1_132836)
  local L5_132839 = "next_app_review"
end

L2_132832._init = L3_132833

function L3_132833(A0_132840, A1_132841)
  local L2_132842, L3_132843
  L2_132842 = A1_132841.ds
  L2_132842 = L2_132842.user
  L2_132842 = L2_132842.stats
  L3_132843 = A0_132840.args
  L3_132843 = L3_132843.next_time
  L2_132842.next_review_time = L3_132843
end

L2_132832.execute_impl = L3_132833
return L2_132832
