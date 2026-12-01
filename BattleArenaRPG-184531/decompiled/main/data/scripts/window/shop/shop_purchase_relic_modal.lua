local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.load_ui"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.relic_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.shop.shop_purchase_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.icon"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L11_1
L14_1 = L14_1(L15_1)
L14_1.name = "shop_purchase_relic_modal"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/shop/purchase_relic_window.layout"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.setup_window
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_current_count
  L1_2 = L1_2(L2_2)
  L2_2 = "#A0A0A0"
  L3_2 = TRSTR
  L3_2 = L3_2["shop.available"]
  L4_2 = " #FFFFFF"
  L5_2 = L10_1.int_to_string
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.resize
  L3_2(L4_2)
end

L14_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_relic_count
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_tag
  L4_2, L5_2 = L4_2(L5_2)
  return L1_2(L2_2, L3_2, L4_2, L5_2)
end

L14_1.get_current_count = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.get_relic_name
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_id
  L2_2, L3_2 = L2_2(L3_2)
  return L1_2(L2_2, L3_2)
end

L14_1.get_item_name = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_id
  L2_2 = L2_2(L3_2)
  L1_2.id = L2_2
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_amount_per_purchase
  L2_2 = L2_2(L3_2)
  L1_2.amount = L2_2
  L2_2 = A0_2.item_data
  L3_2 = L2_2
  L2_2 = L2_2.get_tag
  L2_2 = L2_2(L3_2)
  L1_2.tag = L2_2
  L2_2 = L7_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L14_1.setup_item = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.setup_heroes = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.get_relic_usage
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_tag
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = [[


]]
  L4_2 = L5_1.get_relic_descr
  L5_2 = A0_2.item_data
  L6_2 = L5_2
  L5_2 = L5_2.get_id
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = [[


]]
  L6_2 = "#0fe7ff"
  L7_2 = L5_1.get_relic_effect_descr
  L8_2 = A0_2.item_data
  L9_2 = L8_2
  L8_2 = L8_2.get_id
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2)
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2
  L1_2.caption = L2_2
end

L14_1.fill_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.textSize
  L2_2 = L2_2.height
  L3_2 = L1_2.size
  L3_2 = L3_2.height
  L3_2 = L2_2 - L3_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.width
  L6_2 = L1_2.height
  L6_2 = L6_2 + L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.size = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  L7_2 = L7_2 + L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "purchase_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = L5_2.top
  L8_2 = L8_2 + L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = A0_2.root
  L6_2 = L6_2.size
  L7_2 = L6_2.height
  L7_2 = L7_2 + L3_2
  L6_2.height = L7_2
  L7_2 = A0_2.root
  L7_2.size = L6_2
  L8_2 = A0_2
  L7_2 = A0_2.center_root
  L7_2(L8_2)
end

L14_1.resize = L15_1

function L15_1(A0_2)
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
  L1_2 = L5_1.colors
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
  L6_2 = L10_1.int_to_string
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

L14_1.setup_price = L15_1
return L14_1
