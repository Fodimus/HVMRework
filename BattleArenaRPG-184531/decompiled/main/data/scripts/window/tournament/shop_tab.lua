local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.notification_popup"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.shop.shop_currency_tab"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L3_1 = require
L4_1 = "window.chest.coins_chests_modal"
L3_1 = L3_1(L4_1)
L2_1.name = "tournament_shop_tab"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "tournament"
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.currency_popup
    if not L1_2 then
      L1_2 = A0_2.window
      L2_2 = L1_1
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/common/baloon_title.layout"
      L6_2 = ""
      L7_2 = A0_2.root
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L4_2 = {}
      L4_2.resizable = true
      L2_2 = L2_2(L3_2, L4_2)
      L1_2.currency_popup = L2_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L1_2 = A0_2.window
  if L1_2 then
    L1_2 = A0_2.window
    L2_2 = L1_2
    L1_2 = L1_2.update_dots
    L1_2(L2_2)
  end
end

L2_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.fill_items = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L3_1
  L2_2 = "tournament_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L2_1.on_resource_panel_MouseButtonClick = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1
  L2_2 = "tournament_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L2_1.on_add_currency_MouseButtonClick = L4_1

function L4_1(A0_2, A1_2)
end

L2_1.update_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L2_1.on_show_modal = L4_1
return L2_1
