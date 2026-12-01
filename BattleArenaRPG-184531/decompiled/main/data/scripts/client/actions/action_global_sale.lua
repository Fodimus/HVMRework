local L0_83687, L2_83689 = require, "utils.common"
L0_83687 = L0_83687(L2_83689)
L2_83689 = L0_83687.class
local L3_83690 = require("client.actions.action_with_btn")
L2_83689 = L2_83689(L3_83690, require("client.actions.action_with_btn"))
L2_83689.main_btn_layout = "ui/main/action_icon.layout"
L2_83689.priority = 0.6

function L3_83690(A0_83691)
  local L2_83692 = L1_83688.baseclass._init, A0_83691, "global_sale"
  L2_83692(A0_83691, "global_sale")
  local L3_83693 = A0_83691
end

L2_83689._init = L3_83690

function L3_83690(A0_83694)
  local L3_83697 = L1_83688.baseclass.get
  local L3_83697, L2_83696 = L3_83697(A0_83694), A0_83694
  L2_83696 = L3_83697.def
  L2_83696 = L2_83696.postfix
  L3_83697.override_title = TRSTR["global_sale.title_" .. L2_83696]
  local L4_83698 = TRSTR, "global_sale.descr_", L2_83696
  local L5_83699 = "global_sale.descr_" .. L2_83696
  L4_83698 = L4_83698[L5_83699]
  L3_83697.override_text = L4_83698
  return L3_83697
end

L2_83689.get = L3_83690

function L3_83690(A0_83700)
  local L1_83701 = A0_83700:get()
  if L1_83701.active then
    local L2_83702 = require("window.actions.global_sale.modal")()
    L2_83702:show()
    local L3_83703, L4_83704 = L2_83702.show, L2_83702
  end
end

L2_83689.on_click = L3_83690

function L3_83690(A0_83705)
  local L1_83706, L2_83707 = A0_83705:get(), A0_83705
  L2_83707 = L1_83706.active
  return L2_83707
end

L2_83689.need_show_btn = L3_83690
return L2_83689
