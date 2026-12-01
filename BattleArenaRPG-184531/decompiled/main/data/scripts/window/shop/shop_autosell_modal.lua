local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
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
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.scene_manager"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "shop_autosell_modal"
L13_1.parent_visible = true

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/shop/autosell_window.layout"
  A0_2.items = A1_2
  A0_2.category = A2_2
  A0_2.was_sell = nil
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = 0
  L2_2 = ""
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.count
    L9_2 = L7_2.def
    L9_2 = L9_2.sell_price
    L8_2 = L8_2 * L9_2
    L1_2 = L1_2 + L8_2
  end
  L3_2 = TRSTR
  L2_2 = L3_2.icon_gold
  A0_2.resource = "gold"
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.currency
  L3_2 = L3_2.gold
  A0_2.currency_icon = L3_2
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["shop.sell_price_format"]
  L6_2 = L10_1.int_to_string
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L4_2.price = L6_2
  L4_2.currency = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "deal_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = A0_2.items
  L5_2.items_list = L6_2
  L5_2.window = A0_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.items_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L5_2.getItemsCount = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L5_2.getItemData = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/shop/sell_item_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L5_2.createWidget = L6_2
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = L7_1.fill_layout
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_container"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = {}
    L7_3 = A2_3.id
    L6_3.id = L7_3
    L7_3 = A2_3.count
    L6_3.amount = L7_3
    L4_3(L5_3, L6_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "item_name"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L6_1.get_item_name
    L6_3 = A2_3.id
    L5_3 = L5_3(L6_3)
    L4_3.caption = L5_3
  end
  
  L5_2.updateWidget = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
  end
  
  L5_2.onItemClick = L6_2
  L4_2.delegate = L5_2
end

L13_1.on_show = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L3_2 = 0
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_1.sell_item
    L11_2 = {}
    L12_2 = L9_2.def
    L12_2 = L12_2.id
    L11_2.item_id = L12_2
    L12_2 = L9_2.count
    L11_2.count = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = L5_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.execute_drop
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = L6_1.spent_items_stat
      L13_2 = {}
      L14_2 = {}
      L15_2 = L9_2.def
      L15_2 = L15_2.id
      L14_2.id = L15_2
      L15_2 = L9_2.count
      L14_2.amount = L15_2
      L13_2[1] = L14_2
      L14_2 = {}
      L15_2 = "sell_item_shop"
      L14_2[1] = L15_2
      L12_2(L13_2, L14_2)
      L12_2 = L10_2.currency_received
      L3_2 = L3_2 + L12_2
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.receive
      L14_2 = {}
      L15_2 = L9_1.currency
      L15_2 = L15_2._tostring
      L16_2 = L10_2.sell_currency
      L15_2 = L15_2[L16_2]
      L14_2.currency = L15_2
      L15_2 = L10_2.currency_received
      L14_2.amount = L15_2
      L15_2 = {}
      L16_2 = "sell_item_shop"
      L17_2 = L9_2.def
      L17_2 = L17_2.id
      L15_2.item = L17_2
      L15_2[1] = L16_2
      L14_2.mechanics = L15_2
      L15_2 = L5_1.instance
      L15_2 = L15_2.model
      L15_2 = L15_2.user
      L15_2 = L15_2.resources
      L16_2 = L9_1.currency
      L16_2 = L16_2._tostring
      L17_2 = L10_2.sell_currency
      L16_2 = L16_2[L17_2]
      L15_2 = L15_2[L16_2]
      L14_2.value = L15_2
      L12_2(L13_2, L14_2)
      if L4_2 then
        L13_2 = L4_2
        L12_2 = L4_2.free
        L12_2(L13_2)
      end
      L4_2 = L11_2
    end
  end
  if L4_2 then
    L5_2 = L12_1.current_scene
    L6_2 = L2_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "deal_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2.absolutePosition
    L8_2 = {}
    L9_2 = L7_2.left
    L10_2 = L6_2.width
    L9_2 = L9_2 + L10_2
    L10_2 = L7_2.top
    L11_2 = L6_2.height
    L11_2 = L11_2 * 0.5
    L10_2 = L10_2 + L11_2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L10_2 = L5_2
    L9_2 = L5_2.drop_resource
    L11_2 = {}
    L13_2 = L4_2
    L12_2 = L4_2.get_locker
    L14_2 = A0_2.resource
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.locker = L12_2
    L11_2.count = L3_2
    L11_2.start_pos = L8_2
    L9_2(L10_2, L11_2)
  end
end

L13_1.sell_items = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.sell_items
  L3_2 = A0_2.items
  L1_2(L2_2, L3_2)
  A0_2.was_sell = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_confirm_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_window_close_pressed = L14_1
return L13_1
