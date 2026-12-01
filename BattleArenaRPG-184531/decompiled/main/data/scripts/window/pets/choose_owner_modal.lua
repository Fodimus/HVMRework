local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "choose_owner_modal"
L7_1.parent_visible = true
L8_1 = 73
L9_1 = 5

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/pets/choose_owner_wnd.layout"
  A0_2._pet = A1_2
  L3_2 = L7_1.get_available_heroes
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  A0_2.player_heroes = L3_2
  A0_2.hero = A2_2
end

L7_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = pairs
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level
    if 0 < L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.can_linked_with_hero
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L1_2
        L11_2 = L7_2
        L10_2 = L7_2.dump
        L10_2, L11_2 = L10_2(L11_2)
        L8_2(L9_2, L10_2, L11_2)
        L8_2 = L1_2[L2_2]
        L9_2 = L3_1.instance
        L9_2 = L9_2.available
        L10_2 = L9_2
        L9_2 = L9_2.get_hero_gs
        L11_2 = L7_2.id
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.gs = L9_2
        L2_2 = L2_2 + 1
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L1_2
end

L7_1.get_available_heroes = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pets_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = L5_1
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
  A0_2.popup = L1_2
  L1_2 = A0_2._pet
  L1_2 = L1_2.def
  L1_2 = L1_2.tags
  L1_2 = L1_2[1]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tag_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["pet_info.owner_tab.tag_info"]
  L6_2 = TRSTR
  L7_2 = "icon_"
  L8_2 = L1_2
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L4_2.tag = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L7_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.hero
  return L1_2
end

L7_1.get_hero = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = {}
  L2_2.is_free = true
  L1_2[1] = L2_2
  A0_2.units = L1_2
  L1_2 = {}
  A0_2.lock_units = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.player_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.pet_id
    if L6_2 then
      L6_2 = L5_2.pet_id
      if L6_2 ~= 0 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_2.lock_units
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
    end
    else
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2.units
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L1_2 = next
  L2_2 = A0_2.lock_units
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  A0_2._need_not_available = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L7_1.fill_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pets_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.setup_scroll_list_as_static_container
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = next
  L4_2 = A0_2.units
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2.visible = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.create_delegate
  L4_2 = L1_2
  L5_2 = A0_2.units
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "separator"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "not_available_pets_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._need_not_available
  if L4_2 then
    L2_2.visible = true
    L3_2.visible = true
    L5_2 = A0_2
    L4_2 = A0_2.create_delegate
    L6_2 = L3_2
    L7_2 = A0_2.lock_units
    L4_2(L5_2, L6_2, L7_2)
  else
    L2_2.visible = false
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_area
  L4_2(L5_2)
end

L7_1.setup_window = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1
  L3_2 = L9_1
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A0_2.units
  L5_2 = #L5_2
  L5_2 = L5_2 / L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 * L2_2
  L6_2 = A0_2._need_not_available
  if L6_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "separator"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2.position
    L8_2 = L8_2.left
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.position = L7_2
    L7_2 = L6_2.size
    L7_2 = L7_2.height
    L5_2 = L5_2 + L7_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "not_available_pets_list"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2.position
    L9_2 = L9_2.left
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L8_2 = math
    L8_2 = L8_2.ceil
    L9_2 = A0_2.lock_units
    L9_2 = #L9_2
    L9_2 = L9_2 / L3_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2 * L8_2
    L9_2 = L5_2 + L9_2
    L5_2 = L9_2 + 8
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L1_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L2_2 + 20
  L10_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L1_2.canvasSize = L6_2
end

