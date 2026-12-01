local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.tab_bar"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "titans_inventory"
L5_1 = require
L6_1 = "window.titans.inventory.items_page"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.inventory.titans_runes_page"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.inventory.titans_relics_page"
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.selected_hero_id = A2_2
  L3_2 = {}
  L4_2 = L5_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.stones"]
  L6_2.name = L7_2
  L6_2.priority = 1
  L6_2.inventory = "items"
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titan_soul_stone
  L7_2[1] = L8_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.stone = L4_2
  L4_2 = L5_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.things"]
  L6_2.name = L7_2
  L6_2.priority = 2
  L6_2.inventory = "items"
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titan_exp
  L9_2 = L3_1.item_category_types
  L9_2 = L9_2.titan_spark
  L10_2 = L3_1.item_category_types
  L10_2 = L10_2.titans_rune_spark
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.thing = L4_2
  L4_2 = L5_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.fragments"]
  L6_2.name = L7_2
  L6_2.type = "items"
  L6_2.priority = 3
  L6_2.inventory = "titans_items"
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titan_fragment
  L7_2[1] = L8_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.fragment = L4_2
  L4_2 = L5_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.equipment"]
  L6_2.name = L7_2
  L6_2.priority = 4
  L6_2.inventory = "titans_items"
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titan_equip
  L7_2[1] = L8_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.equip = L4_2
  L4_2 = L7_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.relic"]
  L6_2.name = L7_2
  L6_2.priority = 5
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titans_relics
  L7_2[1] = L8_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.relic = L4_2
  L4_2 = L6_1
  L5_2 = A0_2
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["inventory.category.rune"]
  L6_2.name = L7_2
  L6_2.priority = 6
  L6_2.inventory = "titans_runes"
  L7_2 = {}
  L8_2 = L3_1.item_category_types
  L8_2 = L8_2.titan_rune
  L7_2[1] = L8_2
  L6_2.collect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.rune = L4_2
  A0_2.categories = L3_2
  if A1_2 then
    A0_2.current_tab = A1_2
  else
    A0_2.current_tab = "stone"
  end
  A0_2.layout = "ui/titans/inventory_window.layout"
end

L4_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_tabs
  L1_2(L2_2)
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.categories
  L5_2 = A0_2.current_tab
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_empty_not
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
end

L4_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
end

L4_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L4_1.update_notifications = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_notifications
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_empty_not
  L1_2(L2_2)
end

L4_1.on_tab_changed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_page
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.update_items
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_empty_not
  L2_2(L3_2)
end

L4_1.update_items = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.get_current_tab
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L4_1.get_active_page = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_page
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.has_items
    L2_2 = L2_2(L3_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "empty_message"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = not L2_2
  L3_2.visible = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bg_1"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bg_2"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_notifications
  L3_2(L4_2)
end

L4_1.update_empty_not = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.categories
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "goto_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L6_2
    L8_2 = L6_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L7_2.visible = false
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = {}
      L10_2.tab = L7_2
      L12_2 = L6_2
      L11_2 = L6_2.get_priority
      L11_2 = L11_2(L12_2)
      L10_2.priority = L11_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = #L1_2
  if L2_2 == 0 then
    return
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "tabs_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = #L1_2
  L3_2 = L3_2 / L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.tab
    L10_2 = {}
    L11_2 = L2_2 * L3_2
    L12_2 = L8_2.tab
    L12_2 = L12_2.position
    L12_2 = L12_2.top
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.position = L10_2
    L9_2 = L8_2.tab
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L2_2
    L12_2 = L8_2.tab
    L12_2 = L12_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L3_2 = L3_2 + 1
  end
end

L4_1.update_tabs = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L4_1.on_close_MouseButtonClick = L8_1
return L4_1
