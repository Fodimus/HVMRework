local L0_287081 = require, "utils.common"
local L0_287081, L1_287082 = L0_287081("utils.common"), "utils.common"
L1_287082 = require
local L1_287082, L2_287083 = L1_287082("window.shop.shop_currency_mixin"), "window.shop.shop_currency_mixin"
L2_287083 = require
local L2_287083, L3_287084 = L2_287083("ui.modal_base"), "ui.modal_base"
L3_287084 = L0_287081.class
local L4_287085 = L1_287082, L2_287083
local L4_287085, L5_287086 = L4_287085(L2_287083)
L3_287084 = L3_287084(L4_287085, L5_287086)
L3_287084.name = "currency_shop_modal"

function L4_287085(A0_287087, A1_287088)
  local L2_287089 = L3_287084.baseclass._init, A0_287087
  local L3_287090 = A0_287087, A1_287088
  L2_287089(L3_287090, A1_287088)
  local L4_287091 = A1_287088
  A0_287087.layout = "ui/shop/currency_window.layout"
  L2_287089 = {L3_287090}
  L3_287090 = {}
  L3_287090.container = "_Main"
  L3_287090.layout = "ui/shop/currency_tab.layout"
  A0_287087.layout_subitems = L2_287089
end

L3_287084._init = L4_287085

function L4_287085(A0_287092, A1_287093)
  local L2_287094
  L2_287094 = A0_287092.root
  L2_287094.caption = A1_287093
end

L3_287084.set_root_caption = L4_287085
return L3_287084
