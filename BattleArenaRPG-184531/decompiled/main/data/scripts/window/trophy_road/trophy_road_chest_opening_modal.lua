local L0_303825 = require, "utils.common"
local L0_303825, L1_303826 = L0_303825("utils.common"), "utils.common"
L1_303826 = require
L1_303826 = L1_303826("window.chest.chest_opening_base_modal")
local L2_303827 = L0_303825.class, L1_303826
local L2_303827, L3_303828 = L2_303827(L1_303826), L1_303826
L2_303827.name = "trophy_road_chest_opening"

function L3_303828(A0_303829, ...)
  local L1_303830, L2_303831, L3_303832
  L1_303830 = L2_303827.baseclass
  L1_303830 = L1_303830._init
  L2_303831 = A0_303829
  L3_303832 = ...
  L1_303830(L2_303831, L3_303832)
  A0_303829.layout = "ui/chests/currency_opening_window.layout"
end

L2_303827._init = L3_303828

function L3_303828(A0_303833, ...)
  local L4_303837 = A0_303833.root.findWidget
  local L2_303835 = A0_303833.root, "header"
  local L4_303837, L3_303836 = L4_303837(L2_303835, "header"), "header"
  L2_303835 = {
    L3_303836,
    L4_303837.absolutePosition.top + 90
  }
  L3_303836 = L4_303837.absolutePosition
  L3_303836 = L3_303836.left
  L3_303836 = L3_303836 + 282
  A0_303833.chest_pos = L2_303835
  L2_303835 = L2_303827.baseclass
  L2_303835 = L2_303835.prepare_gui
  L3_303836 = A0_303833
  L2_303835(L3_303836, ...)
end

L2_303827.prepare_gui = L3_303828

function L3_303828(A0_303838)
  local L1_303839
  L1_303839 = {}
  L1_303839.gold = "add_gold_label_button"
  L1_303839.gems = "add_crystals_label_button"
  L1_303839.arena_coins = "currency_label_root"
  A0_303838.money_widgets = L1_303839
end

L2_303827.prepare_money_widgets = L3_303828
return L2_303827