L7_1.update_area = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L0_1.class
  L4_2 = L6_1.scroll_list_with_popup_delegate
  L3_2 = L3_2(L4_2)
  L3_2.items = A2_2
  L3_2.window = A0_2
  L3_2._list = A1_2
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L3_2.getItemsCount = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L3_2.getItemData = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/pets/hero_owner_choose_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    return L2_3
  end
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L5_3 = A1_3
    L4_3 = A1_3.findSkinWidget
    L6_3 = "hero_cell"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = A1_3
    L5_3 = A1_3.findSkinWidget
    L7_3 = "free_cell"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.visible = false
    L4_3.visible = true
    L6_3 = A2_3.is_free
    if L6_3 then
      L5_3.visible = true
      L4_3.visible = false
      return
    end
    L6_3 = A2_3.pet_id
    if L6_3 then
      L6_3 = A2_3.pet_id
      L6_3 = L6_3 ~= 0
    end
    L7_3 = A0_3.window
    L7_3 = L7_3.hero
    if L7_3 then
      L7_3 = A0_3.window
      L7_3 = L7_3.hero
      L8_3 = A2_3.id
      if L7_3 == L8_3 then
        L7_3 = L4_1.fill_layout
        L8_3 = L4_3
        L9_3 = A2_3
        L10_3 = {}
        L10_3.disabled = true
        L7_3(L8_3, L9_3, L10_3)
        L8_3 = A1_3
        L7_3 = A1_3.findWidget
        L9_3 = "hero_choose_tick"
        L7_3 = L7_3(L8_3, L9_3)
        L7_3.visible = true
    end
    else
      L7_3 = L4_1.fill_layout
      L8_3 = L4_3
      L9_3 = A2_3
      L10_3 = {}
      L10_3.disabled = L6_3
      L7_3(L8_3, L9_3, L10_3)
      L8_3 = A1_3
      L7_3 = A1_3.findWidget
      L9_3 = "hero_choose_tick"
      L7_3 = L7_3(L8_3, L9_3)
      L7_3.visible = false
    end
  end
  
  L3_2.updateWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A1_2
    L4_3 = L3_3
    L3_3 = L3_3.getWidgetByIndex
    L5_3 = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.window
    L4_3 = L4_3.hero
    if L4_3 then
      L4_3 = A0_3.window
      L4_3 = L4_3.hero
      L5_3 = A1_3.id
      if L4_3 == L5_3 then
        L4_3 = A0_3.window
        L4_3 = L4_3.popup
        L5_3 = L4_3
        L4_3 = L4_3.show_on_widget
        L6_3 = L3_3
        L7_3 = TRSTR
        L7_3 = L7_3["pet_info.owner_tab.already_choose"]
        L4_3(L5_3, L6_3, L7_3)
    end
    else
      L4_3 = A1_3.pet_id
      if L4_3 then
        L4_3 = A1_3.pet_id
        if L4_3 ~= 0 then
          L4_3 = A0_3.window
          L4_3 = L4_3.popup
          L5_3 = L4_3
          L4_3 = L4_3.show_on_widget
          L6_3 = L3_3
          L7_3 = TRSTR
          L7_3 = L7_3["pet_info.owner_tab.choosed"]
          L4_3(L5_3, L6_3, L7_3)
      end
      else
        L4_3 = A0_3.window
        L4_3 = L4_3.thread
        L5_3 = L4_3
        L4_3 = L4_3.AddThread
        
        function L6_3()
          local L0_4, L1_4, L2_4
          L0_4 = A0_3.window
          L0_4 = L0_4.show_confirm
          
          function L1_4()
            local L0_5, L1_5, L2_5
            L0_5 = A0_3.window
            L1_5 = A1_3.id
            L0_5.hero = L1_5
            L0_5 = A0_3.window
            L1_5 = L0_5
            L0_5 = L0_5.close
            L2_5 = {}
            L2_5.sound = "tap_gui"
            L0_5(L1_5, L2_5)
          end
          
          L2_4 = A0_3.window
          L2_4 = L2_4.hero
          L0_4(L1_4, L2_4)
        end
        
        L4_3(L5_3, L6_3)
      end
    end
  end
  
  L3_2.onItemClick = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.popup
    if L1_3 then
      L1_3 = A0_3.window
      L1_3 = L1_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.hide
      L1_3(L2_3)
    end
  end
  
  L3_2.onBeginScroll = L4_2
  A1_2.delegate = L3_2
  L4_2 = L8_1
  L5_2 = L9_1
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = #A2_2
  L7_2 = L7_2 / L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A1_2.size
  L8_2 = L8_2.width
  L9_2 = L6_2 * L4_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A1_2.size
  L8_2 = L8_2.width
  L9_2 = L6_2 * L4_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.canvasSize = L7_2
end

L7_1.create_delegate = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["pet_info.owner_tab.alert.change"]
    L3_2 = TRSTR
    L3_2 = L3_2["pet_info.owner_tab.alert.title"]
    L4_2 = L2_1.show_and_wait
    L5_2 = {}
    L5_2.caption = L3_2
    L5_2.text = L2_2
    L5_2.fade_top = true
    L6_2 = {}
    L6_2.mute = true
    L5_2.ok = L6_2
    L6_2 = {}
    L6_2.red = true
    L5_2.cancel = L6_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "ok" then
      if A0_2 then
        L4_2 = A0_2
        L4_2()
      end
      L4_2 = true
      return L4_2
    end
  else
    if A0_2 then
      L2_2 = A0_2
      L2_2()
    end
    L2_2 = true
    return L2_2
  end
end

L7_1.show_confirm = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L7_1.on_window_close_pressed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L10_1
return L7_1
