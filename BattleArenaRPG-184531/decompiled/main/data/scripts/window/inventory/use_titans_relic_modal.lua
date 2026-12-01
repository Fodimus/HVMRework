local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.titan_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.relic_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.inventory.use_relic_modal"
L10_1 = L10_1(L11_1)
L11_1 = L1_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)
L11_1.parent_visible = true
L11_1.name = "use_titans_relic"

function L12_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = false
    L3_3 = pairs
    L4_3 = A1_3.tags
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L8_3 = A0_2
      if L7_3 == L8_3 then
        L2_3 = true
      end
    end
    return L2_3
  end
  
  return L1_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = "all"
  L5_2 = "time"
  L6_2 = "void"
  L7_2 = "destiny"
  L8_2 = "shadow"
  L9_2 = "sun"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  A0_2.tab_prefix = "filter_element_"
  A0_2.tab_type = "element"
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = L12_1
  L4_2(L5_2, L6_2, L7_2)
  A0_2.layout = "ui/inventory/use_relic_window.layout"
  L4_2 = {}
  L5_2 = {}
  L5_2.layout = "ui/enchantment_choose_hero/tabs_titans_panel.layout"
  L4_2[1] = L5_2
  A0_2.layout_subitems = L4_2
  L4_2 = A1_2.id
  A0_2.item_id = L4_2
  L4_2 = A1_2.tag
  A0_2.tag = L4_2
  L4_2 = L3_1.get_titans_relic_name
  L5_2 = A1_2.id
  L4_2 = L4_2(L5_2)
  A0_2.relic_name = L4_2
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_relic_count
  L6_2 = A0_2.item_id
  L7_2 = A0_2.tag
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.item_amount = L4_2
  L4_2 = L0_1.titans_relics
  L4_2 = L4_2.by_id
  L5_2 = A0_2.item_id
  L4_2 = L4_2[L5_2]
  A0_2.relic_def = L4_2
  A0_2.selected_hero_id = A2_2
  A0_2.selected_index = 0
  L4_2 = A0_2.tabs
  L5_2 = "filter_element_"
  L6_2 = A0_2.tag
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = A0_2.tabs
    L4_2 = L4_2.filter_element_all
  end
  A0_2.active_filter = L4_2
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_filter_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes_list
  L1_2(L2_2)
  L1_2 = L7_1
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
  A0_2.no_items_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["inventory.to_use_titans_relic_format"]
  L5_2 = A0_2.relic_name
  L3_2.item_name = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.fill_layout
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = A0_2.item_id
  L4_2.id = L5_2
  L5_2 = A0_2.tag
  L4_2.tag = L5_2
  L5_2 = nil
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_relic_popup
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_tap"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.item_id
  L6_2 = A0_2.tag
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.stars
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_selected_cant_use
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = L0_1.titans_elements
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "goto_filter_element_"
    L10_2 = L6_2.name
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = application
      L9_2 = L9_2.resources
      L10_2 = L9_2
      L9_2 = L9_2.GetDelayedImage
      L11_2 = "gamedata/art/titans/elements/"
      L12_2 = L6_2.name
      L13_2 = ".nxi"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.image = L9_2
    end
  end
end

L11_1.on_show = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.relic_popup
  if not L5_2 then
    L5_2 = L7_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/notification_popup.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L5_2 = L5_2(L6_2)
    A0_2.relic_popup = L5_2
  end
  L5_2 = nil
  if 0 < A4_2 then
    L6_2 = L3_1.get_titans_relic_action_descr
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  else
    L6_2 = L3_1.get_titans_relic_full_descr
    L7_2 = A2_2
    L8_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  L6_2 = A0_2.relic_popup
  L7_2 = L6_2
  L6_2 = L6_2.show_on_widget
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.show_relic_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = L0_1.units
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.unit_type
    L10_2 = L4_1.unit_type
    L10_2 = L10_2.titan
    if L9_2 == L10_2 then
      L9_2 = L9_1.is_unit_active
      L10_2 = L8_2
      L11_2 = L3_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L8_2.id
        L9_2 = L2_2[L9_2]
        L11_2 = L9_2
        L10_2 = L9_2.is_unlocked
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = L9_2
          L10_2 = L9_2.dump
          L10_2 = L10_2(L11_2)
          L11_2 = L8_2.element
          L10_2.tags = L11_2
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L1_2
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L1_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L7_2 - 1
    L8_2.idx = L9_2
    L9_2 = L8_2.id
    L10_2 = A0_2.selected_hero_id
    if L9_2 == L10_2 then
      L9_2 = L8_2.idx
      A0_2.selected_index = L9_2
    end
  end
  L4_2 = A0_2.all_heroes
  if not L4_2 then
    A0_2.all_heroes = L1_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_hero_fillter
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.heroes = L4_2
end

