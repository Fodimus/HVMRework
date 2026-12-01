local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.hero_equip_class"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.enchantment.modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.heroes_tag_filter_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)
L11_1.name = "enchantment_choose_hero"
L11_1.show_sound = "tap_magic"

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/enchantment_choose_hero/window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/enchantment_choose_hero/tabs_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  L1_2 = {}
  A0_2.heroes = L1_2
  L1_2 = pairs
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.heroes
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_filter_tabs
  L1_2(L2_2)
  L1_2 = L4_1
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
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.setup_gui_low_level
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2.ENCHANTING
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 8
  L4_2 = 31
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = {}
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L4_2 = 277
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = 8
  L5_2 = 29
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = {}
  L4_2 = L2_2.size
  L4_2 = L4_2.width
  L5_2 = 279
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
end

L11_1.setup_gui_low_level = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "filter_tag_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "heroes_info."
  L5_2 = A1_2.name
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.name
  if L3_2 == "filter_tag_all" then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "filter_tag_name"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 8
    L5_2 = 58
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
    L3_2 = {}
    L4_2 = L2_2.size
    L4_2 = L4_2.width
    L5_2 = 250
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "filter_tag_name"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = {}
    L4_2 = L2_2.size
    L4_2 = L4_2.width
    L5_2 = 230
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 8
    L5_2 = 78
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  end
  L3_2 = true
  return L3_2
end

L11_1.on_tab_change = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
end

L11_1.rebuild_and_update = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.no_items_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = 1
  L3_2 = 6
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.get_equip_id
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 ~= 0 then
      L7_2 = L3_1.getTotalExp
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L9_2 = L1_2
      L8_2 = L1_2.get_equip_exp
      L10_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2)
      if L7_2 > L8_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.units
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = A0_2
    L8_2 = A0_2.check_available_tag
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = {}
      L9_2 = L6_2.id
      L8_2.id = L9_2
      L9_2 = L6_2.rank
      L8_2.rank = L9_2
      L9_2 = L6_2.level
      L8_2.level = L9_2
      L9_2 = L6_2.stars
      L8_2.stars = L9_2
      L9_2 = L6_2.exp
      L8_2.exp = L9_2
      L9_2 = L6_2.active_skin
      L8_2.active_skin = L9_2
      L9_2 = assert
      L10_2 = L1_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.heroes
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      L9_2 = L9_2(L10_2)
      L10_2 = L1_1.instance
      L10_2 = L10_2.available
      L11_2 = L10_2
      L10_2 = L10_2.get_hero_gs
      L12_2 = L8_2.id
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.gs = L10_2
      L8_2.enchantment_available = false
      L10_2 = {}
      L8_2.equip = L10_2
      L10_2 = 1
      L11_2 = 6
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L15_2 = L9_2
        L14_2 = L9_2.get_equip_id
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 ~= 0 then
          L15_2 = L8_2.equip
          L15_2[L13_2] = L14_2
          L15_2 = L2_1.items
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          L16_2 = L15_2.quality
          if 1 < L16_2 then
            L8_2.has_item = true
            L17_2 = L9_2
            L16_2 = L9_2.get_equip_level
            L18_2 = L13_2
            L16_2 = L16_2(L17_2, L18_2)
            L18_2 = L9_2
            L17_2 = L9_2.get_equip_max_level
            L19_2 = L13_2
            L17_2 = L17_2(L18_2, L19_2)
            if L16_2 < L17_2 then
              L8_2.enchantment_available = true
            end
          end
        end
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.enchantment_available
    L3_3 = A1_3.enchantment_available
    if L2_3 == L3_3 then
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    else
      L2_3 = A0_3.enchantment_available
      return L2_3
    end
  end
  
  L2_2(L3_2, L4_2)
  A0_2.heroes_list = L1_2
end

