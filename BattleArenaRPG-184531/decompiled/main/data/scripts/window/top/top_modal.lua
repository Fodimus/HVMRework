local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.load_ui"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tab_bar"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_page_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.highlighter"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.busy_indicator"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.context"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "top_modal"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/top/top_window.layout"
  L2_2 = true
  L3_2 = L10_1
  L4_2 = L3_2
  L3_2 = L3_2.is_canvas
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.app
    L4_2 = L3_2
    L3_2 = L3_2.GetCanvasNetwork
    L3_2 = L3_2(L4_2)
    if L3_2 == "yandex" or L3_2 == "esprit" or L3_2 == "web" or L3_2 == "crazygames" or L3_2 == "ag" or L3_2 == "fbgames" or L3_2 == "joyplix" then
      L2_2 = false
    end
  else
    L3_2 = L10_1
    L4_2 = L3_2
    L3_2 = L3_2.get_platform
    L3_2 = L3_2(L4_2)
    if L3_2 == "winrt" then
      L2_2 = false
    end
  end
  L3_2 = {}
  L4_2 = require
  L5_2 = "window.top.squad_tab"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L6_2 = "ui/top/squad_tab.layout"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.squad = L4_2
  L4_2 = require
  L5_2 = "window.top.advertisement_tab"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L6_2 = "ui/top/advertisement_tab.layout"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.advertisement = L4_2
  L4_2 = require
  L5_2 = "window.top.player_tab"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L6_2 = "ui/top/player_tab.layout"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.player = L4_2
  A0_2.tabs = L3_2
  if L2_2 then
    L3_2 = A0_2.tabs
    L4_2 = require
    L5_2 = "window.top.friend_tab"
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2
    L6_2 = "ui/top/player_tab.layout"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.friend = L4_2
  end
  L3_2 = "advertisement"
  L4_2 = A1_2.tab
  if not L4_2 then
    L4_2 = L3_2
  end
  L5_2 = assert
  L6_2 = A0_2.tabs
  L7_2 = L4_2 or L7_2
  if not L4_2 then
    L7_2 = L3_2
  end
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  A0_2.active = L5_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.active
  L5_2 = L5_2.name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tabs
  L1_2 = L1_2.friend
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "goto_friend"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "window"
  L4_2 = {}
  L5_2 = "window_show"
  L4_2.k1 = "rating"
  L4_2[1] = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.active
  if L1_2 then
    L1_2 = A0_2.active
    L1_2 = L1_2.on_show_modal
    if L1_2 then
      L1_2 = A0_2.active
      L2_2 = L1_2
      L1_2 = L1_2.on_show_modal
      L1_2(L2_2)
    end
  end
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.active = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.fill_data
  L2_2(L3_2)
  L2_2 = true
  return L2_2
end

