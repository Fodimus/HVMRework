local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.relic_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.heroes_tag_filter_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.unit_utils"
L10_1 = L10_1(L11_1)
L11_1 = L1_1.class
L12_1 = L9_1
L11_1 = L11_1(L12_1)
L11_1.parent_visible = true
L11_1.name = "use_relic"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/inventory/use_relic_window.layout"
  L3_2 = {}
  L4_2 = {}
  L4_2.layout = "ui/enchantment_choose_hero/tabs_panel.layout"
  L3_2[1] = L4_2
  A0_2.layout_subitems = L3_2
  L3_2 = A1_2.id
  A0_2.item_id = L3_2
  L3_2 = A1_2.tag
  A0_2.tag = L3_2
  L3_2 = L3_1.get_relic_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  A0_2.relic_name = L3_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_relic_count
  L5_2 = A0_2.item_id
  L6_2 = A0_2.tag
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.item_amount = L3_2
  L3_2 = L0_1.relics
  L3_2 = L3_2.by_id
  L4_2 = A0_2.item_id
  L3_2 = L3_2[L4_2]
  A0_2.relic_def = L3_2
  A0_2.selected_hero_id = A2_2
  A0_2.selected_index = 0
  L3_2 = A0_2.tabs
  L4_2 = "filter_tag_"
  L5_2 = A0_2.tag
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = A0_2.tabs
    L3_2 = L3_2.filter_tag_all
  end
  A0_2.active_filter = L3_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.baseclass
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
  L4_2 = L4_2["inventory.to_use_relic_format"]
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
  L2_2(L3_2, L4_2)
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
end

L11_1.on_show = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L6_2 = A1_2
  L5_2 = A1_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_relic_popup
    L2_3 = A1_2
    L3_3 = A2_2
    L4_3 = A3_2
    L5_3 = A4_2
    L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L11_1.setup_relic_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
    L6_2 = L3_1.get_relic_action_descr
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  else
    L6_2 = L3_1.get_relic_full_descr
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

L11_1.show_relic_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tabs_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L4_2 = L4_2 - 27
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = pairs
  L3_2 = A0_2.tabs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= "filter_tag_all" then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "goto_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2.position
      L8_2 = MyGUI
      L8_2 = L8_2.IntPoint
      L9_2 = L7_2.left
      L9_2 = L9_2 - 12
      L10_2 = L7_2.top
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.position = L8_2
    end
  end
end

L11_1.resize = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes_list
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = true
  return L2_2
end

L11_1.on_tab_change = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.active_filter
    L8_2 = L8_2.filter
    L9_2 = nil
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L11_1.get_hero_fillter = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.all_heroes
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_hero_fillter
    L3_2 = A0_2.all_heroes
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.heroes = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.fill_heroes_list
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "empty_message"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "empty_message"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
end

L11_1.rebuild_and_update = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.no_items_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.relic_popup
  if L1_2 then
    L1_2 = A0_2.relic_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.absoluteRect
  if A3_2 then
    L5_2 = A3_2.absoluteRect
    L6_2 = L5_2.top
    L7_2 = L4_2.bottom
    if not (L6_2 > L7_2) then
      L6_2 = L5_2.bottom
      L7_2 = L4_2.top
      if not (L6_2 < L7_2) then
        L6_2 = L5_2.left
        L7_2 = L4_2.right
        if not (L6_2 > L7_2) then
          L6_2 = L5_2.right
          L7_2 = L4_2.left
          if not (L6_2 < L7_2) then
            goto lbl_22
          end
        end
      end
    end
    L4_2 = A1_2.absoluteRect
  end
  ::lbl_22::
  L5_2 = A0_2.no_items_popup
  L6_2 = L5_2
  L5_2 = L5_2.show
  L7_2 = A0_2.no_items_popup
  L8_2 = L7_2
  L7_2 = L7_2.get_baloon_pos
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L11_1.show_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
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
    L10_2 = L10_2.hero
    if L9_2 == L10_2 then
      L9_2 = L10_1.is_unit_active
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
          L11_2 = L8_2.tags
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

