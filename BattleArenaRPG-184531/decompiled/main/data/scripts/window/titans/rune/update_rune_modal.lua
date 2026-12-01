local L0_295651 = require, "utils.common"
local L0_295651, L1_295652 = L0_295651("utils.common"), "utils.common"
L1_295652 = require
local L1_295652, L2_295653 = L1_295652("window.rune.update_rune_modal"), "window.rune.update_rune_modal"
L2_295653 = require
local L2_295653, L3_295654 = L2_295653("window.titans.rune.up_level_tab"), "window.titans.rune.up_level_tab"
L3_295654 = require
local L3_295654, L4_295655 = L3_295654("window.titans.rune.up_rank_tab"), "window.titans.rune.up_rank_tab"
L4_295655 = require
local L4_295655, L5_295656 = L4_295655("window.titans.rune.sell_tab"), "window.titans.rune.sell_tab"
L5_295656 = require
L5_295656 = L5_295656("model.defs")
local L6_295657 = L0_295651.class, L1_295652
local L6_295657, L7_295658 = L6_295657(L1_295652), L1_295652
L6_295657.parent_visible = true
L6_295657.name = "update_rune"

function L7_295658(A0_295659, A1_295660, A2_295661)
  L6_295657.baseclass.baseclass._init(A0_295659)
  local L3_295662 = A0_295659.update_rune_data, A0_295659, A1_295660.id
  L3_295662(A0_295659, A1_295660.id, A1_295660.level)
  local L6_295665 = A0_295659
  A0_295659.layout = "ui/rune/update_rune_window.layout"
  A0_295659._time = 0
  L3_295662 = {}
  L6_295665 = L2_295653
  L6_295665 = L6_295665(A0_295659)
  L3_295662.level = L6_295665
  L6_295665 = L3_295654
  L6_295665 = L6_295665(A0_295659)
  L3_295662.rank = L6_295665
  L6_295665 = L4_295655
  local L6_295665, L5_295664 = L6_295665(A0_295659), A0_295659
  L3_295662.sell = L6_295665
  A0_295659.tabs = L3_295662
  A0_295659.active_tab = A2_295661
end

L6_295657._init = L7_295658

function L7_295658(A0_295666, A1_295667, A2_295668)
  local L3_295669, L4_295670, L5_295671
  L3_295669 = L5_295656.titans_runes
  L3_295669 = L3_295669.by_id
  L3_295669 = L3_295669[A1_295667]
  L4_295670 = L5_295656.titans_runes_rank_up
  L4_295670 = L4_295670.by_id
  L5_295671 = L3_295669.quality
  L4_295670 = L4_295670[L5_295671]
  L4_295670 = L4_295670.max_level
  L5_295671 = {}
  L5_295671.id = A1_295667
  L5_295671.level = A2_295668
  L5_295671.def = L3_295669
  L5_295671.max_level = L4_295670
  A0_295666._rune_data = L5_295671
end

L6_295657.update_rune_data = L7_295658
return L6_295657
