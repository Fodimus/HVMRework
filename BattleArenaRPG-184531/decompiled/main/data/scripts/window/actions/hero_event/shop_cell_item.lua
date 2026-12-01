local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1._layout = "item_cell"

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2
  L4_2 = A2_2.get_def
  L4_2 = L4_2(L5_2)
  A0_2.def = L4_2
  A0_2.window = A3_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/bastion/shop_"
  L6_2 = A0_2._layout
  L7_2 = ".layout"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.layout = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_layout
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reamans_count"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "price"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.left
  L7_2 = 74
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.left
  L7_2 = 74
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = A0_2.layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "lock_tap"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L11_1.setup_button_click
    L7_2 = L5_2
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = require
      L2_3 = "client.actions.special_actions"
      L1_3 = L1_3(L2_3)
      L2_3 = L1_3.hero_event
      if L2_3 then
        L4_3 = L2_3
        L3_3 = L2_3.on_click
        L3_3(L4_3)
      end
    end
    
    L6_2(L7_2, L8_2)
  end
end

L12_1.load_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = A0_2.item
  A0_2.disable_buy = nil
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "problem_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.level_disable_check
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.disable_buy
  L6_2 = L3_2
  L5_2 = L3_2.is_out_of_stock
  L5_2 = L5_2(L6_2)
  L5_2 = not L5_2 and L5_2
  L6_2 = L2_1.get_item_name
  L8_2 = L3_2
  L7_2 = L3_2.get_id
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if not L5_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.LanguageManager
    L7_2 = L7_2.getOnlyText
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  end
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L6_2
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "button"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.enabled = L5_2
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "lock_tap"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = not L5_2
    L8_2.visible = L9_2
  end
  L9_2 = L5_2 or L9_2
  if L5_2 then
    L10_2 = A0_2
    L9_2 = A0_2.is_item_usable
    L11_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2)
  end
  L10_2 = L5_2 or L10_2
  if L5_2 then
    L10_2 = A1_2.action
  end
  L12_2 = L3_2
  L11_2 = L3_2.get_id
  L11_2 = L11_2(L12_2)
  L12_2 = nil
  if L11_2 then
    L13_2 = L6_1.items
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L11_2]
    if L13_2 then
      L14_2 = L13_2.category
      L15_2 = L7_1.item_category_types
      L15_2 = L15_2.soul_stone
      L12_2 = L14_2 == L15_2
    end
  end
  L14_2 = L2_2
  L13_2 = L2_2.findWidget
  L15_2 = "item_container"
  L13_2 = L13_2(L14_2, L15_2)
  if L12_2 then
    L14_2 = MyGUI
    L14_2 = L14_2.IntPoint
    L15_2 = 53
    L16_2 = L13_2.position
    L16_2 = L16_2.top
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.position = L14_2
  end
  L14_2 = L4_1.fill_layout
  L15_2 = L13_2
  L16_2 = {}
  L18_2 = L3_2
  L17_2 = L3_2.get_id
  L17_2 = L17_2(L18_2)
  L16_2.id = L17_2
  L18_2 = L3_2
  L17_2 = L3_2.get_amount_per_purchase
  L17_2 = L17_2(L18_2)
  L16_2.amount = L17_2
  L16_2.notification = L9_2
  L16_2.action_notification = L10_2
  L17_2 = not L5_2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L13_2
  L14_2 = L13_2.setUserString
  L16_2 = "dnt_destroy"
  L17_2 = "true"
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L2_2
  L14_2 = L2_2.findWidget
  L16_2 = "price"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = L5_2
  L15_2 = L2_2
  L14_2 = L2_2.findWidget
  L16_2 = "line_strike"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.visible = L5_2
  L4_2.visible = false
  L14_2 = A0_2.disable_buy
  if L14_2 then
    L15_2 = L4_2
    L14_2 = L4_2.changeWidgetSkin
    L16_2 = "nx_label_h4_ol"
    L14_2(L15_2, L16_2)
    L15_2 = L4_2
    L14_2 = L4_2.setProperty
    L16_2 = "TextColour"
    L17_2 = "#ffe21d"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L4_2
    L14_2 = L4_2.setProperty
    L16_2 = "TextOutlineColour"
    L17_2 = "#382c18"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L4_2
    L14_2 = L4_2.setProperty
    L16_2 = "WordWrap"
    L17_2 = "true"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = A0_2
    L14_2 = A0_2.get_disable_text
    L14_2 = L14_2(L15_2)
    L4_2.visible = true
    L4_2.caption = L14_2
  end
  L15_2 = A0_2
  L14_2 = A0_2.check_remains_count
  L16_2 = L5_2
  L14_2(L15_2, L16_2)
  if L5_2 then
    L15_2 = A0_2
    L14_2 = A0_2.fill_price
    L16_2 = L2_2
    L17_2 = L3_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