L11_1.fill_heroes = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.titans_info_list
  if not L2_2 then
    L2_2 = {}
    L2_2.window = A0_2
    L3_2 = A0_2.heroes
    L2_2.items = L3_2
    L2_2.list_w = L1_2
    
    function L3_2(A0_3)
      local L1_3
      L1_3 = A0_3.items
      L1_3 = #L1_3
      return L1_3
    end
    
    L2_2.getItemsCount = L3_2
    
    function L3_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.items
      L3_3 = A1_3 + 1
      L2_3 = L2_3[L3_3]
      return L2_3
    end
    
    L2_2.getItemData = L3_2
    
    function L3_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = MyGUI
      L2_3 = L2_3.LayoutManager
      L2_3 = L2_3.getInstancePtr
      L2_3 = L2_3()
      L3_3 = L2_3
      L2_3 = L2_3.loadLayout
      L4_3 = "ui/inventory/titan_use_relic_cell.layout"
      L5_3 = ""
      L6_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
      if not L2_3 then
        L3_3 = nil
        return L3_3
      end
      L3_3 = L2_3[1]
      L3_3.inheritsPick = true
      return L3_3
    end
    
    L2_2.createWidget = L3_2
    
    function L3_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
      L4_3 = A3_3.update
      if not L4_3 then
        return
      end
      L4_3 = L6_1.fill_layout
      L6_3 = A1_3
      L5_3 = A1_3.findSkinWidget
      L7_3 = "hero_cell"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A2_3
      L4_3(L5_3, L6_3)
      L5_3 = A1_3
      L4_3 = A1_3.findSkinWidget
      L6_3 = "hero_name"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L3_1.get_titan_name
      L6_3 = A2_3.id
      L5_3 = L5_3(L6_3)
      L4_3.caption = L5_3
      L5_3 = A1_3
      L4_3 = A1_3.findSkinWidget
      L6_3 = "hero_bg"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A2_3.id
      L6_3 = A0_3.window
      L6_3 = L6_3.selected_hero_id
      L5_3 = L5_3 == L6_3
      L4_3.selected = L5_3
      L4_3 = A2_3.relics_chain
      if not L4_3 then
        L4_3 = {}
      end
      L5_3 = A2_3.relics_slots
      if not L5_3 then
        L5_3 = {}
      end
      L6_3 = L4_3[1]
      L7_3 = L6_3
      L9_3 = A1_3
      L8_3 = A1_3.findWidget
      L10_3 = "apply"
      L8_3 = L8_3(L9_3, L10_3)
      L10_3 = A1_3
      L9_3 = A1_3.findWidget
      L11_3 = "replace"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = L3_1.can_use_relic
      L11_3 = A2_3.tags
      L12_3 = A0_3.window
      L12_3 = L12_3.tag
      L10_3 = L10_3(L11_3, L12_3)
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "reason_panel"
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = not L10_3
      L11_3.visible = L12_3
      if not L10_3 then
        L12_3 = A1_3
        L11_3 = A1_3.findWidget
        L13_3 = "reason"
        L11_3 = L11_3(L12_3, L13_3)
        L12_3 = L1_1.format
        L13_3 = {}
        L14_3 = TRSTR
        L14_3 = L14_3["inventory.use_relic_tag"]
        L15_3 = TRSTR
        L16_3 = "heroes_info.filter_element_"
        L17_3 = A0_3.window
        L17_3 = L17_3.tag
        L16_3 = L16_3 .. L17_3
        L15_3 = L15_3[L16_3]
        L13_3.tag = L15_3
        L13_3[1] = L14_3
        L12_3 = L12_3(L13_3)
        L11_3.caption = L12_3
      end
      if L7_3 then
        L12_3 = A1_3
        L11_3 = A1_3.findWidget
        L13_3 = "no_relic_text"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = false
        L12_3 = A1_3
        L11_3 = A1_3.findWidget
        L13_3 = "item_name"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = true
        L11_3 = L0_1.titans_relics
        L11_3 = L11_3.by_id
        L12_3 = L6_3.id
        L11_3 = L11_3[L12_3]
        L13_3 = A1_3
        L12_3 = A1_3.findWidget
        L14_3 = "item_name"
        L12_3 = L12_3(L13_3, L14_3)
        L13_3 = L3_1.get_titans_relic_name
        L14_3 = L11_3.id
        L13_3 = L13_3(L14_3)
        L12_3.caption = L13_3
        L12_3 = L8_1.fill_layout
        L14_3 = A1_3
        L13_3 = A1_3.findWidget
        L15_3 = "relic_cell"
        L13_3 = L13_3(L14_3, L15_3)
        L14_3 = {}
        L15_3 = L6_3.id
        L14_3.id = L15_3
        L15_3 = L6_3.tag
        L14_3.tag = L15_3
        L15_3 = nil
        L16_3 = true
        L12_3(L13_3, L14_3, L15_3, L16_3)
        L12_3 = A0_3.window
        L13_3 = L12_3
        L12_3 = L12_3.setup_relic_popup
        L15_3 = A1_3
        L14_3 = A1_3.findWidget
        L16_3 = "relic_cell"
        L14_3 = L14_3(L15_3, L16_3)
        L15_3 = L11_3.id
        L16_3 = L6_3.tag
        L17_3 = L11_3.stars
        L12_3(L13_3, L14_3, L15_3, L16_3, L17_3)
        L9_3.enabled = L10_3
        L9_3.visible = L10_3
        L8_3.visible = false
      else
        L12_3 = A1_3
        L11_3 = A1_3.findWidget
        L13_3 = "no_relic_text"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = true
        L12_3 = A1_3
        L11_3 = A1_3.findWidget
        L13_3 = "item_name"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = false
        L11_3 = L8_1.empty_slot
        L13_3 = A1_3
        L12_3 = A1_3.findWidget
        L14_3 = "relic_cell"
        L12_3 = L12_3(L13_3, L14_3)
        L13_3 = L10_3
        L11_3(L12_3, L13_3)
        L8_3.enabled = L10_3
        L8_3.visible = L10_3
        L9_3.visible = false
      end
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "apply"
      L11_3 = L11_3(L12_3, L13_3)
      L13_3 = L11_3
      L12_3 = L11_3.eventMouseButtonClick
      
      function L14_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_3
        L1_4 = L0_4
        L0_4 = L0_4.on_btn_click
        L2_4 = A1_3
        L0_4(L1_4, L2_4)
      end
      
      L12_3(L13_3, L14_3)
      L13_3 = A1_3
      L12_3 = A1_3.findWidget
      L14_3 = "replace"
      L12_3 = L12_3(L13_3, L14_3)
      L11_3 = L12_3
      L13_3 = L11_3
      L12_3 = L11_3.eventMouseButtonClick
      
      function L14_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_3
        L1_4 = L0_4
        L0_4 = L0_4.on_btn_click
        L2_4 = A1_3
        L0_4(L1_4, L2_4)
      end
      
      L12_3(L13_3, L14_3)
      L13_3 = A1_3
      L12_3 = A1_3.findWidget
      L14_3 = "reason_panel"
      L12_3 = L12_3(L13_3, L14_3)
      L11_3 = L12_3
      L13_3 = L11_3
      L12_3 = L11_3.eventMouseButtonClick
      
      function L14_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3.window
        L2_4 = L1_4
        L1_4 = L1_4.on_disabled_click
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      L12_3(L13_3, L14_3)
    end
    
    L2_2.updateWidget = L3_2
    
    function L3_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L2_3 = A0_3.list_w
      L3_3 = L2_3
      L2_3 = L2_3.getIndexByWidget
      L4_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3)
      L4_3 = A0_3
      L3_3 = A0_3.getItemData
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.apply_item
      L6_3 = A1_3
      L7_3 = L3_3
      L8_3 = L2_3
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    
    L2_2.on_btn_click = L3_2
    
    function L3_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.window
      L1_3 = L1_3.no_items_popup
      L2_3 = L1_3
      L1_3 = L1_3.hide
      L1_3(L2_3)
    end
    
    L2_2.onBeginScroll = L3_2
    A0_2.titans_info_list = L2_2
    L3_2 = A0_2.titans_info_list
    L1_2.delegate = L3_2
  end
  L2_2 = A0_2.titans_info_list
  L3_2 = A0_2.heroes
  L2_2.items = L3_2
  L3_2 = L1_2
  L2_2 = L1_2.updateData
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.moveToPage
  L4_2 = A0_2.selected_index
  L2_2(L3_2, L4_2)
