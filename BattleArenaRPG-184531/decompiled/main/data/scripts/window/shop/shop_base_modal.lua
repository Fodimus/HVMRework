local L0_286528 = require, "utils.common"
local L0_286528, L1_286529 = L0_286528("utils.common"), "utils.common"
L1_286529 = require
local L1_286529, L2_286530 = L1_286529("window.shop.shop_base_mixin"), "window.shop.shop_base_mixin"
L2_286530 = require
local L2_286530, L3_286531 = L2_286530("ui.modal_base"), "ui.modal_base"
L3_286531 = L0_286528.class
local L4_286532 = L1_286529, L2_286530
local L4_286532, L5_286533 = L4_286532(L2_286530)
L3_286531 = L3_286531(L4_286532, L5_286533)

function L4_286532(A0_286534, A1_286535)
  local L3_286536 = L3_286531.baseclass._init, A0_286534, A1_286535
  L3_286536(A0_286534, A1_286535)
  local L4_286537 = A0_286534
end

L3_286531._init = L4_286532
return L3_286531
