local L0_267223 = require, "utils.common"
local L0_267223, L1_267224 = L0_267223("utils.common"), "utils.common"
L1_267224 = require
L1_267224 = L1_267224("window.chest.chest_opening_base_modal")
local L2_267225 = L0_267223.class, L1_267224
local L2_267225, L3_267226 = L2_267225(L1_267224), L1_267224
L2_267225.name = "battle_pass_chest_opening"

function L3_267226(A0_267227, ...)
  local L1_267228, L2_267229, L3_267230
  L1_267228 = L2_267225.baseclass
  L1_267228 = L1_267228._init
  L2_267229 = A0_267227
  L3_267230 = ...
  L1_267228(L2_267229, L3_267230)
  A0_267227.layout = "ui/chests/currency_opening_window.layout"
end

L2_267225._init = L3_267226

function L3_267226(A0_267231, ...)
  local L1_267232 = A0_267231.root.findWidget, A0_267231.root, "header"
  L1_267232 = L1_267232(A0_267231.root, "header")
  A0_267231.chest_pos = {
    L1_267232.absolutePosition.left + 282,
    L1_267232.absolutePosition.top + 90
  }
  L2_267225.baseclass.prepare_gui(A0_267231, ...)
  local L2_267233, L3_267234 = A0_267231.root.findWidget, A0_267231.root, "league_label"
  local L2_267233, L4_267235 = L2_267233(L3_267234, "league_label"), "league_label"
  L2_267233.visible = false
end

L2_267225.prepare_gui = L3_267226

function L3_267226(A0_267236)
  A0_267236.money_widgets = {}
  A0_267236.root:findWidget("add_crystals_label_button").visible = false
  A0_267236.root:findWidget("add_gold_label_button").visible = false
  local L1_267237, L2_267238 = A0_267236.root.findWidget, A0_267236.root, "currency_label_root"
  local L1_267237, L3_267239 = L1_267237(L2_267238, "currency_label_root"), "currency_label_root"
  L1_267237.visible = false
end

L2_267225.prepare_money_widgets = L3_267226
return L2_267225