end

L11_1.fill_heroes_list = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L3_1.can_use_relic
  L5_2 = A2_2.tags
  L6_2 = A0_2.tag
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L2_1.instance
  L6_2 = L5_1.use_relic
  L7_2 = {}
  L8_2 = A2_2.id
  L7_2.hero_id = L8_2
  L8_2 = A0_2.relic_def
  L8_2 = L8_2.id
  L7_2.relic_id = L8_2
  L8_2 = A0_2.tag
  L7_2.relic_tag = L8_2
  L7_2.slot_id = 0
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    return
  end
  L7_2 = A2_2
  L8_2 = {}
  L9_2 = "equip_titan"
  L10_2 = A2_2.id
  L8_2.k1 = L10_2
  L8_2[1] = L9_2
  L9_2 = L3_1.spent_titans_relic_stat
  L10_2 = {}
  L11_2 = A0_2.relic_def
  L11_2 = L11_2.id
  L10_2.id = L11_2
  L10_2.amount = 1
  L11_2 = L5_2.model
  L11_2 = L11_2.inventory
  L12_2 = L11_2
  L11_2 = L11_2.get_titans_relic_count
  L13_2 = A0_2.relic_def
  L13_2 = L13_2.id
  L14_2 = A0_2.tag
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L10_2.value = L11_2
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = ui_event_sound
  L10_2 = "use_titans_relic"
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.close
  L9_2(L10_2)
end

L11_1.apply_item = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reason"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["titans_relic.cant_use_with_hero"]
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L11_1.on_disabled_click = L13_1
return L11_1