L11_1.fill_heroes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.heroes_info_list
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
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      L2_3 = MyGUI
      L2_3 = L2_3.LayoutManager
      L2_3 = L2_3.getInstancePtr
      L2_3 = L2_3()
      L3_3 = L2_3
      L2_3 = L2_3.loadLayout
      L4_3 = "ui/inventory/hero_use_relic_cell.layout"
      L5_3 = ""
      L6_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
      if not L2_3 then
        L3_3 = nil
        return L3_3
      end
      L3_3 = L2_3[1]
      L3_3.inheritsPick = true
      L5_3 = L3_3
      L4_3 = L3_3.findWidget
      L6_3 = "general_relic"
      L4_3 = L4_3(L5_3, L6_3)
      L6_3 = L3_3
      L5_3 = L3_3.findWidget
      L7_3 = "socket_panel"
      L5_3 = L5_3(L6_3, L7_3)
      L7_3 = L4_3
      L6_3 = L4_3.eventMouseButtonClick
      
      function L8_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        L1_4 = A0_3
        L2_4 = L1_4
        L1_4 = L1_4.on_btn_click
        L3_4 = A1_3
        L4_4 = A0_4
        L5_4 = 0
        L1_4(L2_4, L3_4, L4_4, L5_4)
      end
      
      L6_3(L7_3, L8_3)
      L7_3 = L5_3
      L6_3 = L5_3.findWidget
      L8_3 = "slot_1"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L6_3
      L6_3 = L6_3.eventMouseButtonClick
      
      function L8_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        L1_4 = A0_3
        L2_4 = L1_4
        L1_4 = L1_4.on_btn_click
        L3_4 = A1_3
        L4_4 = A0_4
        L5_4 = 1
        L1_4(L2_4, L3_4, L4_4, L5_4)
      end
      
      L6_3(L7_3, L8_3)
      L7_3 = L5_3
      L6_3 = L5_3.findWidget
      L8_3 = "slot_2"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L6_3
      L6_3 = L6_3.eventMouseButtonClick
      
      function L8_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        L1_4 = A0_3
        L2_4 = L1_4
        L1_4 = L1_4.on_btn_click
        L3_4 = A1_3
        L4_4 = A0_4
        L5_4 = 2
        L1_4(L2_4, L3_4, L4_4, L5_4)
      end
      
      L6_3(L7_3, L8_3)
      L7_3 = L3_3
      L6_3 = L3_3.findWidget
      L8_3 = "reason_panel"
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = L6_3
      L7_3 = L6_3.eventMouseButtonClick
      
      function L9_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3.window
        L2_4 = L1_4
        L1_4 = L1_4.on_disabled_click
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      L7_3(L8_3, L9_3)
      return L3_3
    end
    
    L2_2.createWidget = L3_2
    
    function L3_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3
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
      L5_3 = L3_1.get_hero_name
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
      L6_3 = L3_1.can_use_relic
      L7_3 = A2_3.tags
      L8_3 = A0_3.window
      L8_3 = L8_3.tag
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = A1_3
      L7_3 = A1_3.findWidget
      L9_3 = "general_relic"
      L7_3 = L7_3(L8_3, L9_3)
      L9_3 = L7_3
      L8_3 = L7_3.findWidget
      L10_3 = "relic_cell"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = L1_1.ifind
      L10_3 = L4_3
      
      function L11_3(A0_4)
        local L1_4
        L1_4 = A0_4.slot
        L1_4 = L1_4 == 0
        return L1_4
      end
      
      L9_3, L10_3 = L9_3(L10_3, L11_3)
      if L10_3 then
        L11_3 = L8_1.fill_layout
        L12_3 = L8_3
        L13_3 = {}
        L14_3 = L10_3.id
        L13_3.id = L14_3
        L14_3 = L10_3.tag
        L13_3.tag = L14_3
        L11_3(L12_3, L13_3)
        L12_3 = L7_3
        L11_3 = L7_3.findWidget
        L13_3 = "plus"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = false
      else
        L11_3 = L8_1.empty_slot
        L12_3 = L8_3
        L13_3 = L6_3
        L11_3(L12_3, L13_3)
        L12_3 = L7_3
        L11_3 = L7_3.findWidget
        L13_3 = "plus"
        L11_3 = L11_3(L12_3, L13_3)
        L11_3.visible = L6_3
      end
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "socket_panel"
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = 1
      L13_3 = 2
      L14_3 = 1
      for L15_3 = L12_3, L13_3, L14_3 do
        L17_3 = L11_3
        L16_3 = L11_3.findWidget
        L18_3 = "slot_"
        L19_3 = L15_3
        L18_3 = L18_3 .. L19_3
        L16_3 = L16_3(L17_3, L18_3)
        L18_3 = L16_3
        L17_3 = L16_3.findWidget
        L19_3 = "relic_cell"
        L17_3 = L17_3(L18_3, L19_3)
        L8_3 = L17_3
        L17_3 = L1_1.ifind
        L18_3 = L4_3
        
        function L19_3(A0_4)
          local L1_4, L2_4
          L1_4 = A0_4.slot
          L2_4 = L15_3
          L1_4 = L1_4 == L2_4
          return L1_4
        end
        
        L17_3, L18_3 = L17_3(L18_3, L19_3)
        L19_3 = not L18_3
        if L19_3 then
          L20_3 = L5_3[L15_3]
          if not L20_3 then
            L20_3 = {}
          end
          L21_3 = L20_3.quality
          if L21_3 then
            L21_3 = L20_3.quality
            if 0 < L21_3 then
              L21_3 = L3_1.check_unuseful_relic
              L22_3 = A0_3.window
              L22_3 = L22_3.relic_def
              L23_3 = L4_3
              L24_3 = L20_3
              L21_3 = L21_3(L22_3, L23_3, L24_3)
              L22_3 = L8_1.empty_socket_slot
              L23_3 = L8_3
              L24_3 = {}
              L24_3.unlocked = true
              L25_3 = L20_3.quality
              L24_3.quality = L25_3
              L24_3.has_relic = L21_3
              L24_3.show_plus = L21_3
              L22_3(L23_3, L24_3)
          end
          else
            L21_3 = L8_1.empty_socket_slot
            L22_3 = L8_3
            L23_3 = {}
            L23_3.unlocked = false
            L21_3(L22_3, L23_3)
          end
        else
          L20_3 = L18_3.slot
          L20_3 = L5_3[L20_3]
          if not L20_3 then
            L20_3 = {}
          end
          L21_3 = L8_1.fill_socket_slot_relic
          L22_3 = L8_3
          L23_3 = {}
          L24_3 = L18_3.id
          L23_3.id = L24_3
          L24_3 = L18_3.tag
          L23_3.tag = L24_3
          L24_3 = L20_3.quality
          L23_3.quality = L24_3
          L21_3(L22_3, L23_3)
        end
      end
      L13_3 = A1_3
      L12_3 = A1_3.findWidget
      L14_3 = "reason_panel"
      L12_3 = L12_3(L13_3, L14_3)
      L13_3 = not L6_3
      L12_3.visible = L13_3
      if not L6_3 then
        L13_3 = A1_3
        L12_3 = A1_3.findWidget
        L14_3 = "reason"
        L12_3 = L12_3(L13_3, L14_3)
        L13_3 = L1_1.format
        L14_3 = {}
        L15_3 = TRSTR
        L15_3 = L15_3["inventory.use_relic_tag"]
        L16_3 = L3_1.get_tag_name
        L17_3 = A0_3.window
        L17_3 = L17_3.tag
        L16_3 = L16_3(L17_3)
        L14_3.tag = L16_3
        L14_3[1] = L15_3
        L13_3 = L13_3(L14_3)
        L12_3.caption = L13_3
      end
    end
    
    L2_2.updateWidget = L3_2
    
    function L3_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L4_3 = A0_3.list_w
      L5_3 = L4_3
      L4_3 = L4_3.getIndexByWidget
      L6_3 = A1_3
      L4_3 = L4_3(L5_3, L6_3)
      L6_3 = A0_3
      L5_3 = A0_3.getItemData
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      if A3_3 == 0 then
        L6_3 = A0_3.window
        L7_3 = L6_3
        L6_3 = L6_3.apply_item
        L8_3 = L5_3
        L9_3 = 0
        L6_3(L7_3, L8_3, L9_3)
      else
        L6_3 = A0_3.window
        L7_3 = L6_3
        L6_3 = L6_3.on_socket_relic_click
        L8_3 = A2_3
        L9_3 = L5_3
        L10_3 = A3_3
        L6_3(L7_3, L8_3, L9_3, L10_3)
      end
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
    A0_2.heroes_info_list = L2_2
    L3_2 = A0_2.heroes_info_list
    L1_2.delegate = L3_2
  end
  L2_2 = A0_2.heroes_info_list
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