L12_1.fill_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reamans_count"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2 or L3_2
    if A1_2 then
      L3_2 = A0_2.item
      L3_2 = L3_2.available
      L3_2 = 0 < L3_2
    end
    L2_2.visible = L3_2
  end
end

L12_1.check_remains_count = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.item
  L5_2 = L4_2
  L4_2 = L4_2.can_afford
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = "need_more_"
    L5_2 = A0_2.item
    L6_2 = L5_2
    L5_2 = L5_2.get_currency_name
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L4_2 = L9_1[L4_2]
    L5_2 = {}
    L6_2 = A0_2.item
    L7_2 = L6_2
    L6_2 = L6_2.get_price
    L6_2 = L6_2(L7_2)
    L5_2.cost = L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = L10_1.purchase_item
  L5_2 = {}
  L6_2 = A0_2.item
  L7_2 = L6_2
  L6_2 = L6_2.get_cell_id
  L6_2 = L6_2(L7_2)
  L5_2.item_id = L6_2
  L6_2 = A0_2.item
  L7_2 = L6_2
  L6_2 = L6_2.get_shop
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.get_category
  L6_2 = L6_2(L7_2)
  L5_2.category = L6_2
  L6_2 = A0_2.item
  L7_2 = L6_2
  L6_2 = L6_2.get_shop
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.get_id
  L6_2 = L6_2(L7_2)
  L5_2.shop_id = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L2_2.model
    L6_2 = L6_2.shop_hero_event
    L7_2 = {}
    L8_2 = "hero_event_sale"
    L7_2[1] = L8_2
    L8_2 = L2_1.stat_rewards
    L9_2 = L4_2.rewards
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.spent
    L10_2 = {}
    L11_2 = L7_1.currency
    L11_2 = L11_2._tostring
    L12_2 = L4_2.currency
    L11_2 = L11_2[L12_2]
    L10_2.currency = L11_2
    L11_2 = L4_2.spent_currency
    L10_2.amount = L11_2
    L10_2.mechanics = "hero_event_sale"
    L11_2 = L2_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.resources
    L12_2 = L7_1.currency
    L12_2 = L12_2._tostring
    L13_2 = L4_2.currency
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2[L12_2]
    L10_2.value = L11_2
    L8_2(L9_2, L10_2)
    L8_2 = L11_1.drop_rewards_widget
    L9_2 = A0_2.layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "item_container"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
    L9_2 = A1_2
    L8_2 = A1_2.update_window
    L8_2(L9_2)
  end
end

L12_1.on_click = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L12_1.is_item_usable = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.disable_buy = nil
  L2_2 = A0_2.item
  L3_2 = L2_2
  L2_2 = L2_2.need_pass
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L3_1.instance
    L4_2 = L3_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.hero_event
    L5_2 = L4_2
    L4_2 = L4_2.has_pass
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2 = L6_2(L7_2)
    L7_2 = L2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    if not L4_2 then
      A0_2.disable_buy = "need_pass"
    end
  end
  L3_2 = A0_2.disable_buy
  if not L3_2 then
    L3_2 = A0_2.item
    L4_2 = L3_2
    L3_2 = L3_2.is_out_of_stock
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.disable_buy = "sold"
    end
  end
end

