local L0_140590, L5_140595 = require, "utils.common"
L0_140590 = L0_140590(L5_140595)
L5_140595 = require
local L5_140595, L2_140592 = L5_140595("model.commands.base"), "model.commands.base"
L2_140592 = require
L2_140592 = L2_140592("model.defs")
local L3_140593 = L0_140590.class, L5_140595
local L3_140593, L4_140594 = L3_140593(L5_140595), L5_140595

function L4_140594(A0_140596, A1_140597)
  local L3_140598 = L3_140593.baseclass._init, A0_140596, "waterfall_offer_set"
  local L4_140599 = A0_140596, "waterfall_offer_set", A1_140597
  L3_140598(L4_140599, "waterfall_offer_set", A1_140597)
  local L5_140600 = "waterfall_offer_set"
end

L3_140593._init = L4_140594
L4_140594 = {}
L4_140594.offer_type = {type = "string"}
L4_140594.variant = {type = "number"}
L3_140593.arguments_def = L4_140594

function L4_140594(A0_140601, A1_140602)
  local L2_140603, L3_140604, L4_140605
  L2_140603 = A0_140601.args
  L2_140603 = L2_140603.offer_type
  L3_140604 = A0_140601.args
  L3_140604 = L3_140604.variant
  L4_140605 = A1_140602.ds
  L4_140605 = L4_140605.waterfall_offer
  L4_140605 = L4_140605[L2_140603]
  local L7_140608 = L4_140605:is_active(A1_140602.exec_time)
  if not L7_140608 then
    L7_140608 = A0_140601.throw
    L7_140608("action not active")
  end
  L7_140608 = L4_140605.get_rewards
  local L7_140608, L6_140607 = L7_140608(L4_140605)
  if not L6_140607[L3_140604] then
  end
  local L8_140609, L9_140610 = L6_140607[L3_140604], L4_140605.set_donate_info, L4_140605, {reward_id = L3_140604}
  L9_140610(L4_140605, {reward_id = L3_140604})
  local L10_140611 = L4_140605
end

L3_140593.execute_impl = L4_140594
return L3_140593
