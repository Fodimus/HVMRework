local L0_287095 = require, "utils.common"
local L0_287095, L1_287096 = L0_287095("utils.common"), "utils.common"
L1_287096 = require
local L1_287096, L2_287097 = L1_287096("window.shop.shop_currency_mixin"), "window.shop.shop_currency_mixin"
L2_287097 = require
local L2_287097, L3_287098 = L2_287097("ui.tab_page_base"), "ui.tab_page_base"
L3_287098 = require
local L3_287098, L4_287099 = L3_287098("client.context"), "client.context"
L4_287099 = L0_287095.class
local L5_287100 = L1_287096, L2_287097
local L5_287100, L6_287101 = L5_287100(L2_287097)
L4_287099 = L4_287099(L5_287100, L6_287101)

function L5_287100(A0_287102, A1_287103, A2_287104)
  log.debug("[shop_currency_tab]", A2_287104)
  local L3_287105 = L4_287099.baseclass._init, A0_287102
  local L4_287106 = A0_287102, A2_287104
  local L5_287107 = A2_287104, A1_287103
  local L6_287108 = A1_287103, "ui/shop/currency_tab_relic.layout"
  L3_287105(L4_287106, L5_287107, L6_287108, "ui/shop/currency_tab_relic.layout")
  local L7_287109 = "ui/shop/currency_tab_relic.layout"
end

L4_287099._init = L5_287100

function L5_287100(A0_287110, ...)
  local L1_287111, L2_287112, L3_287113
  L1_287111 = L4_287099.baseclass
  L1_287111 = L1_287111.on_show
  L2_287112 = A0_287110
  L3_287113 = ...
  L1_287111(L2_287112, L3_287113)
  L1_287111 = A0_287110.window
  L1_287111 = L1_287111.thread
  A0_287110.thread = L1_287111
end

L4_287099.on_show = L5_287100

function L5_287100(A0_287114)
  L4_287099.baseclass.on_hide(A0_287114)
  A0_287114:discard_resource_items()
  local L2_287115 = A0_287114.discard_resource_items
end

L4_287099.on_hide = L5_287100

function L5_287100(A0_287116)
  A0_287116:discard_resource_items()
end

L4_287099.on_close = L5_287100

function L5_287100(A0_287117)
  local L1_287118, L2_287119 = A0_287117:get_model(), A0_287117
  L2_287119 = L1_287118
  L1_287118 = L1_287118.need_refresh
  local L3_287120, L4_287121 = L3_287098.instance:server_time()
  return L1_287118(L2_287119, L3_287120, L4_287121)
end

L4_287099.get_need_notification = L5_287100
return L4_287099
