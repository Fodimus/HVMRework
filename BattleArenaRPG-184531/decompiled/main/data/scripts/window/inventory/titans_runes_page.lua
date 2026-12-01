local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rune_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.inventory.titans_sell_rune_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.titans.rune.update_rune_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.rune_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.inventory.runes_page"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()
L12_1.subitems = 4
L12_1.widgetType = 1
L12_1.size = 58

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.LayoutManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.loadLayout
    L3_2 = A0_2.layout
    L4_2 = ""
    L5_2 = A0_2.window
    L5_2 = L5_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "bg_2"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    L1_2 = L1_2[1]
    A0_2.root = L1_2
    L1_2 = L1_1.bindEvents
    L2_2 = A0_2.root
    L3_2 = A0_2.__index
    L4_2 = A0_2
    L5_2 = nil
    L6_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "item_description_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
  L1_2 = A0_2.root
  L1_2.visible = true
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.runes.empty_message"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.check_new_titans_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L1_2.delegate = A0_2
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.used
  if L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_titans_rune_count
  L4_2 = A1_2.id
  L5_2 = A1_2.level
  return L2_2(L3_2, L4_2, L5_2)
end

L11_1.get_item_count = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_item_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.fill_layout
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L6_2.amount = L3_2
  L7_2 = A2_2.level
  L6_2.level = L7_2
  L7_2 = {}
  L7_2.selected = true
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.used
  L5_2 = L2_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.titans_rune_is_new
  L7_2 = A2_2.id
  L8_2 = A2_2.level
  L5_2 = not L5_2 and L5_2
  L4_2.visible = L5_2
end

L11_1.update_item_layout = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.has_new_titans_rune
  return L1_2(L2_2)
end

L11_1.get_need_notification = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_items
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.check_new_titans_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L11_1.update_items = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.titans_get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L5_2 = L3_1.common_rune_comp
  L3_2(L4_2, L5_2)
  return L2_2
end

L11_1.get_inventory_runes = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2._selected_item = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_titans_rune_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L4_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rune"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_titans_rune_count
  L5_2 = A1_2.id
  L6_2 = A1_2.level
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.quality
  L5_2 = L8_1.titans_runes_rank_up
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.max_level
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_count"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.int_to_string
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_level"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.level
  L8_2 = "/"
  L9_2 = L5_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "description_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.get_titans_rune_descr
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L9_2 = A1_2.level
  L8_2.level = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_update"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.reset_titans_rune_new
  L9_2 = A1_2.id
  L10_2 = A1_2.level
  L7_2(L8_2, L9_2, L10_2)
  L2_2.visible = true
  L6_2.visible = true
  L6_2.stateSelected = true
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "rune_spark"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L8_1
  L9_2 = L8_2
  L8_2 = L8_2.get_titans_rune_spark_id
  L10_2 = A1_2.def
  L10_2 = L10_2.quality
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.get_rune_icon
  L10_2 = "bottle_"
  L11_2 = L8_2
  L10_2 = L10_2 .. L11_2
  L11_2 = "titans_runes"
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.image = L9_2
  L9_2 = L9_1.calc_spark_refund
  L10_2 = A1_2.level
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "item_price"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = TRSTR
  L11_2 = L11_2["tournament_canceled.alert.text_reward"]
  L12_2 = "#0fe7ff "
  L13_2 = L9_2
  L14_2 = " #ffffff"
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
  L10_2.caption = L11_2
  L10_2 = A0_2.window
  L11_2 = L10_2
  L10_2 = L10_2.update_notifications
  L10_2(L11_2)
  L10_2 = A0_2.window
  L10_2 = L10_2.scene
  if L10_2 then
    L10_2 = A0_2.window
    L10_2 = L10_2.scene
    L10_2 = L10_2.update_new
    if L10_2 then
      L10_2 = A0_2.window
      L10_2 = L10_2.scene
      L11_2 = L10_2
      L10_2 = L10_2.update_new
      L10_2(L11_2)
    end
  end
end

L11_1.on_item_selected = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = L6_1
    L2_2 = A0_2._selected_item
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L11_1.on_sell_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L7_1
    L1_3 = A0_2._selected_item
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3._changes
    if L1_3 then
      L1_3 = L0_3._rune_data
      if L1_3 then
        L1_3 = A0_2._selected_item
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.get_widget_by_item
          L3_3 = A0_2._selected_item
          L1_3 = L1_3(L2_3, L3_3)
          if L1_3 then
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.start_hiding
            L4_3 = L1_3
            L5_3 = A0_2._selected_item
            L2_3(L3_3, L4_3, L5_3)
          end
        end
        L1_3 = L0_3._rune_data
        L2_3 = ipairs
        L3_3 = A0_2.runes
        L2_3, L3_3, L4_3 = L2_3(L3_3)
        for L5_3, L6_3 in L2_3, L3_3, L4_3 do
          L7_3 = L6_3.id
          L8_3 = L1_3.id
          if L7_3 == L8_3 then
            L7_3 = L6_3.level
            L8_3 = L1_3.level
            if L7_3 == L8_3 then
              A0_2._selected_item = L6_3
              break
            end
          end
        end
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_selection
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L11_1.do_update_item = L13_1
return L11_1
