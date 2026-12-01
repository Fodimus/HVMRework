local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.shop.shop_purchase_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L4_1
L6_1 = L6_1(L7_1)
L6_1.name = "shop_purchase_festive_modal"

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L6_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.layout = "ui/shop/purchase_festive_window.layout"
  A0_2._reskin = A3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  L3_2 = L1_2
  L2_2 = L1_2.get_element_count
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_id
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L6_1.get_current_count = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = TRSTR
  L2_2 = "festive_element."
  L3_2 = A0_2._reskin
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

L6_1.get_item_name = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  L3_2 = L1_2
  L2_2 = L1_2.get_element_state
  L4_2 = L1_1.instance
  L5_2 = A0_2.item_data
  L6_2 = L5_2
  L5_2 = L5_2.get_id
  L5_2 = L5_2(L6_2)
  L6_2 = 0
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A0_2._reskin
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/guild/festive_event/element_item_drop.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "item_container"
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L4_2[1]
  L5_2 = L5_1.fill_festive_element
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = "element_"
  L9_2 = A0_2.item_data
  L10_2 = L9_2
  L9_2 = L9_2.get_id
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.name = L8_2
  L7_2.reskin = L3_2
  L7_2.amount = 1
  L8_2 = {}
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "x_value"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "notification"
  L5_2 = L5_2(L6_2, L7_2)
  if L2_2 then
    L5_2.visible = true
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = "nx_common_"
    L9_2 = L2_2
    L10_2 = "_dot"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2(L7_2, L8_2)
  else
    L5_2.visible = false
  end
end

L6_1.setup_item = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.setup_heroes = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._reskin
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "descr_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "festive_element.descr."
  L5_2 = L1_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "amount_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["inventory.available"]
  L4_2 = " "
  L5_2 = L3_1.int_to_string
  L7_2 = A0_2
  L6_2 = A0_2.get_current_count
  L6_2, L7_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2)
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L6_1.fill_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.item_data
  L2_2 = L1_2
  L1_2 = L1_2.can_afford
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = ""
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = L2_1.colors
  L1_2 = L1_2.insufficient
  ::lbl_11::
  L2_2 = "icon_"
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_currency_name
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 .. L3_2
  L3_2 = TRSTR
  L3_2 = L3_2["shop.purchase"]
  L4_2 = " "
  L5_2 = L1_2
  L6_2 = L3_1.int_to_string
  L7_2 = A0_2.item_data
  L8_2 = L7_2
  L7_2 = L7_2.get_price
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "#ffffff"
  L8_2 = TRSTR
  L8_2 = L8_2[L2_2]
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "purchase"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
end

L6_1.setup_price = L7_1
return L6_1
