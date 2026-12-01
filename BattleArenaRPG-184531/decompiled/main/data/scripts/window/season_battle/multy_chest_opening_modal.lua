local L0_282641 = require, "utils.common"
local L0_282641, L1_282642 = L0_282641("utils.common"), "utils.common"
L1_282642 = require
L1_282642 = L1_282642("window.offers_shop.multy_chest_opening_modal")
local L2_282643 = L0_282641.class, L1_282642
local L2_282643, L3_282644 = L2_282643(L1_282642), L1_282642
L2_282643.name = "sb_multy_chest_opening"

function L3_282644(A0_282645, A1_282646, A2_282647, A3_282648)
  local L5_282649 = L2_282643.baseclass._init, A0_282645, A1_282646
  local L6_282650 = A0_282645, A1_282646, A2_282647
  local L7_282651 = A1_282646, A2_282647, A3_282648
  L5_282649(L6_282650, L7_282651, A2_282647, A3_282648)
  local L8_282652 = A2_282647
  A0_282645.layout = "ui/season_battle/multy_chest_window.layout"
end

L2_282643._init = L3_282644

function L3_282644(A0_282653)
  local L1_282654
  L1_282654 = {}
  L1_282654.gems = "add_crystals_label_button"
  L1_282654.sign_chaos = "sign_chaos_label_root"
  L1_282654.sign_order = "sign_order_label_root"
  L1_282654.sign_nature = "sign_nature_label_root"
  L1_282654.sign_darkness = "sign_darkness_label_root"
  L1_282654.sign_soul = "sign_soul_label_root"
  A0_282653.money_widgets = L1_282654
end

L2_282643.prepare_money_widgets = L3_282644
return L2_282643
