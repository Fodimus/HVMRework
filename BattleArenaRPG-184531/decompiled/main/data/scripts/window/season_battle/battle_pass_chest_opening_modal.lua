local L0_282443 = require, "utils.common"
local L0_282443, L1_282444 = L0_282443("utils.common"), "utils.common"
L1_282444 = require
L1_282444 = L1_282444("window.chest.chest_opening_base_modal")
local L2_282445 = L0_282443.class, L1_282444
local L2_282445, L3_282446 = L2_282445(L1_282444), L1_282444
L2_282445.name = "battle_pass_chest_opening"

function L3_282446(A0_282447, ...)
  local L1_282448, L2_282449, L3_282450
  L1_282448 = L2_282445.baseclass
  L1_282448 = L1_282448._init
  L2_282449 = A0_282447
  L3_282450 = ...
  L1_282448(L2_282449, L3_282450)
  A0_282447.layout = "ui/chests/skin_coins_opening_window.layout"
end

L2_282445._init = L3_282446

function L3_282446(A0_282451, ...)
  local L4_282455 = A0_282451.root.findWidget
  local L2_282453 = A0_282451.root, "header"
  local L4_282455, L3_282454 = L4_282455(L2_282453, "header"), "header"
  L2_282453 = {
    L3_282454,
    L4_282455.absolutePosition.top + 90
  }
  L3_282454 = L4_282455.absolutePosition
  L3_282454 = L3_282454.left
  L3_282454 = L3_282454 + 282
  A0_282451.chest_pos = L2_282453
  L2_282453 = L2_282445.baseclass
  L2_282453 = L2_282453.prepare_gui
  L3_282454 = A0_282451
  L2_282453(L3_282454, ...)
end

L2_282445.prepare_gui = L3_282446

function L3_282446(A0_282456)
  local L1_282457
  L1_282457 = {}
  L1_282457.gems = "add_crystals_label_button"
  L1_282457.sign_chaos = "sign_chaos_label_root"
  L1_282457.sign_order = "sign_order_label_root"
  L1_282457.sign_nature = "sign_nature_label_root"
  L1_282457.sign_darkness = "sign_darkness_label_root"
  L1_282457.sign_soul = "sign_soul_label_root"
  A0_282456.money_widgets = L1_282457
end

L2_282445.prepare_money_widgets = L3_282446
return L2_282445
