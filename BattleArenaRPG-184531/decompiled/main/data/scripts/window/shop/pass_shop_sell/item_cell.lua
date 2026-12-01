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
  L5_2 = "ui/shop/pass_cell/"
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
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.window
      L1_3 = L1_3.on_lock_tap_click
      if L1_3 then
        L1_3 = A0_2.window
        L2_3 = L1_3
        L1_3 = L1_3.on_lock_tap_click
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
    end
    
    L6_2(L7_2, L8_2)
  end
end

L12_1.load_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = A0_2.item
  A0_2.disable_buy = nil
  L5_2 = A0_2
  L4_2 = A0_2.level_disable_check
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.disable_buy
  L5_2 = L3_2
  L4_2 = L3_2.is_out_of_stock
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2 and L4_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_cell_name
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.enabled = L4_2
  L6_2 = L4_2 or L6_2
  if L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.is_item_usable
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = L4_2 or L7_2
  if L4_2 then
    L7_2 = A1_2.action
  end
  L9_2 = L3_2
  L8_2 = L3_2.get_id
  L8_2 = L8_2(L9_2)
  L9_2 = nil
  if L8_2 then
    L10_2 = L6_1.items
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    if L10_2 then
      L11_2 = L10_2.category
      L12_2 = L7_1.item_category_types
      L12_2 = L12_2.soul_stone
      L9_2 = L11_2 == L12_2
    end
  end
  L11_2 = L2_2
  L10_2 = L2_2.findWidget
  L12_2 = "item_container"
  L10_2 = L10_2(L11_2, L12_2)
  if L9_2 then
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 53
    L13_2 = L10_2.position
    L13_2 = L13_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
  end
  L11_2 = L4_1.fill_layout
  L12_2 = L10_2
  L13_2 = {}
  L15_2 = L3_2
  L14_2 = L3_2.get_id
  L14_2 = L14_2(L15_2)
  L13_2.id = L14_2
  L15_2 = L3_2
  L14_2 = L3_2.get_amount_per_purchase
  L14_2 = L14_2(L15_2)
  L13_2.amount = L14_2
  L13_2.notification = L6_2
  L13_2.action_notification = L7_2
  L14_2 = not L4_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L10_2
  L11_2 = L10_2.setUserString
  L13_2 = "dnt_destroy"
  L14_2 = "true"
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.fill_state_lables
  L13_2 = L4_2
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.check_remains_count
  L13_2 = L4_2
  L11_2(L12_2, L13_2)
  if L4_2 then
    L12_2 = A0_2
    L11_2 = A0_2.fill_price
    L13_2 = L2_2
    L14_2 = L3_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L12_1.fill_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.get_item_name
  L3_2 = A0_2.item
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if not A1_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.LanguageManager
    L3_2 = L3_2.getOnlyText
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
end

L12_1.fill_cell_name = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.layout
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "price"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = A1_2
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "line_strike"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = A1_2
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "problem_label"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A0_2.disable_buy
  if L4_2 then
    L3_2.visible = true
    L5_2 = L3_2
    L4_2 = L3_2.changeWidgetSkin
    L6_2 = "nx_label_h4_ol"
    L4_2(L5_2, L6_2)
    L5_2 = L3_2
    L4_2 = L3_2.setProperty
    L6_2 = "TextColour"
    L7_2 = "#ffe21d"
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.setProperty
    L6_2 = "TextOutlineColour"
    L7_2 = "#382c18"
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.setProperty
    L6_2 = "WordWrap"
    L7_2 = "true"
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_disable_text
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "lock_tap"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = not A1_2
    L4_2.visible = L5_2
  end
end

