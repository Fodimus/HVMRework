local L0_132796 = require, "utils.common"
local L0_132796, L1_132797 = L0_132796("utils.common"), "utils.common"
L1_132797 = require
local L1_132797, L2_132798 = L1_132797("model.commands.base"), "model.commands.base"
L2_132798 = require
L2_132798 = L2_132798("model.defs")
local L3_132799 = L0_132796.class, L1_132797
local L3_132799, L4_132800 = L3_132799(L1_132797), L1_132797

function L4_132800(A0_132801, A1_132802)
  local L3_132803 = L3_132799.baseclass._init, A0_132801, "money_box_newbie_set_buy_point"
  local L4_132804 = A0_132801, "money_box_newbie_set_buy_point", A1_132802
  L3_132803(L4_132804, "money_box_newbie_set_buy_point", A1_132802)
  local L5_132805 = "money_box_newbie_set_buy_point"
end

L3_132799._init = L4_132800
L4_132800 = {}
L3_132799.arguments_def = L4_132800

function L4_132800(A0_132806, A1_132807)
  local L2_132808
  L2_132808 = A1_132807.ds
  L2_132808 = L2_132808.actions
  L2_132808 = L2_132808.money_box_newbie
  local L3_132809 = L2_132808.get_info, L2_132808, A1_132807.exec_time
  L3_132809 = L3_132809(L2_132808, A1_132807.exec_time)
  if not L3_132809.active then
    A0_132806.throw("action not active")
  end
  local L4_132810, L5_132811 = L2_132808.set_buy_point, L2_132808, A0_132806
  L4_132810(L5_132811, A0_132806)
  local L6_132812 = A0_132806
end

L3_132799.execute_impl = L4_132800
return L3_132799