L11_1.on_tab_change = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active
  if L2_2 then
    L2_2 = A0_2.active
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.on_window_close
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.on_window_close
      L6_2(L7_2)
    end
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L6_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_error_msg = L12_1
L12_1 = L0_1.class
L13_1 = L4_1
L12_1 = L12_1(L13_1)
L11_1.base_tab = L12_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.self_index = -1
  L3_2 = {}
  A0_2.elements = L3_2
  L3_2 = {}
  A0_2.animated_elements = L3_2
  A0_2.animate_phase = 0
  L3_2 = A1_2.thread
  A0_2.thread = L3_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.on_data_loaded = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_loading
  L1_2(L2_2)
  L1_2 = A0_2.elements
  if not L1_2 then
    L1_2 = {}
  end
  A0_2.elements = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2.window
      L0_4 = L0_4.closed
      return L0_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    A0_2._loading_thread = nil
    if not L0_3 then
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.show_error_msg
      L3_3 = TRSTR
      L4_3 = "top.load_error."
      L5_3 = A0_2.name
      L4_3 = L4_3 .. L5_3
      L3_3 = L3_3[L4_3]
      L1_3(L2_3, L3_3)
    else
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "scroll_w"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L3_3 = L1_3
        L2_3 = L1_3.updateData
        L2_3(L3_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.on_data_loaded
      L2_3(L3_3)
    end
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._loading_thread = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loading_thread
  L1_2(L2_2, L3_2)
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._loading_thread
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._loading_thread
    L1_2(L2_2, L3_2)
    A0_2._loading_thread = nil
  end
end

L12_1.stop_loading = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.self_index
  if 0 < L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "scroll_w"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L8_1.animate_scroll_item
    L3_2 = A0_2
    L4_2 = L1_2
    L5_2 = A0_2.self_index
    L2_2(L3_2, L4_2, L5_2)
  end
end

L12_1.animate_self_find = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L12_1.cancel_loading = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = {}
  L2_2.tab = A0_2
  L2_2.list = L1_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.tab
    L1_3 = L1_3.elements
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.tab
    L2_3 = L2_3.elements
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.tab
    L4_3 = L4_3.element_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "info"
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L6_3 = L4_3
      L5_3 = L4_3.eventMouseButtonClick
      
      function L7_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4
        L0_4 = A0_3.list
        L1_4 = L0_4
        L0_4 = L0_4.getIndexByWidget
        L2_4 = A1_3
        L0_4 = L0_4(L1_4, L2_4)
        L1_4 = MyGUI
        L1_4 = L1_4.ITEM_NONE
        if L0_4 ~= L1_4 then
          L1_4 = A0_3.tab
          L1_4 = L1_4.elements
          L2_4 = L0_4 + 1
          L1_4 = L1_4[L2_4]
          if L1_4 then
            L2_4 = A0_3
            L3_4 = L2_4
            L2_4 = L2_4.on_info_click
            L4_4 = L1_4
            L2_4(L3_4, L4_4)
          end
        end
      end
      
      L5_3(L6_3, L7_3)
    end
    L6_3 = L3_3
    L5_3 = L3_3.findWidget
    L7_3 = "cell"
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L7_3 = L5_3
      L6_3 = L5_3.eventMouseButtonClick
      
      function L8_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4
        L0_4 = A0_3.list
        L1_4 = L0_4
        L0_4 = L0_4.getIndexByWidget
        L2_4 = A1_3
        L0_4 = L0_4(L1_4, L2_4)
        L1_4 = MyGUI
        L1_4 = L1_4.ITEM_NONE
        if L0_4 ~= L1_4 then
          L1_4 = A0_3.tab
          L1_4 = L1_4.elements
          L2_4 = L0_4 + 1
          L1_4 = L1_4[L2_4]
          if L1_4 then
            L2_4 = A0_3
            L3_4 = L2_4
            L2_4 = L2_4.on_info_click
            L4_4 = L1_4
            L2_4(L3_4, L4_4)
          end
        end
      end
      
      L6_3(L7_3, L8_3)
    end
    L6_3 = A0_3.tab
    L6_3 = L6_3.on_delegate_create
    if L6_3 then
      L6_3 = A0_3.tab
      L7_3 = L6_3
      L6_3 = L6_3.on_delegate_create
      L8_3 = A0_3
      L9_3 = A1_3
      L10_3 = L3_3
      L6_3(L7_3, L8_3, L9_3, L10_3)
    end
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_3.tab
    L5_3 = L4_3
    L4_3 = L4_3.fill_element_layout
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3.index
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.tab
    L3_3 = L2_3
    L2_3 = L2_3.on_element_click
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_info_click = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = A0_3.tab
    L4_3 = L3_3
    L3_3 = L3_3.on_element_click
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L12_1.setup_list = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
end

L12_1.on_delegate_create = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.index
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.redrawItemAt
    L4_2 = A1_2.index
    L4_2 = L4_2 - 1
    L2_2(L3_2, L4_2)
  end
end

L12_1.update_element = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.update = L13_1
return L11_1
