local L0_138604, L5_138609 = require, "utils.common"
L0_138604 = L0_138604(L5_138609)
L5_138609 = require
local L5_138609, L2_138606 = L5_138609("model.commands.base"), "model.commands.base"
L2_138606 = require
L2_138606 = L2_138606("model.constants")
local L3_138607 = L0_138604.class, L5_138609
local L3_138607, L4_138608 = L3_138607(L5_138609), L5_138609
L4_138608 = {}
L4_138608.cost = {type = "number"}
L4_138608.currency = {type = "string"}
L3_138607.arguments_def = L4_138608

function L4_138608(A0_138610, A1_138611)
  local L3_138612 = L3_138607.baseclass._init, A0_138610, "take_pay"
  local L4_138613 = A0_138610, "take_pay", A1_138611
  L3_138612(L4_138613, "take_pay", A1_138611)
  local L5_138614 = "take_pay"
end

L3_138607._init = L4_138608

function L4_138608(A0_138615, A1_138616)
  local L2_138617, L3_138618
  L2_138617 = A0_138615.args
  L2_138617 = L2_138617.cost
  L3_138618 = A0_138615.args
  L3_138618 = L3_138618.currency
  A0_138615.assert(0 < L2_138617, "cost must be greater then zero")
  A0_138615.assert(L2_138606.currency[L3_138618], "unknown currency")
  local L4_138619, L5_138620 = A1_138616.ds.user.spend_currency, A1_138616.ds.user, L2_138606.currency
  local L6_138621 = L2_138606.currency[L3_138618], L2_138617
  local L7_138622 = L2_138617, A0_138615
  L4_138619(L5_138620, L6_138621, L7_138622, A0_138615)
  local L8_138623 = A0_138615
end

L3_138607.execute_impl = L4_138608
return L3_138607