L11_1.fill_heroes_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L6_1.scroll_list_with_popup_delegate
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_heroes_data
  L3_2(L4_2)
  L3_2 = A0_2.heroes_list
  L2_2.heroes_list = L3_2
  L2_2.window = A0_2
  L3_2 = L0_1.nil_if_empty
  L5_2 = L1_2
  L4_2 = L1_2.getUserString
  L6_2 = "PressSound"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2.press_sound = L3_2
  L3_2 = L0_1.nil_if_empty
  L5_2 = L1_2
  L4_2 = L1_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2.click_sound = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.heroes_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.heroes_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = ui_event_sound
    L4_3 = A0_3.press_sound
    L3_3(L4_3)
    L3_3 = A2_3.enchantment_available
    if not L3_3 then
      L3_3 = A0_3.window
      L4_3 = L3_3
      L3_3 = L3_3.show_popup
      L5_3 = A1_3
      L6_3 = A2_3
      L3_3(L4_3, L5_3, L6_3)
    end
  end
  
  L2_2.show_popup = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/enchantment_choose_hero/hero_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.enchantment_available
    L4_3 = not L4_3
    L5_3 = L9_1.fill_layout
    L7_3 = A1_3
    L6_3 = A1_3.findSkinWidget
    L8_3 = "hero_cell"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3
    L8_3 = {}
    L8_3.disabled = L4_3
    L5_3(L6_3, L7_3, L8_3)
    L6_3 = A1_3
    L5_3 = A1_3.findSkinWidget
    L7_3 = "hero_name"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L10_1.get_hero_name
    L7_3 = A2_3.id
    L6_3 = L6_3(L7_3)
    L5_3.caption = L6_3
    L5_3 = 1
    L6_3 = 6
    L7_3 = 1
    for L8_3 = L5_3, L6_3, L7_3 do
      L9_3 = A2_3.equip
      L9_3 = L9_3[L8_3]
      if L9_3 then
        L9_3 = L5_1.fill_layout
        L11_3 = A1_3
        L10_3 = A1_3.findWidget
        L12_3 = "container_"
        L13_3 = L8_3
        L12_3 = L12_3 .. L13_3
        L10_3 = L10_3(L11_3, L12_3)
        L11_3 = A2_3.equip
        L11_3 = L11_3[L8_3]
        L12_3 = L4_3
        L9_3(L10_3, L11_3, L12_3)
      else
        L9_3 = L5_1.empty_slot
        L11_3 = A1_3
        L10_3 = A1_3.findWidget
        L12_3 = "container_"
        L13_3 = L8_3
        L12_3 = L12_3 .. L13_3
        L10_3, L11_3, L12_3, L13_3 = L10_3(L11_3, L12_3)
        L9_3(L10_3, L11_3, L12_3, L13_3)
      end
    end
    L6_3 = A1_3
    L5_3 = A1_3.findSkinWidget
    L7_3 = "red_dot"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.enchantment_available
    L5_3.visible = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "reason_panel"
    L5_3 = L5_3(L6_3, L7_3)
    if L4_3 then
      L6_3 = A0_3.window
      L7_3 = L6_3
      L6_3 = L6_3.get_reason
      L8_3 = A2_3
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = L5_3
      L7_3 = L5_3.findWidget
      L9_3 = "reason"
      L7_3 = L7_3(L8_3, L9_3)
      L7_3.caption = L6_3
    end
    L5_3.visible = L4_3
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A1_3.enchantment_available
    if L3_3 then
      L3_3 = L7_1
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L4_3 = ui_event_sound
      L5_3 = A0_3.click_sound
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.show
      L6_3 = {}
      L7_3 = A0_3.click_sound
      L6_3.mute = L7_3
      L4_3(L5_3, L6_3)
      L4_3 = application
      L4_3 = L4_3.thread
      L5_3 = L4_3
      L4_3 = L4_3.AddThread
      
      function L6_3()
        local L0_4, L1_4, L2_4
        L0_4 = L3_3
        L1_4 = L0_4
        L0_4 = L0_4.wait_close
        L0_4(L1_4)
        L0_4 = L12_1
        L1_4 = A1_3
        L0_4 = L0_4(L1_4)
        A1_3.enchantment_available = L0_4
        L0_4 = A1_3.enchantment_available
        if not L0_4 then
          L0_4 = L1_2
          L1_4 = L0_4
          L0_4 = L0_4.redrawItemAt
          L2_4 = A2_3
          L0_4(L1_4, L2_4)
        end
      end
      
      L4_3(L5_3, L6_3)
    end
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2.baseclass
    L1_3 = L1_3.onBeginScroll
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = A0_3.window
    L1_3 = L1_3.no_items_popup
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  L3_2 = L2_2
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L1_2.delegate = L3_2
end

L11_1.fill_heroes = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2.heroes_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    if L9_2 == A1_2 then
      L3_2 = L7_2 - 1
      break
    end
  end
  L5_2 = L2_2
  L4_2 = L2_2.moveToPage
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.getWidgetByIndex
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.advisor
  L6_2 = L5_2
  L5_2 = L5_2.show_btn_advise
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L11_1.open_hero_with_pointer = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.has_item
  if L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["ENCHANTING.all_items_already_enchant"]
    return L2_2
  end
  L2_2 = TRSTR
  L2_2 = L2_2["ENCHANTING.no_items_to_enchant"]
  return L2_2
end

L11_1.get_reason = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_reason
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.no_items_popup
  L6_2 = L5_2
  L5_2 = L5_2.show
  L7_2 = A0_2.no_items_popup
  L8_2 = L7_2
  L7_2 = L7_2.get_baloon_pos
  L9_2 = A1_2.absoluteRect
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L11_1.show_popup = L13_1
return L11_1