L12_1.fill_state_lables = L13_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
    L4_2 = A0_2.item
    L5_2 = L4_2
    L4_2 = L4_2.get_currency
    L4_2, L5_2 = L4_2(L5_2)
    if L5_2 then
      L6_2 = "need_more_"
      L7_2 = L5_2
      L6_2 = L6_2 .. L7_2
      L6_2 = L9_1[L6_2]
      if L6_2 then
        L6_2 = "need_more_"
        L7_2 = L5_2
        L6_2 = L6_2 .. L7_2
        L6_2 = L9_1[L6_2]
        L7_2 = {}
        L8_2 = A0_2.item
        L9_2 = L8_2
        L8_2 = L8_2.get_price
        L8_2 = L8_2(L9_2)
        L7_2.cost = L8_2
        L6_2(L7_2)
      end
    end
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
    L6_2 = {}
    L7_2 = A0_2.window
    L7_2 = L7_2._sale_mechanics
    L6_2[1] = L7_2
    L7_2 = L2_1.stat_rewards
    L8_2 = L4_2.rewards
    if not L8_2 then
      L8_2 = {}
    end
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.spent
    L9_2 = {}
    L10_2 = L7_1.currency
    L10_2 = L10_2._tostring
    L11_2 = L4_2.currency
    L10_2 = L10_2[L11_2]
    L9_2.currency = L10_2
    L10_2 = L4_2.spent_currency
    L9_2.amount = L10_2
    L10_2 = A0_2.window
    L10_2 = L10_2._sale_mechanics
    L9_2.mechanics = L10_2
    L10_2 = L2_2.model
    L10_2 = L10_2.user
    L10_2 = L10_2.resources
    L11_2 = L7_1.currency
    L11_2 = L11_2._tostring
    L12_2 = L4_2.currency
    L11_2 = L11_2[L12_2]
    L10_2 = L10_2[L11_2]
    L9_2.value = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = L4_2.drop_rune_rnd
    if L7_2 then
      L7_2 = L4_2.drop_rune_rnd
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = require
        L8_2 = "window.rune.random_rune_modal"
        L7_2 = L7_2(L8_2)
        L8_2 = L7_2
        L9_2 = L4_2.drop_rune_rnd
        L10_2 = L5_2
        L8_2 = L8_2(L9_2, L10_2)
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
    end
    else
      L7_2 = L4_2.chests
      if L7_2 then
        L7_2 = L4_2.chests
        L7_2 = L7_2[1]
        if L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.show_chest_open
          L9_2 = L5_2
          L10_2 = L4_2
          L7_2(L8_2, L9_2, L10_2)
      end
      else
        L7_2 = L11_1.drop_rewards_widget
        L8_2 = A0_2.layout
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "item_container"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
      end
    end
    L8_2 = A1_2
    L7_2 = A1_2.update_window
    L7_2(L8_2)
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.disable_buy = nil
  L2_2 = A0_2.item
  L3_2 = L2_2
  L2_2 = L2_2.need_pass
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L3_1.instance
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.get_event_model
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.has_pass
    L8_2 = L3_2
    L7_2 = L3_2.server_time
    L7_2 = L7_2(L8_2)
    L8_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if not L5_2 then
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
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
  L10_2 = L2_2
  L9_2 = L2_2.get_currency_name
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    L9_2 = ""
  end
  L10_2 = "#FFFFFF"
  L11_2 = TRSTR
  L12_2 = "icon_"
  L13_2 = L9_2
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L10_2 = L10_2 .. L11_2
  L11_2 = L8_2
  L12_2 = TRSTR
  L13_2 = "icon_"
  L14_2 = L9_2
  L13_2 = L13_2 .. L14_2
  L12_2 = L12_2[L13_2]
  L8_2 = L11_2 .. L12_2
  L12_2 = L2_2
  L11_2 = L2_2.can_afford
  L13_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = "#FFFFFF"
    L13_2 = L7_2
    L14_2 = L10_2
    L7_2 = L12_2 .. L13_2 .. L14_2
  else
    L12_2 = L2_1.colors
    L12_2 = L12_2.insufficient_dark
    L13_2 = L7_2
    L14_2 = L10_2
    L7_2 = L12_2 .. L13_2 .. L14_2
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "price"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "line_strike"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "action_notification"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.visible = false
  if L14_2 then
    L14_2.visible = false
  end
  L12_2.caption = L7_2
  L15_2 = A0_2.layout
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "reamans_count"
  L15_2 = L15_2(L16_2, L17_2)
  if L15_2 then
    L16_2 = L15_2.visible
    if L16_2 then
      L16_2 = A0_2.item
      L17_2 = L16_2
      L16_2 = L16_2.get_max_buy_count
      L16_2 = L16_2(L17_2)
      L17_2 = A0_2.item
      L18_2 = L17_2
      L17_2 = L17_2.get_buy_count
      L17_2 = L17_2(L18_2)
      L18_2 = L0_1.format
      L19_2 = {}
      L20_2 = TRSTR
      L20_2 = L20_2["shop.remain_count"]
      L21_2 = L16_2 - L17_2
      L19_2.count = L21_2
      L19_2[1] = L20_2
      L18_2 = L18_2(L19_2)
      L15_2.caption = L18_2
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
        L2_2 = A0_2.window
        L3_2 = L2_2
        L2_2 = L2_2.get_pass_name
        L4_2 = L1_2
        L2_2 = L2_2(L3_2, L4_2)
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
        L2_2 = A0_2.window
        L3_2 = L2_2
        L2_2 = L2_2.get_pass_name
        L4_2 = L1_2
        L2_2 = L2_2(L3_2, L4_2)
        L3_2 = L0_1.format
        L4_2 = {}
        L5_2 = TRSTR
        L5_2 = L5_2["hammer.quest.pass_lock"]
        L4_2.pass = L2_2
        L4_2[1] = L5_2
        return L3_2(L4_2)
      else
        L1_2 = A0_2.disable_buy
        if L1_2 == "in_inventory" then
          L1_2 = TRSTR
          L1_2 = L1_2["action.event_sale.popup.has_avatar"]
          return L1_2
        end
      end
    end
  end
end

L12_1.get_disable_text = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = A0_2.layout
  L6_2 = L6_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A0_2.layout
  L7_2 = L7_2.absolutePosition
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = ipairs
  L7_2 = A2_2.chests
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.rewards
    L12_2 = {}
    L12_2.scale = 0.18
    L12_2.chest_pos = L5_2
    L13_2 = L10_2.type
    L12_2.type = L13_2
    L13_2 = L10_2.level
    L12_2.league = L13_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L3_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L4_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
  L6_2 = require
  L7_2 = "window.offers_shop.multy_chest_opening_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
end

L12_1.show_chest_open = L13_1
return L12_1
