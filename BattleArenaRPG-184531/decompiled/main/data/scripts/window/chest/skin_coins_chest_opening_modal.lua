local L0_232450 = require, "utils.common"
local L0_232450, L1_232451 = L0_232450("utils.common"), "utils.common"
L1_232451 = require
L1_232451 = L1_232451("window.chest.shop_chest_opening_modal")
local L2_232452 = L0_232450.class, L1_232451
local L2_232452, L3_232453 = L2_232452(L1_232451), L1_232451
L2_232452.name = "shop_chest_opening"

function L3_232453(A0_232454, ...)
  local L1_232455, L2_232456, L3_232457
  L1_232455 = L2_232452.baseclass
  L1_232455 = L1_232455._init
  L2_232456 = A0_232454
  L3_232457 = ...
  L1_232455(L2_232456, L3_232457)
  A0_232454.layout = "ui/chests/skin_coins_opening_window.layout"
  A0_232454.mechanics = "shop_chest"
end

L2_232452._init = L3_232453

function L3_232453(A0_232458)
  local L1_232459
  L1_232459 = {}
  L1_232459.gems = "add_crystals_label_button"
  L1_232459.sign_chaos = "sign_chaos_label_root"
  L1_232459.sign_order = "sign_order_label_root"
  L1_232459.sign_nature = "sign_nature_label_root"
  L1_232459.sign_darkness = "sign_darkness_label_root"
  L1_232459.sign_soul = "sign_soul_label_root"
  A0_232458.money_widgets = L1_232459
end

L2_232452.prepare_money_widgets = L3_232453
return L2_232452
