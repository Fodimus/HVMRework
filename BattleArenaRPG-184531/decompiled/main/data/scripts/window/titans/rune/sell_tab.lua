local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.notification_popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rune_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.enchantment.modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.titans.rune.sell_delegate"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.item_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.rune_utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.rune.sell_tab"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L14_1
L15_1 = L15_1(L16_1)
L16_1 = L9_1.show_msg_popup
L15_1.show_msg_popup = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/rune/titans_sell_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.item_amount = 1
  A0_2.sell_count = 1
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.titans_get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  L6_2 = L4_1.common_rune_comp
  L4_2(L5_2, L6_2)
  A0_2.runes = L3_2
  L4_2 = ipairs
  L5_2 = A0_2.runes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2
    L9_2.idx = L7_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_area
  L4_2(L5_2)
  L4_2 = A0_2._runes_tap_delegate
  if L4_2 then
    L4_2 = A0_2._runes_tap_delegate
    L5_2 = L4_2
    L4_2 = L4_2.update_data
    L6_2 = A0_2.runes
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "runes_list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L11_1
  L6_2 = L4_2
  L7_2 = A0_2.runes
  L8_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._runes_tap_delegate = L5_2
  L5_2 = A0_2._runes_tap_delegate
  L4_2.delegate = L5_2
end

L15_1.fill_runes = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rune_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "rune_name"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "rune_count"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "rune_price"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "spark"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "rune_item"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "all_spark"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "result_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "sale_btn"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._runes_tap_delegate
  if L10_2 then
    L10_2 = A0_2._runes_tap_delegate
    L10_2 = L10_2.current_item
    if L10_2 then
      goto lbl_40
    end
  end
  L10_2 = nil
  ::lbl_40::
  if L10_2 then
    L9_2.stateSelected = true
    L11_2 = L10_2.def
    L13_2 = L2_2
    L12_2 = L2_2.setProperty
    L14_2 = "TextColour"
    L15_2 = "#ffffff"
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = TRSTR
    L13_2 = "rune."
    L14_2 = L11_2.group_id
    L15_2 = ".name"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L2_2.caption = L12_2
    L13_2 = L6_2
    L12_2 = L6_2.findSkinWidget
    L14_2 = "rune_cell"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
    L13_2 = L8_1.fill_layout
    L14_2 = L12_2
    L15_2 = {}
    L16_2 = L11_2.id
    L15_2.id = L16_2
    L15_2.level = nil
    L16_2 = {}
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L6_2
    L13_2 = L6_2.findSkinWidget
    L15_2 = "minus"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
    L13_2 = TRSTR
    L13_2 = L13_2["inventory.available"]
    L14_2 = " #24D540"
    L15_2 = L2_1.int_to_string
    L16_2 = L10_2.count
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L3_2.caption = L13_2
    L13_2 = L11_2.quality
    L14_2 = L5_1
    L15_2 = L14_2
    L14_2 = L14_2.get_titans_rune_spark_id
    L16_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = TRSTR
    L15_2 = L15_2["rune.sell.price"]
    L16_2 = " #24D540"
    L17_2 = 1
    L18_2 = "#ffffff"
    L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2
    L4_2.caption = L15_2
    L5_2.visible = true
    L15_2 = L4_1.get_rune_icon
    L16_2 = "bottle_"
    L17_2 = L14_2
    L16_2 = L16_2 .. L17_2
    L17_2 = "titans_runes"
    L15_2 = L15_2(L16_2, L17_2)
    L5_2.image = L15_2
    L15_2 = math
    L15_2 = L15_2.min
    L16_2 = L4_2.textSize
    L16_2 = L16_2.width
    L17_2 = L4_2.width
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = L4_2.left
    L17_2 = L17_2 + L15_2
    L18_2 = L5_2.top
    L16_2 = L16_2(L17_2, L18_2)
    L5_2.position = L16_2
    L7_2.visible = false
    L8_2.visible = true
    L17_2 = A0_2
    L16_2 = A0_2.update_result_panel
    L16_2(L17_2)
  else
    L9_2.stateSelected = false
    L12_2 = L2_2
    L11_2 = L2_2.setProperty
    L13_2 = "TextColour"
    L14_2 = "#0fe7ff"
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = TRSTR
    L11_2 = L11_2["rune.sell.choose_rune"]
    L2_2.caption = L11_2
    L12_2 = L6_2
    L11_2 = L6_2.findSkinWidget
    L13_2 = "rune_cell"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L12_2 = L6_2
    L11_2 = L6_2.findSkinWidget
    L13_2 = "minus"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L3_2.caption = ""
    L4_2.caption = ""
    L5_2.visible = false
    L7_2.visible = true
    L8_2.visible = false
  end
end

