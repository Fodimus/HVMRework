local L0_131627 = require, "utils.common"
local L0_131627, L1_131628 = L0_131627("utils.common"), "utils.common"
L1_131628 = require
L1_131628 = L1_131628("model.commands.base")
local L2_131629 = L0_131627.class, L1_131628
local L2_131629, L3_131630 = L2_131629(L1_131628), L1_131628
L3_131630 = {}
L2_131629.arguments_def = L3_131630

function L3_131630(A0_131631, A1_131632)
  local L3_131633 = L2_131629.baseclass._init, A0_131631, "generate_weekly_hero"
  local L4_131634 = A0_131631, "generate_weekly_hero", A1_131632
  L3_131633(L4_131634, "generate_weekly_hero", A1_131632)
  local L5_131635 = "generate_weekly_hero"
end

L2_131629._init = L3_131630

function L3_131630(A0_131636, A1_131637)
  local L2_131638
  L2_131638 = A1_131637.ds
  L2_131638 = L2_131638.user
  L2_131638 = L2_131638.weekly_hero
  if not L2_131638:is_enabled() then
    A0_131636.throw("weekly offer disabled")
  end
  if not L2_131638:need_generate(A1_131637.exec_time) then
    A0_131636.throw("week is not over")
  end
  local L3_131639, L4_131640 = L2_131638.generate_new_hero, L2_131638, A1_131637
  local L5_131641 = A1_131637, A1_131637.exec_time
  L3_131639(L4_131640, L5_131641, A1_131637.exec_time)
  local L6_131642 = A1_131637.exec_time
end

L2_131629.execute_impl = L3_131630
return L2_131629
