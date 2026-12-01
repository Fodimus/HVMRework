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
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.shop.shop_purchase_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.icon"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.item_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L10_1
L14_1 = L14_1(L15_1)
L14_1.name = "shop_purchase_collection_modal"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/shop/purchase_collection_window.layout"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.collection
  L2_2 = L1_2
  L1_2 = L1_2.get_card_count
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L14_1.get_current_count = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = TRSTR
  L1_2 = L1_2.collection_item
  L2_2 = " "
  L3_2 = TRSTR
  L4_2 = "collection_short."
  L5_2 = A0_2.item_data
  L6_2 = L5_2
  L5_2 = L5_2.get_def
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.collection_id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L14_1.get_item_name = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.collection
  L2_2 = L1_2
  L1_2 = L1_2.get_card_state
  L3_2 = L4_1.instance
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_id
  L4_2 = L4_2(L5_2)
  L5_2 = 0
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = L2_2.current_season
  if L2_2 then
    L3_2 = L2_2.card_reskin
    if L3_2 then
      goto lbl_27
    end
  end
  L3_2 = nil
  ::lbl_27::
  L4_2 = L13_1.fill_collection_item
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A0_2.item_data
  L8_2 = L7_2
  L7_2 = L7_2.get_id
  L7_2 = L7_2(L8_2)
  L6_2.id = L7_2
  L6_2.available = true
  L6_2.status = L1_2
  L6_2.reskin = L3_2
  L4_2(L5_2, L6_2)
end

L14_1.setup_item = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.setup_heroes = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "collection."
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.collection_id
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "amount_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.available"]
  L3_2 = " "
  L4_2 = L9_1.int_to_string
  L6_2 = A0_2
  L5_2 = A0_2.get_current_count
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L14_1.fill_info = L15_1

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
  L6_2 = L9_1.int_to_string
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