L12_1.level_disable_check = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.item
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_price
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = L5_1.int_to_string
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = "#FFFFFF"
  L10_2 = TRSTR
  L11_2 = "icon_"
  L13_2 = L2_2
  L12_2 = L2_2.get_currency_name
  L12_2 = L12_2(L13_2)
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L9_2 = L9_2 .. L10_2
  L10_2 = L8_2
  L11_2 = TRSTR
  L12_2 = "icon_"
  L14_2 = L2_2
  L13_2 = L2_2.get_currency_name
  L13_2 = L13_2(L14_2)
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L8_2 = L10_2 .. L11_2
  L11_2 = L2_2
  L10_2 = L2_2.can_afford
  L12_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = "#FFFFFF"
    L12_2 = L7_2
    L13_2 = L9_2
    L7_2 = L11_2 .. L12_2 .. L13_2
  else
    L11_2 = L2_1.colors
    L11_2 = L11_2.insufficient_dark
    L12_2 = L7_2
    L13_2 = L9_2
    L7_2 = L11_2 .. L12_2 .. L13_2
  end
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "price"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "line_strike"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "action_notification"
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.visible = false
  if L13_2 then
    L13_2.visible = false
  end
  L11_2.caption = L7_2
  L14_2 = A0_2.layout
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "reamans_count"
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 then
    L15_2 = L14_2.visible
    if L15_2 then
      L15_2 = A0_2.item
      L16_2 = L15_2
      L15_2 = L15_2.get_max_buy_count
      L15_2 = L15_2(L16_2)
      L16_2 = A0_2.item
      L17_2 = L16_2
      L16_2 = L16_2.get_buy_count
      L16_2 = L16_2(L17_2)
      L17_2 = L0_1.format
      L18_2 = {}
      L19_2 = TRSTR
      L19_2 = L19_2["shop.remain_count"]
      L20_2 = L15_2 - L16_2
      L18_2.count = L20_2
      L18_2[1] = L19_2
      L17_2 = L17_2(L18_2)
      L14_2.caption = L17_2
    end
  end
end

L12_1.fill_price = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.disable_buy
  if L1_2 then
    L1_2 = A0_2.disable_buy
    if L1_2 == "sold" then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.show_popup
      L3_2 = A0_2.layout
      L4_2 = TRSTR
      L4_2 = L4_2["bastion.shop.sold"]
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = A0_2.disable_buy
      if L1_2 == "need_pass" then
        L1_2 = A0_2.item
        L2_2 = L1_2
        L1_2 = L1_2.need_pass
        L1_2 = L1_2(L2_2)
        L2_2 = L6_1.hero_event_settings
        L2_2 = L2_2.advanced_pass_donate_id
        if L1_2 == L2_2 then
          L2_2 = TRSTR
          L2_2 = L2_2["hero_event.pass_name_advanced"]
          if L2_2 then
            goto lbl_30
          end
        end
        L2_2 = TRSTR
        L2_2 = L2_2["hero_event.pass_name"]
        ::lbl_30::
        L3_2 = L8_1.show
        L4_2 = {}
        L5_2 = TRSTR
        L5_2 = L5_2["shop.item_locked"]
        L4_2.caption = L5_2
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["hammer.quest.pass_lock"]
        L6_2.pass = L2_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L4_2.text = L5_2
        L3_2(L4_2)
      end
    end
    L1_2 = true
    return L1_2
  end
end

L12_1.check_item_locked = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.disable_buy
  if L1_2 then
    L1_2 = A0_2.disable_buy
    if L1_2 == "sold" then
      L1_2 = TRSTR
      L1_2 = L1_2["bastion.shop.sold"]
      return L1_2
    else
      L1_2 = A0_2.disable_buy
      if L1_2 == "need_pass" then
        L1_2 = A0_2.item
        L2_2 = L1_2
        L1_2 = L1_2.need_pass
        L1_2 = L1_2(L2_2)
        L2_2 = L6_1.hero_event_settings
        L2_2 = L2_2.advanced_pass_donate_id
        if L1_2 == L2_2 then
          L2_2 = TRSTR
          L2_2 = L2_2["hero_event.pass_name_advanced"]
          if L2_2 then
            goto lbl_27
          end
        end
        L2_2 = TRSTR
        L2_2 = L2_2["hero_event.pass_name"]
        ::lbl_27::
        L3_2 = L0_1.format
        L4_2 = {}
        L5_2 = TRSTR
        L5_2 = L5_2["hammer.quest.pass_lock"]
        L4_2.pass = L2_2
        L4_2[1] = L5_2
        return L3_2(L4_2)
      end
    end
  end
end

L12_1.get_disable_text = L13_1
return L12_1
