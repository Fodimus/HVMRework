local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2._window = A1_2
  if A2_2 then
    L5_2 = A1_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      goto lbl_11
    end
  end
  L5_2 = A1_2.root
  ::lbl_11::
  A0_2._container = L5_2
  L5_2 = {}
  A0_2._tabs = L5_2
  L5_2 = pairs
  L6_2 = A3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if not A4_2 then
      A4_2 = L8_2
    end
    L10_2 = A0_2._container
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "goto_"
    L13_2 = L8_2
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L10_2 = error
      L11_2 = "not found widget "
      L12_2 = "goto_"
      L13_2 = L8_2
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2 = L10_2(L11_2)
    end
    L11_2 = {}
    L11_2.data = L9_2
    L11_2.button = L10_2
    L12_2 = A0_2._container
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "notification_"
    L15_2 = L8_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L13_2 = L10_2
      L12_2 = L10_2.findSkinWidget
      L14_2 = "notification"
      L12_2 = L12_2(L13_2, L14_2)
    end
    L11_2.notification = L12_2
    L12_2 = log
    L12_2 = L12_2.debug
    L13_2 = "tab_bar: add tab "
    L14_2 = L8_2
    if L9_2 then
      L15_2 = "not empty"
      if L15_2 then
        goto lbl_60
      end
    end
    L15_2 = "empty"
    ::lbl_60::
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = A0_2._tabs
    L12_2[L8_2] = L11_2
    L12_2 = L1_1.setup_button_click
    L13_2 = L11_2.button
    
    function L14_2()
      local L0_3, L1_3, L2_3
      L0_3 = A1_2.on_tab_click
      if L0_3 then
        L0_3 = A1_2
        L1_3 = L0_3
        L0_3 = L0_3.on_tab_click
        L2_3 = L11_2
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.activate
          L2_3 = L11_2
          L0_3(L1_3, L2_3)
        end
      else
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.activate
        L2_3 = L11_2
        L0_3(L1_3, L2_3)
      end
    end
    
    L12_2(L13_2, L14_2)
  end
  if A4_2 then
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "tab_bar: activate tab "
    L7_2 = A4_2
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.activate
    L7_2 = A0_2._tabs
    L7_2 = L7_2[A4_2]
    L5_2(L6_2, L7_2)
  end
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2._tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = false
    L7_2 = L5_2.data
    L7_2 = L7_2.get_need_notification
    if L7_2 then
      L7_2 = L5_2.data
      L8_2 = L7_2
      L7_2 = L7_2.get_need_notification
      L7_2 = L7_2(L8_2)
      L6_2 = L7_2
    end
    L8_2 = A0_2
    L7_2 = A0_2.set_notification
    L9_2 = L4_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L2_1.update_notifications = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._active
  if L2_2 then
    L3_2 = L2_2.data
    L3_2 = L3_2.on_hide
    if L3_2 then
      L3_2 = L2_2.data
      L4_2 = L3_2
      L3_2 = L3_2.on_hide
      L3_2(L4_2)
    end
  end
  A0_2._active = A1_2
  L3_2 = pairs
  L4_2 = A0_2._tabs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._active
    L8_2 = L7_2 == L8_2
    L9_2 = L7_2.selected_bg
    if L9_2 then
      L9_2 = L7_2.selected_bg
      L9_2.visible = L8_2
      L9_2 = L7_2.button
      L10_2 = not L8_2
      L9_2.visible = L10_2
    else
      L9_2 = L7_2.button
      L9_2.stateSelected = L8_2
    end
  end
  L3_2 = A0_2._window
  L3_2 = L3_2.on_tab_change
  if L3_2 then
    L3_2 = A0_2._window
    L3_2 = L3_2.on_tab_change
    L4_2 = A0_2._window
    L5_2 = A0_2._active
    L5_2 = L5_2.data
    L6_2 = L2_2 or L6_2
    if L2_2 then
      L6_2 = L2_2.data
    end
    L3_2(L4_2, L5_2, L6_2)
  end
  if A1_2 then
    L3_2 = A1_2.data
    L3_2 = L3_2.on_show
    if L3_2 then
      L3_2 = A1_2.data
      L4_2 = L3_2
      L3_2 = L3_2.on_show
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2._window
  L3_2 = L3_2.on_tab_changed
  if L3_2 then
    L3_2 = A0_2._window
    L3_2 = L3_2.on_tab_changed
    L4_2 = A0_2._window
    L3_2(L4_2)
  end
end

L2_1.activate = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.getChildCount
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = 120
  L4_2 = 103
  L5_2 = 4
  L6_2 = pairs
  L7_2 = A0_2._tabs
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L2_2 = L2_2 + 1
  end
  L6_2 = L4_2 or L6_2
  if not (L5_2 <= L2_2) or not L4_2 then
    L6_2 = L3_2
  end
  L7_2 = 0
  L8_2 = 1
  L9_2 = L1_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2._container
    L13_2 = L12_2
    L12_2 = L12_2.getChildAt
    L14_2 = L11_2 - 1
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L13_2 = string
      L13_2 = L13_2.sub
      L14_2 = L12_2.name
      L15_2 = 6
      L16_2 = L12_2.name
      L16_2 = #L16_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L12_2.visible = false
      L14_2 = A0_2._tabs
      L14_2 = L14_2[L13_2]
      if L14_2 then
        L12_2.visible = true
        L14_2 = MyGUI
        L14_2 = L14_2.IntPoint
        L15_2 = L7_2
        L16_2 = 0
        L14_2 = L14_2(L15_2, L16_2)
        L12_2.position = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L6_2
        L16_2 = 27
        L14_2 = L14_2(L15_2, L16_2)
        L12_2.size = L14_2
        L7_2 = L7_2 + L6_2
      end
    end
  end
end

L2_1.reload_tabs = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._active
  L1_2 = L1_2.data
  return L1_2
end

L2_1.get_current_tab = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._tabs
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.notification
  if L3_2 then
    L3_2.visible = A2_2
  end
end

L2_1.set_notification = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.data
    L6_2 = L6_2.on_close
    if L6_2 then
      L6_2 = L5_2.data
      L7_2 = L6_2
      L6_2 = L6_2.on_close
      L6_2(L7_2)
    end
  end
end

L2_1.on_close = L3_1
return L2_1
