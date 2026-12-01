local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.relic_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.titan_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.inventory.use_titans_relic_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.inventory.sell_titans_relic_modal"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.inventory.relics_page"
L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3_ol"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
  return L2_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.updateWidget = L11_1
L11_1 = L0_1.class
L11_1 = L11_1()
L11_1.subitems = 4
L11_1.widgetType = 1
L11_1.size = 58

function L12_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.delegate
  L4_2 = L4_2.line_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.on_widget_created
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = L6_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L11_1.createWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 1
  L3_2 = A0_2.subitems
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_item
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "subitem_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = A0_2.idx
      L6_2.line_idx = L8_2
      L6_2.subitem_idx = L5_2
      L7_2.visible = true
      L8_2 = A0_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.is_selected
      L10_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.active = L8_2
      L8_2 = A0_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.update_item_layout
      L10_2 = L7_2
      L11_2 = L6_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L7_2.visible = false
    end
  end
end

L11_1.updateWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_relic
  L4_2 = A0_2.idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L11_1.get_item = L12_1
L12_1 = L0_1.class
L13_1 = L11_1
L12_1 = L12_1(L13_1)
L12_1.used = true

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.group_idx = A3_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_used_relic
  L4_2 = A0_2.group_idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L12_1.get_item = L13_1
L9_1.line_layout = "ui/inventory/cell_relics.layout"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.titans_relics.empty_message"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "hero_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = "nx_titan_cell_with_level_73"
  L3_2(L4_2, L5_2)
end

L9_1.on_show_add = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.titans_relics_unlocked
  return L1_2(L2_2)
end

L9_1.is_unlocked = L13_1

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
  L2_2 = L2_2.get_titans_relic_count
  L4_2 = A1_2.id
  L5_2 = A1_2.tag
  return L2_2(L3_2, L4_2, L5_2)
end

L9_1.get_item_count = L13_1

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
  L7_2 = A2_2.tag
  L6_2.tag = L7_2
  L7_2 = nil
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.titans_relic_is_new
  L7_2 = A2_2.id
  L8_2 = A2_2.tag
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.visible = L5_2
end

L9_1.update_item_layout = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.has_new_titans_relic
  return L1_2(L2_2)
end

L9_1.get_need_notification = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_titans_relics
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L5_2 = L3_1.common_relic_comp
  L3_2(L4_2, L5_2)
  return L2_2
end

L9_1.get_inventory_relics = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_used_titans_relics
  L1_2 = L1_2(L2_2)
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L4_2 = L3_1.common_relic_comp
  L2_2(L3_2, L4_2)
  L2_2 = L1_2
  L3_2 = {}
  return L2_2, L3_2
end

L9_1.get_used_relics = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2._selected_item = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_titans_relic_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L4_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "relic"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.tag
  L4_2.tag = L5_2
  L5_2 = nil
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_titans_relic_count
  L5_2 = A1_2.id
  L6_2 = A1_2.tag
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_count"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.int_to_string
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_tag"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.get_titans_relic_usage
  L6_2 = A1_2.tag
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.get_titans_relic_descr
  L6_2 = A1_2.id
  L5_2 = L5_2(L6_2)
  L6_2 = [[


]]
  L7_2 = "#0fe7ff"
  L8_2 = L3_1.get_titans_relic_effect_descr
  L9_2 = A1_2.id
  L8_2 = L8_2(L9_2)
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_use"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_deuse"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.used
  if L7_2 then
    L2_2.visible = false
    L4_2.visible = false
    L5_2.visible = true
    L6_2.visible = true
    L7_2 = L2_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.titans
    L8_2 = A1_2.hero_id
    L7_2 = L7_2[L8_2]
    L8_2 = L7_2
    L7_2 = L7_2.dump
    L7_2 = L7_2(L8_2)
    L8_2 = L5_1.fill_layout
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "hero_cell"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  else
    L7_2 = L2_1.instance
    L7_2 = L7_2.available
    L8_2 = L7_2
    L7_2 = L7_2.reset_titans_relic_new
    L9_2 = A1_2.id
    L10_2 = A1_2.tag
    L7_2(L8_2, L9_2, L10_2)
    L2_2.visible = true
    L4_2.visible = true
    L5_2.visible = false
    L6_2.visible = false
    L7_2 = A1_2.def
    L7_2 = L7_2.sell_price
    L4_2.stateSelected = true
    L8_2 = TRSTR
    L8_2 = L8_2.icon_titans_coins
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "item_price"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L6_1.int_to_string
    L11_2 = L7_2
    L10_2 = L10_2(L11_2)
    L11_2 = "#FFFFFF"
    L12_2 = L8_2
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2.caption = L10_2
    L9_2 = A0_2.window
    L10_2 = L9_2
    L9_2 = L9_2.update_notifications
    L9_2(L10_2)
    L9_2 = A0_2.window
    L9_2 = L9_2.scene
    if L9_2 then
      L9_2 = A0_2.window
      L9_2 = L9_2.scene
      L9_2 = L9_2.update_new
      if L9_2 then
        L9_2 = A0_2.window
        L9_2 = L9_2.scene
        L10_2 = L9_2
        L9_2 = L9_2.update_new
        L9_2(L10_2)
      end
    end
  end
end

L9_1.on_item_selected = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = A0_2._selected_item
    L1_2 = L1_2.hero_id
    if L1_2 then
      L1_2 = L1_1.use_relic
      L2_2 = {}
      L3_2 = A0_2._selected_item
      L3_2 = L3_2.hero_id
      L2_2.hero_id = L3_2
      L2_2.slot_id = 0
      L2_2.relic_id = nil
      L1_2 = L1_2(L2_2)
      L2_2 = L2_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.execute
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = {}
        L3_2 = "unequip_titan"
        L4_2 = A0_2.hero_id
        L2_2.k1 = L4_2
        L2_2[1] = L3_2
        L3_2 = application
        L3_2 = L3_2.stat
        L4_2 = L3_2
        L3_2 = L3_2.receive
        L5_2 = {}
        L5_2.currency = "titans_items"
        L5_2.amount = 1
        L5_2.mechanics = L2_2
        L7_2 = A0_2
        L6_2 = A0_2.get_item_count
        L8_2 = A0_2._selected_item
        L6_2 = L6_2(L7_2, L8_2)
        L5_2.value = L6_2
        L6_2 = A0_2._selected_item
        L6_2 = L6_2.id
        L5_2.item_id = L6_2
        L5_2.currency_sub_type = "titans_relic"
        L3_2(L4_2, L5_2)
        L3_2 = A0_2.window
        L4_2 = L3_2
        L3_2 = L3_2.update_items
        L3_2(L4_2)
      end
    end
  end
end

L9_1.on_item_deuse_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = A0_2._selected_item
    L1_2.is_titans_relic = true
    L1_2 = L8_1
    L2_2 = A0_2._selected_item
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L9_1.on_sell_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1
  L3_2 = A0_2._selected_item
  L4_2 = A0_2.window
  L4_2 = L4_2.selected_hero_id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L9_1.do_use_item = L13_1
return L9_1
