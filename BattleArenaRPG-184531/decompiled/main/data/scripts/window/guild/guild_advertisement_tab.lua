local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.top.advertisement_tab"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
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
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    A0_2._loading_thread = nil
    if not L0_3 then
      L1_3 = L2_1.show
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3.ERROR
      L2_3.title = L3_3
      L3_3 = TRSTR
      L3_3 = L3_3["top.load_error.squad"]
      L2_3.text = L3_3
      L1_3(L2_3)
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

L3_1.on_show_tab = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_list
  L1_2(L2_2)
end

L3_1.on_data_loaded = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.update = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_window_close = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
end

L3_1.update_button = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = L1_2.size
    L3_2 = L3_2.width
    L4_2 = 270
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.size = L2_2
    L3_2 = L1_2
    L2_2 = L1_2.redrawAllItems
    L2_2(L3_2)
  end
end

L3_1.update_list = L4_1
return L3_1
