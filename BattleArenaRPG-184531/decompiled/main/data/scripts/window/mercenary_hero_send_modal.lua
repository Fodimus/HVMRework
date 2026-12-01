local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "mercenary_hero_send_modal"
L8_1.parent_visible = true

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/mercenary/hero_send_window.layout"
  L1_2 = L8_1.get_available_heroes
  L1_2 = L1_2()
  A0_2.player_heroes = L1_2
  A0_2.hero = nil
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.hero
  return L1_2
end

L8_1.get_hero = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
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
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.window = A0_2
  L2_2.list = L1_2
  L3_2 = A0_2.player_heroes
  L2_2.items = L3_2
  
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
    L4_3 = "ui/mercenary/hero_send_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    return L2_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = L4_1.instance
    L4_3 = L4_3.model
    L4_3 = L4_3.donated_heroes
    L5_3 = A2_3.id
    L4_3 = L4_3[L5_3]
    if L4_3 then
      L5_3 = L4_3.level
      if L5_3 ~= 0 then
        L5_3 = L6_1.fill_layout
        L7_3 = A1_3
        L6_3 = A1_3.findSkinWidget
        L8_3 = "hero_cell"
        L6_3 = L6_3(L7_3, L8_3)
        L7_3 = A2_3
        L8_3 = {}
        L8_3.disabled = true
        L5_3(L6_3, L7_3, L8_3)
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "hero_cell"
        L5_3 = L5_3(L6_3, L7_3)
        L5_3.enabled = false
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "hero_choose_tick"
        L5_3 = L5_3(L6_3, L7_3)
        L5_3.visible = true
    end
    else
      L5_3 = L6_1.fill_layout
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "hero_cell"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = A2_3
      L5_3(L6_3, L7_3)
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_cell"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.enabled = true
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_choose_tick"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.visible = false
    end
    L5_3 = math
    L5_3 = L5_3.floor
    L6_3 = L2_1.settings
    L6_3 = L6_3.protect_income_base
    L7_3 = L2_1.settings
    L7_3 = L7_3.protect_income_multiplier
    L8_3 = A2_3.gs
    L7_3 = L7_3 * L8_3
    L6_3 = L6_3 + L7_3
    L6_3 = L6_3 + 0.5
    L5_3 = L5_3(L6_3)
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "gold_protect_in_hour"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L5_1.int_to_string
    L8_3 = L5_3
    L7_3 = L7_3(L8_3)
    L8_3 = "#ffffff"
    L9_3 = TRSTR
    L9_3 = L9_3.icon_gold
    L7_3 = L7_3 .. L8_3 .. L9_3
    L6_3.caption = L7_3
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = L1_2
    L4_3 = L3_3
    L3_3 = L3_3.getWidgetByIndex
    L5_3 = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "hero_cell"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3 = L4_3.enabled
    if L4_3 then
      L4_3 = A0_3.window
      L4_3 = L4_3.thread
      L5_3 = L4_3
      L4_3 = L4_3.AddThread
      
      function L6_3()
        local L0_4, L1_4
        L0_4 = A0_3.window
        L0_4 = L0_4.show_confirm
        
        function L1_4()
          local L0_5, L1_5, L2_5
          L0_5 = A0_3.window
          L1_5 = {}
          L2_5 = A1_3.id
          L1_5.id = L2_5
          L0_5.hero = L1_5
          L0_5 = A0_3.window
          L1_5 = L0_5
          L0_5 = L0_5.close
          L2_5 = {}
          L2_5.sound = "tap_gui"
          L0_5(L1_5, L2_5)
        end
        
        L0_4(L1_4)
      end
      
      L4_3(L5_3, L6_3)
    else
      L4_3 = A0_3.window
      L4_3 = L4_3.popup
      L5_3 = L4_3
      L4_3 = L4_3.show_on_widget
      L6_3 = L3_3
      L7_3 = TRSTR
      L7_3 = L7_3["mercenary.alert.already_sent"]
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3)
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
  
  L2_2.onBeginScroll = L3_2
  L1_2.delegate = L2_2
end

L8_1.fill_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.show_and_wait
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["mercenary.alert.send_hero_header"]
  L2_2.caption = L3_2
  L3_2 = TRSTR
  L3_2 = L3_2["mercenary.alert.send_hero"]
  L2_2.text = L3_2
  L2_2.fade_top = true
  L3_2 = {}
  L3_2.mute = true
  L2_2.ok = L3_2
  L3_2 = {}
  L3_2.red = true
  L2_2.cancel = L3_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "ok" then
    if A0_2 then
      L1_2 = A0_2
      L1_2()
    end
    L1_2 = true
    return L1_2
  end
end

L8_1.show_confirm = L9_1

function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = {}
  L1_2 = 1
  L2_2 = pairs
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if 0 < L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L0_2
      L10_2 = L6_2
      L9_2 = L6_2.dump
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L0_2[L1_2]
      L8_2 = L4_1.instance
      L8_2 = L8_2.available
      L9_2 = L8_2
      L8_2 = L8_2.get_hero_gs
      L10_2 = L6_2.id
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.gs = L8_2
      L1_2 = L1_2 + 1
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L0_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L0_2
end

L8_1.get_available_heroes = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.on_window_close_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L9_1
return L8_1