L11_1.fill_heroes_list = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L3_1.can_use_relic
  L4_2 = A1_2.tags
  L5_2 = A0_2.tag
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_1.instance
  L5_2 = L5_1.use_relic
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.hero_id = L7_2
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.id
  L6_2.relic_id = L7_2
  L7_2 = A0_2.tag
  L6_2.relic_tag = L7_2
  L6_2.slot_id = A2_2
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.execute
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L6_2 = A1_2
  L7_2 = {}
  L8_2 = "equip_hero"
  L9_2 = A1_2.id
  L7_2.k1 = L9_2
  L7_2.k2 = A2_2
  L7_2[1] = L8_2
  L8_2 = L3_1.spent_relic_stat
  L9_2 = {}
  L10_2 = A0_2.relic_def
  L10_2 = L10_2.id
  L9_2.id = L10_2
  L9_2.amount = 1
  L10_2 = L4_2.model
  L10_2 = L10_2.inventory
  L11_2 = L10_2
  L10_2 = L10_2.get_relic_count
  L12_2 = A0_2.relic_def
  L12_2 = L12_2.id
  L13_2 = A0_2.tag
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.value = L10_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = ui_event_sound
  L9_2 = "use_relic"
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.close
  L8_2(L9_2)
end

L11_1.apply_item = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.update = L12_1