L15_1.setup_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._runes_tap_delegate
  if L1_2 then
    L1_2 = A0_2._runes_tap_delegate
    L1_2 = L1_2.current_item
  end
  L2_2 = L1_2.def
  L2_2 = L2_2.quality
  L3_2 = L5_1
  L4_2 = L3_2
  L3_2 = L3_2.get_titans_rune_spark_id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "result_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1.calc_spark_refund
  L6_2 = L1_2.level
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.sell_count
  L6_2 = L5_2 * L6_2
  L7_2 = L12_1.fill_layout
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "res_spark"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L9_2.id = L3_2
  L9_2.amount = L6_2
  L9_2.always_show_amount = true
  L7_2(L8_2, L9_2)
  L7_2 = nil
  L8_2 = A0_2.item_amount
  if L8_2 < 100 then
    L7_2 = " / "
  else
    L7_2 = "/"
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "count"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.sell_count
  L10_2 = L7_2
  L11_2 = A0_2.item_amount
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.caption = L9_2
end

L15_1.update_result_panel = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.item_popup
    if not L1_2 then
      L1_2 = L1_1
      L2_2 = MyGUI
      L2_2 = L2_2.LayoutManager
      L2_2 = L2_2.getInstancePtr
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.loadLayout
      L4_2 = "ui/common/baloon_title.layout"
      L5_2 = ""
      L6_2 = A0_2.root
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = L2_2[1]
      L1_2 = L1_2(L2_2)
      A0_2.item_popup = L1_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "all_spark"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.get_items_by_category
  L4_2 = L6_1.item_category_types
  L4_2 = L4_2.titans_rune_spark
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L1_2
    L8_2 = L1_2.findWidget
    L10_2 = "spark_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L12_1.fill_layout
      L10_2 = L8_2
      L11_2 = L7_2.id
      L9_2(L10_2, L11_2)
      L8_2.inheritsPick = false
      L10_2 = L8_2
      L9_2 = L8_2.eventMouseButtonClick
      
      function L11_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = L4_1.quality_to_color
        L2_3 = L7_2.quality
        L1_3 = L1_3(L2_3)
        L2_3 = L4_1.quality_to_name
        L3_3 = L7_2.quality
        L2_3 = L2_3(L3_3)
        L3_3 = "#ffffff"
        L1_3 = L1_3 .. L2_3 .. L3_3
        L2_3 = L0_1.format
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3.rune_spark_quality
        L3_3.quality = L1_3
        L3_3[1] = L4_3
        L2_3 = L2_3(L3_3)
        L3_3 = A0_2.item_popup
        L4_3 = L3_3
        L3_3 = L3_3.show_on_widget
        L5_3 = L8_2
        L6_3 = L2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rune_item"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "minus_button"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2._runes_tap_delegate
    if L1_3 then
      L1_3 = A0_2._runes_tap_delegate
      L1_3 = L1_3.current_item
      if L1_3 then
        L1_3 = A0_2._runes_tap_delegate
        L2_3 = L1_3
        L1_3 = L1_3.reset
        L1_3(L2_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L15_1.create_ui_elements = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._runes_tap_delegate
  if L2_2 then
    L2_2 = A0_2._runes_tap_delegate
    L2_2 = L2_2.current_item
  end
  if not L2_2 then
    L3_2 = A0_2.error_msg_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["rune.sell.choose_rune"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = L7_1.sell_rune
  L4_2 = {}
  L5_2 = L2_2.id
  L4_2.id = L5_2
  L5_2 = L2_2.level
  L4_2.level = L5_2
  L5_2 = A0_2.sell_count
  L4_2.count = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.inventory
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.spent
  L8_2 = {}
  L8_2.currency = "items"
  L9_2 = A0_2.sell_count
  L8_2.amount = L9_2
  L8_2.mechanics = "sell_titans_rune_storage"
  L9_2 = L2_2.id
  L8_2.item_id = L9_2
  L8_2.currency_sub_type = "titans_rune"
  L10_2 = L5_2
  L9_2 = L5_2.get_titans_rune_count
  L11_2 = L2_2.id
  L12_2 = L2_2.level
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.value = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.stat_rewards
  L7_2 = L3_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L9_2 = "sell_titans_rune_storage"
  L8_2[1] = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "result_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "res_spark"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.setUserString
  L9_2 = "drop_to"
  L10_2 = "titans_items"
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L10_1.drop_rewards_widget
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "res_spark"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_titans_rune_count
  L9_2 = L2_2.id
  L10_2 = L2_2.level
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 < 1 then
    L9_2 = A0_2
    L8_2 = A0_2.reset
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.fill_runes
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.setup_window
    L8_2(L9_2)
  else
    L2_2.count = L7_2
    A0_2.sell_count = 1
    A0_2.item_amount = L7_2
    L9_2 = A0_2
    L8_2 = A0_2.fill_runes
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.setup_window
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_select_helper
    L8_2(L9_2)
  end
end

L15_1.on_sale_btn_MouseButtonClick = L16_1
return L15_1
