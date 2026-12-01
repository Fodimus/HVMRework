local L0_283649 = require, "utils.common"
local L0_283649, L1_283650 = L0_283649("utils.common"), "utils.common"
L1_283650 = require
L1_283650 = L1_283650("window.chest.chest_opening_base_modal")
local L2_283651 = L0_283649.class, L1_283650
local L2_283651, L3_283652 = L2_283651(L1_283650), L1_283650
L2_283651.name = "season_battle_safe_opening"

function L3_283652(A0_283653, ...)
  local L1_283654, L2_283655, L3_283656
  L1_283654 = L2_283651.baseclass
  L1_283654 = L1_283654._init
  L2_283655 = A0_283653
  L3_283656 = ...
  L1_283654(L2_283655, L3_283656)
  A0_283653.layout = "ui/season_battle/safe_opening_window.layout"
end

L2_283651._init = L3_283652

function L3_283652(A0_283657, ...)
  local L4_283661 = A0_283657.root.findWidget
  local L2_283659 = A0_283657.root, "header"
  local L4_283661, L3_283660 = L4_283661(L2_283659, "header"), "header"
  L2_283659 = {
    L3_283660,
    L4_283661.absolutePosition.top + 90
  }
  L3_283660 = L4_283661.absolutePosition
  L3_283660 = L3_283660.left
  L3_283660 = L3_283660 + 282
  A0_283657.chest_pos = L2_283659
  L2_283659 = L2_283651.baseclass
  L2_283659 = L2_283659.prepare_gui
  L3_283660 = A0_283657
  L2_283659(L3_283660, ...)
end

L2_283651.prepare_gui = L3_283652
return L2_283651
