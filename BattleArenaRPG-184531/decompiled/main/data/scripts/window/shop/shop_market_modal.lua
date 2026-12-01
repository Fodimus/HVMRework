local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.shop.shop_base_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)
L11_1.name = "shop_market_modal"

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "market"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/shop/market_window.layout"
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_gold_label_button"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gold_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.register_resource_ui
  L3_2 = "add_gems_label_button"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2["shop.name.market"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_auto_sell_window
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_window
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.update_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L9_2 = L8_2.category
    L10_2 = L6_1.item_category_types
    L10_2 = L10_2.exp
    if L9_2 ~= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = {}
      L11_2.item = L7_2
      L12_2 = L8_2.quality
      L12_2 = L12_2 * 1000000
      L13_2 = L7_2.item
      L14_2 = L13_2
      L13_2 = L13_2.get_amount_per_purchase
      L13_2 = L13_2(L14_2)
      L14_2 = L7_2.item
      L15_2 = L14_2
      L14_2 = L14_2.get_buy_count
      L14_2 = L14_2(L15_2)
      L13_2 = L13_2 + L14_2
      L13_2 = L13_2 * 1000
      L12_2 = L12_2 + L13_2
      L12_2 = L12_2 + L6_2
      L11_2.order = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  L5_2 = L11_1.item_comaprator
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.order
    L3_3 = A1_3.order
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2.item
    L8_2(L9_2, L10_2)
  end
  A0_2.items = L1_2
end

L11_1.sort_items = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.add_gold
  L2_2 = A0_2.gold_label
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L11_1.on_add_gold_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L11_1.on_add_gems_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gold_MouseButtonClick
  L1_2(L2_2)
end

L11_1.on_add_gold_label_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L11_1.on_add_gems_label_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L12_1
return L11_1