function L12_1(A0_2, A1_2)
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
  L7_2 = L7_2["relic.cant_use_with_hero"]
  L6_2[1] = L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L11_1.on_disabled_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.selected_index
  if L1_2 then
    L1_2 = A0_2.heroes
    if L1_2 then
      L1_2 = A0_2.selected_hero_id
      if L1_2 then
        L1_2 = A0_2.heroes
        L2_2 = A0_2.selected_index
        L2_2 = L2_2 + 1
        L1_2 = L1_2[L2_2]
        if L1_2 then
          L2_2 = L3_1.can_use_relic
          L3_2 = L1_2.tags
          L4_2 = A0_2.tag
          L2_2 = L2_2(L3_2, L4_2)
          if not L2_2 then
            L3_2 = A0_2.root
            L4_2 = L3_2
            L3_2 = L3_2.findWidget
            L5_2 = "heroes_list"
            L3_2 = L3_2(L4_2, L5_2)
            L5_2 = L3_2
            L4_2 = L3_2.getWidgetByIndex
            L6_2 = A0_2.selected_index
            L4_2 = L4_2(L5_2, L6_2)
            if L4_2 then
              L6_2 = A0_2
              L5_2 = A0_2.on_disabled_click
              L7_2 = L4_2
              L5_2(L6_2, L7_2)
            end
          end
        end
      end
    end
  end
end

L11_1.show_selected_cant_use = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A2_2.relics_chain
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = A2_2.relics_slots
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L1_1.ifind
  L7_2 = L4_2
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.slot
    L2_3 = A3_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["relic.cant_use_socket_is_busy"]
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = L5_2[A3_2]
    if not L8_2 then
      L8_2 = {}
    end
    L9_2 = L8_2.quality
    if not L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A1_2
      L12_2 = TRSTR
      L12_2 = L12_2["relic.cant_use_socket_is_locked"]
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = L3_1.check_unuseful_relic
      L10_2 = A0_2.relic_def
      L11_2 = A2_2.relics_chain
      if not L11_2 then
        L11_2 = {}
      end
      L12_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if not L9_2 then
        L10_2 = L8_2.quality
        L11_2 = A0_2.relic_def
        L11_2 = L11_2.quality
        if L10_2 < L11_2 then
          L11_2 = A0_2
          L10_2 = A0_2.show_popup
          L12_2 = A1_2
          L13_2 = TRSTR
          L13_2 = L13_2["relic.cant_use_socket_quality"]
          L10_2(L11_2, L12_2, L13_2)
        else
          L11_2 = A0_2
          L10_2 = A0_2.show_popup
          L12_2 = A1_2
          L13_2 = TRSTR
          L13_2 = L13_2["cant_use_relic.used"]
          L10_2(L11_2, L12_2, L13_2)
        end
      else
        L11_2 = A0_2
        L10_2 = A0_2.try_apply_socket_relic
        L12_2 = A2_2
        L13_2 = L8_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

L11_1.on_socket_relic_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = require
    L1_3 = "window.hero_relic.alert_equip_relic_socket"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A2_2.id
    L3_3 = {}
    L4_3 = A0_2.relic_def
    L4_3 = L4_3.id
    L3_3.id = L4_3
    L4_3 = A0_2.tag
    L3_3.tag = L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.accepted
    if L2_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.apply_item
      L4_3 = A1_2
      L5_3 = A2_2.id
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L11_1.try_apply_socket_relic = L12_1
return L11_1
