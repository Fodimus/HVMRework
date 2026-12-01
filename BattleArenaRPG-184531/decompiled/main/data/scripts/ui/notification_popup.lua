local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.alpha_fade"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.bubble"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  A0_2.widget = A1_2
  A1_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.getUserString
  L6_2 = "ShowSound"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.show_sound = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.isTypeOf
  L6_2 = "ClickCatchWidget"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A1_2.Transform
    if L4_2 then
      L4_2 = L3_1
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      A0_2.fader = L4_2
      L4_2 = A0_2.widget
      L5_2 = L4_2
      L4_2 = L4_2.isUserString
      L6_2 = "origin"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L4_2 = MyGUI
        L4_2 = L4_2.IntPoint
        L4_2 = L4_2.parse
        L5_2 = A0_2.widget
        L6_2 = L5_2
        L5_2 = L5_2.getUserString
        L7_2 = "origin"
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        A0_2._origin = L4_2
      else
        L4_2 = MyGUI
        L4_2 = L4_2.IntPoint
        L5_2 = A0_2.widget
        L5_2 = L5_2.width
        L5_2 = L5_2 / 2
        L6_2 = A0_2.widget
        L6_2 = L6_2.height
        L6_2 = L6_2 / 2
        L4_2 = L4_2(L5_2, L6_2)
        A0_2._origin = L4_2
      end
  end
  else
    L4_2 = error
    L5_2 = "popup widget must be type=\"ClickCatchWidget\""
    L4_2(L5_2)
  end
  A0_2.duration = 3
  L4_2 = L3_2.skin_prefix
  if not L4_2 then
    L4_2 = "ng_common_popup"
  end
  A0_2.skin_prefix = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.init_size
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2.fader
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
  end
  
  A0_2._timeout_slot = L4_2
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.hide
    L4_3(L5_3)
  end
  
  L4_2(L5_2, L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.resizable
  if L2_2 then
    L2_2 = {}
    A0_2.size_data = L2_2
    L2_2 = A0_2.widget
    L4_2 = L2_2
    L3_2 = L2_2.isUserString
    L5_2 = "OriginSize"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A0_2.size_data
      L4_2 = MyGUI
      L4_2 = L4_2.IntSize
      L4_2 = L4_2.parse
      L6_2 = L2_2
      L5_2 = L2_2.getUserString
      L7_2 = "OriginSize"
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2.origin_size = L4_2
      L3_2 = A0_2.size_data
      L3_2._has_origin_size = true
    end
    L4_2 = L2_2
    L3_2 = L2_2.isUserString
    L5_2 = "MaxSize"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A0_2.size_data
      L4_2 = MyGUI
      L4_2 = L4_2.IntSize
      L4_2 = L4_2.parse
      L6_2 = L2_2
      L5_2 = L2_2.getUserString
      L7_2 = "MaxSize"
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2.max_size = L4_2
      L3_2 = A0_2.size_data
      L3_2._has_max_size = true
    end
  end
end

L4_1.init_size = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A0_2.widget
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.findWidget = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A0_2.widget
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.changeWidgetSkin
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.changeWidgetSkin = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._origin
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2._origin
    L2_2 = L2_2.left
    L3_2 = A0_2._origin
    L3_2 = L3_2.top
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    return L1_2
  end
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L4_1.get_origin = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.show_sound
  if A1_2 then
    L3_2 = A1_2.sound
    if L3_2 then
      L2_2 = A1_2.sound
    else
      L3_2 = A1_2.mute
      if L3_2 then
        return
      end
    end
  end
  L3_2 = ui_event_sound
  L4_2 = L2_2
  L3_2(L4_2)
end

L4_1._play_sound = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = A2_2
  if A3_2 then
    L6_2 = L4_2
    L5_2 = L4_2.getUserString
    L7_2 = "NeedResize"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 == "true" then
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = 0
      L7_2 = 0
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = A0_2
      L6_2 = A0_2.isUserString
      L8_2 = "TextOffsets"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = MyGUI
        L6_2 = L6_2.IntRect
        L6_2 = L6_2.parse
        L8_2 = A0_2
        L7_2 = A0_2.getUserString
        L9_2 = "TextOffsets"
        L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2, L9_2)
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
        L7_2 = L6_2.left
        L8_2 = L6_2.right
        L7_2 = L7_2 + L8_2
        L5_2.width = L7_2
        L7_2 = L6_2.top
        L8_2 = L6_2.bottom
        L7_2 = L7_2 + L8_2
        L5_2.height = L7_2
      end
      L6_2 = L4_2.textSize
      L7_2 = false
      while true do
        L8_2 = L6_2.width
        L9_2 = L5_2.width
        L8_2 = L8_2 + L9_2
        L9_2 = L4_2.width
        if not (L8_2 > L9_2) then
          L8_2 = L6_2.height
          L9_2 = L5_2.height
          L8_2 = L8_2 + L9_2
          L9_2 = L4_2.height
        end
        if not (L8_2 > L9_2) or L7_2 then
          break
        end
        L8_2 = A0_2.size
        L9_2 = L8_2.width
        L9_2 = L9_2 + 10
        L8_2.width = L9_2
        L9_2 = L8_2.width
        L10_2 = A3_2.max_size
        L10_2 = L10_2.width
        if L9_2 >= L10_2 then
          L9_2 = math
          L9_2 = L9_2.min
          L10_2 = A3_2.max_size
          L10_2 = L10_2.width
          L11_2 = math
          L11_2 = L11_2.max
          L12_2 = A3_2.origin_size
          L12_2 = L12_2.width
          L13_2 = L6_2.width
          L14_2 = L5_2.width
          L13_2 = L13_2 + L14_2
          L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
          L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
          L8_2.width = L9_2
          L7_2 = true
        end
        A0_2.size = L8_2
        L6_2 = L4_2.textSize
      end
      L7_2 = false
      while true do
        L8_2 = L6_2.height
        L9_2 = L5_2.height
        L8_2 = L8_2 + L9_2
        L9_2 = L4_2.height
        if not (L8_2 > L9_2) or L7_2 then
          break
        end
        L8_2 = A0_2.size
        L9_2 = L8_2.height
        L9_2 = L9_2 + 10
        L8_2.height = L9_2
        L9_2 = L8_2.height
        L10_2 = A3_2.max_size
        L10_2 = L10_2.height
        if L9_2 >= L10_2 then
          L9_2 = A3_2.max_size
          L9_2 = L9_2.height
          L8_2.height = L9_2
          L7_2 = true
        end
        A0_2.size = L8_2
        L6_2 = L4_2.textSize
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L5_1
    L3_2 = A0_2.widget
    L4_2 = "descr"
    L5_2 = A1_2
    L6_2 = A0_2.size_data
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = type
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 == "table" then
      L2_2 = pairs
      L3_2 = A1_2
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = A0_2.widget
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L8_2 = L5_1
          L9_2 = A0_2.widget
          L10_2 = L5_2
          L11_2 = L6_2
          L12_2 = A0_2.size_data
          L8_2(L9_2, L10_2, L11_2, L12_2)
        end
      end
    end
  end
end

L4_1.setup_text = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A2_2 then
    L3_2 = A0_2.widget
    L3_2 = L3_2.size
    L5_2 = A0_2
    L4_2 = A0_2.setup_text
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.size_data
    if L4_2 then
      L4_2 = dw
      if L4_2 == 0 then
        L4_2 = dh
        if L4_2 == 0 then
          goto lbl_55
        end
      end
      L4_2 = A0_2.widget
      L4_2 = L4_2.size
      L5_2 = L4_2.width
      L6_2 = L3_2.width
      L5_2 = L5_2 - L6_2
      L6_2 = L4_2.height
      L7_2 = L3_2.height
      L6_2 = L6_2 - L7_2
      if L5_2 ~= 0 or L6_2 ~= 0 then
        L7_2 = A0_2.size_data
        L7_2 = L7_2.policy
        L7_2 = L7_2[1]
        L5_2 = L5_2 * L7_2
        L7_2 = A0_2.size_data
        L7_2 = L7_2.policy
        L7_2 = L7_2[2]
        L6_2 = L6_2 * L7_2
        L7_2 = A0_2._origin
        L8_2 = A0_2._origin
        L8_2 = L8_2.left
        L8_2 = L8_2 + L5_2
        L7_2.left = L8_2
        L7_2 = A0_2._origin
        L8_2 = A0_2._origin
        L8_2 = L8_2.top
        L8_2 = L8_2 + L6_2
        L7_2.top = L8_2
        if A1_2 then
          L7_2 = A1_2[1]
          L7_2 = L7_2 - L5_2
          A1_2[1] = L7_2
          L7_2 = A1_2[2]
          L7_2 = L7_2 - L6_2
          A1_2[2] = L7_2
        end
      end
    end
  end
  ::lbl_55::
  if A1_2 then
    L3_2 = {}
    L4_2 = A1_2[1]
    L5_2 = A1_2[2]
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L4_2 = A1_2.center
    if L4_2 then
      L4_2 = L3_2[1]
      L5_2 = A0_2.widget
      L5_2 = L5_2.width
      L5_2 = L5_2 * 0.5
      L4_2 = L4_2 - L5_2
      L3_2[1] = L4_2
      L4_2 = L3_2[2]
      L5_2 = A0_2.widget
      L5_2 = L5_2.height
      L5_2 = L5_2 * 0.5
      L4_2 = L4_2 - L5_2
      L3_2[2] = L4_2
    end
    L4_2 = A0_2.widget
    L4_2.position = L3_2
  end
end

L4_1._setup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = A1_2[1]
  L4_2 = A1_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.widget
  L3_2.position = L2_2
end

L4_1._update_position = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2._play_sound
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2._setup
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.fader
  L5_2 = L4_2
  L4_2 = L4_2.show
  L7_2 = A0_2
  L6_2 = A0_2.get_origin
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.show
  L6_2 = A0_2._timeout_slot
  L4_2(L5_2, L6_2)
end

L4_1.show = L6_1

function L6_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_baloon_pos
  L4_2 = A1_2.absoluteRect
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.center = false
  L4_2 = A0_2
  L3_2 = A0_2.show
  L5_2 = L2_2
  L6_2 = ...
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.show_on_widget = L6_1

function L6_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_baloon_pos_vert
  L4_2 = A1_2.absoluteRect
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.center = false
  L4_2 = A0_2
  L3_2 = A0_2.show
  L5_2 = L2_2
  L6_2 = ...
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.show_on_widget_vert = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.close = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L4_1.hide = L6_1

function L6_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.widget
    L1_2 = L1_2.visible
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L4_1.wait_close = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.wait
  L1_2(L2_2)
end

L4_1.wait_animation = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A3_2 then
    A3_2 = 60
  end
  L5_2 = A3_2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L6_2 = L6_2 - L5_2
  L7_2 = A2_2[1]
  L8_2 = A0_2.widget
  L9_2 = A4_2
  if not L9_2 then
    L10_2 = L8_2.width
    L10_2 = L10_2 / 2
    L10_2 = L7_2 - L10_2
    if L5_2 < L10_2 then
      L10_2 = L8_2.width
      L10_2 = L10_2 / 2
      L10_2 = L7_2 + L10_2
      if L6_2 > L10_2 then
        L9_2 = "center"
    end
    else
      L10_2 = application
      L10_2 = L10_2.size
      L10_2 = L10_2.width
      L10_2 = L10_2 / 2
      if L7_2 < L10_2 then
        L9_2 = "left"
      else
        L9_2 = "right"
      end
    end
  end
  if A1_2 == "top" then
    L10_2 = "_down_"
    if L10_2 then
      goto lbl_41
    end
  end
  L10_2 = "_up_"
  ::lbl_41::
  L12_2 = L8_2
  L11_2 = L8_2.changeWidgetSkin
  L13_2 = A0_2.skin_prefix
  L14_2 = L10_2
  L15_2 = L9_2
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2(L12_2, L13_2)
  L11_2 = nil
  L12_2 = nil
  if L9_2 == "center" then
    L13_2 = L8_2.width
    L11_2 = L13_2 / 2
    L12_2 = 0.5
  elseif L9_2 == "left" then
    L13_2 = assert
    L14_2 = tonumber
    L16_2 = L8_2
    L15_2 = L8_2.getUserString
    L17_2 = "CenterOffset"
    L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    L11_2 = L13_2
    L12_2 = 0
  else
    L13_2 = L8_2.width
    L14_2 = assert
    L15_2 = tonumber
    L17_2 = L8_2
    L16_2 = L8_2.getUserString
    L18_2 = "CenterOffset"
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L11_2 = L13_2 - L14_2
    L12_2 = 1
  end
  if A1_2 == "top" then
    L13_2 = {}
    L14_2 = L11_2
    L15_2 = L8_2.height
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L14_2 = {}
    L15_2 = L12_2
    L16_2 = 1
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    return L13_2, L14_2
  else
    L13_2 = {}
    L14_2 = L11_2
    L15_2 = 0
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L14_2 = {}
    L15_2 = L12_2
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    return L13_2, L14_2
  end
end

L4_1.align_h = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A3_2 then
    A3_2 = 40
  end
  L5_2 = A3_2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 - L5_2
  L7_2 = A2_2[2]
  L8_2 = A0_2.widget
  L9_2 = A4_2
  if not L9_2 then
    L10_2 = L8_2.height
    L10_2 = L10_2 / 2
    L10_2 = L7_2 - L10_2
    if L5_2 < L10_2 then
      L10_2 = L8_2.height
      L10_2 = L10_2 / 2
      L10_2 = L7_2 + L10_2
      if L6_2 > L10_2 then
        L9_2 = "center"
    end
    else
      L10_2 = application
      L10_2 = L10_2.size
      L10_2 = L10_2.height
      L10_2 = L10_2 / 2
      if L7_2 < L10_2 then
        L9_2 = "up"
      else
        L9_2 = "down"
      end
    end
  end
  if A1_2 == "right" then
    L10_2 = "_left_"
    if L10_2 then
      goto lbl_41
    end
  end
  L10_2 = "_right_"
  ::lbl_41::
  L12_2 = L8_2
  L11_2 = L8_2.changeWidgetSkin
  L13_2 = A0_2.skin_prefix
  L14_2 = L10_2
  L15_2 = L9_2
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2(L12_2, L13_2)
  L11_2 = nil
  L12_2 = nil
  if L9_2 == "center" then
    L13_2 = L8_2.height
    L11_2 = L13_2 / 2
    L12_2 = 0.5
  elseif L9_2 == "up" then
    L13_2 = assert
    L14_2 = tonumber
    L16_2 = L8_2
    L15_2 = L8_2.getUserString
    L17_2 = "CenterOffset"
    L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    L11_2 = L13_2
    L12_2 = 0
  else
    L13_2 = L8_2.height
    L14_2 = assert
    L15_2 = tonumber
    L17_2 = L8_2
    L16_2 = L8_2.getUserString
    L18_2 = "CenterOffset"
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L11_2 = L13_2 - L14_2
    L12_2 = 1
  end
  if A1_2 == "right" then
    L13_2 = {}
    L14_2 = 0
    L15_2 = L11_2
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L14_2 = {}
    L15_2 = 0
    L16_2 = L12_2
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    return L13_2, L14_2
  else
    L13_2 = {}
    L14_2 = L8_2.width
    L15_2 = L11_2
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L14_2 = {}
    L15_2 = 1
    L16_2 = L12_2
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    return L13_2, L14_2
  end
end

L4_1.align_v = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2.widget
  L6_2 = nil
  L7_2 = {}
  L8_2 = 0.5
  L9_2 = 0.5
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L5_2.width
  L9_2 = L9_2 / 2
  L10_2 = L5_2.height
  L10_2 = L10_2 / 2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  A0_2._side = A1_2
  if A1_2 == "bottom" then
    L9_2 = {}
    L10_2 = A2_2.left
    L11_2 = A2_2.width
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = A2_2.top
    L12_2 = A2_2.height
    L11_2 = L11_2 + L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L6_2 = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.align_h
    L11_2 = A1_2
    L12_2 = L6_2
    L13_2 = A3_2
    L14_2 = A4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L10_2
    L8_2 = L9_2
  elseif A1_2 == "top" then
    L9_2 = {}
    L10_2 = A2_2.left
    L11_2 = A2_2.width
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = A2_2.top
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L6_2 = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.align_h
    L11_2 = A1_2
    L12_2 = L6_2
    L13_2 = A3_2
    L14_2 = A4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L10_2
    L8_2 = L9_2
  elseif A1_2 == "left" then
    L9_2 = {}
    L10_2 = A2_2.left
    L11_2 = A2_2.top
    L12_2 = A2_2.height
    L12_2 = L12_2 / 2
    L11_2 = L11_2 + L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L6_2 = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.align_v
    L11_2 = A1_2
    L12_2 = L6_2
    L13_2 = A3_2
    L14_2 = A4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L10_2
    L8_2 = L9_2
  elseif A1_2 == "right" then
    L9_2 = {}
    L10_2 = A2_2.left
    L11_2 = A2_2.width
    L10_2 = L10_2 + L11_2
    L11_2 = A2_2.top
    L12_2 = A2_2.height
    L12_2 = L12_2 / 2
    L11_2 = L11_2 + L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L6_2 = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.align_v
    L11_2 = A1_2
    L12_2 = L6_2
    L13_2 = A3_2
    L14_2 = A4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L10_2
    L8_2 = L9_2
  elseif A1_2 == "center" then
    L9_2 = {}
    L10_2 = A2_2.left
    L11_2 = A2_2.width
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = A2_2.top
    L12_2 = A2_2.height
    L12_2 = L12_2 / 2
    L11_2 = L11_2 + L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L6_2 = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.changeWidgetSkin
    L11_2 = "ng_common_popup"
    L9_2(L10_2, L11_2)
  else
    L9_2 = error
    L10_2 = "not specified popup side"
    L9_2(L10_2)
  end
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "content"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L11_2 = L5_2
    L10_2 = L5_2.isUserString
    L12_2 = "TextOffsets"
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = MyGUI
      L10_2 = L10_2.IntRect
      L10_2 = L10_2.parse
      L12_2 = L5_2
      L11_2 = L5_2.getUserString
      L13_2 = "TextOffsets"
      L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2, L13_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = {}
      L12_2 = L10_2.left
      L13_2 = L10_2.top
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L9_2.position = L11_2
      L11_2 = {}
      L12_2 = L5_2.width
      L13_2 = L10_2.left
      L12_2 = L12_2 - L13_2
      L13_2 = L10_2.right
      L12_2 = L12_2 - L13_2
      L13_2 = L5_2.height
      L14_2 = L10_2.top
      L13_2 = L13_2 - L14_2
      L14_2 = L10_2.bottom
      L13_2 = L13_2 - L14_2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L9_2.size = L11_2
    end
  end
  L10_2 = A0_2.size_data
  if L10_2 then
    L10_2 = A0_2.size_data
    L10_2.policy = L7_2
    L11_2 = L5_2.size
    L12_2 = L10_2._has_origin_size
    if not L12_2 then
      L13_2 = L5_2
      L12_2 = L5_2.isUserString
      L14_2 = "OriginSize"
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = MyGUI
        L12_2 = L12_2.IntSize
        L12_2 = L12_2.parse
        L14_2 = L5_2
        L13_2 = L5_2.getUserString
        L15_2 = "OriginSize"
        L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2.origin_size = L12_2
      else
        L12_2 = L5_2.size
        L10_2.origin_size = L12_2
      end
    end
    L12_2 = L10_2._has_max_size
    if not L12_2 then
      L13_2 = L5_2
      L12_2 = L5_2.isUserString
      L14_2 = "MaxSize"
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = MyGUI
        L12_2 = L12_2.IntSize
        L12_2 = L12_2.parse
        L14_2 = L5_2
        L13_2 = L5_2.getUserString
        L15_2 = "MaxSize"
        L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2.max_size = L12_2
      else
        L12_2 = L5_2.size
        L10_2.max_size = L12_2
      end
    end
    L12_2 = A0_2.size_data
    L12_2 = L12_2.origin_size
    L5_2.size = L12_2
    L12_2 = L8_2[1]
    L13_2 = L5_2.width
    L14_2 = L11_2.width
    L13_2 = L13_2 - L14_2
    L14_2 = L7_2[1]
    L13_2 = L13_2 * L14_2
    L12_2 = L12_2 + L13_2
    L8_2[1] = L12_2
    L12_2 = L8_2[2]
    L13_2 = L5_2.height
    L14_2 = L11_2.height
    L13_2 = L13_2 - L14_2
    L14_2 = L7_2[2]
    L13_2 = L13_2 * L14_2
    L12_2 = L12_2 + L13_2
    L8_2[2] = L12_2
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L8_2[1]
  L12_2 = L8_2[2]
  L10_2 = L10_2(L11_2, L12_2)
  A0_2._origin = L10_2
  L10_2 = {}
  L11_2 = L6_2[1]
  L12_2 = L8_2[1]
  L11_2 = L11_2 - L12_2
  L12_2 = L6_2[2]
  L13_2 = L8_2[2]
  L12_2 = L12_2 - L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = L10_2[1]
  if L11_2 < 0 then
    L10_2[1] = 0
  end
  L11_2 = L10_2[2]
  if L11_2 < 0 then
    L10_2[2] = 0
  end
  L11_2 = L10_2[1]
  L12_2 = L5_2.width
  L11_2 = L11_2 + L12_2
  L12_2 = application
  L12_2 = L12_2.size
  L12_2 = L12_2.width
  if L11_2 > L12_2 then
    L11_2 = application
    L11_2 = L11_2.size
    L11_2 = L11_2.width
    L12_2 = L5_2.width
    L11_2 = L11_2 - L12_2
    L10_2[1] = L11_2
  end
  L11_2 = L10_2[2]
  L12_2 = L5_2.height
  L11_2 = L11_2 + L12_2
  L12_2 = application
  L12_2 = L12_2.size
  L12_2 = L12_2.height
  if L11_2 > L12_2 then
    L11_2 = application
    L11_2 = L11_2.size
    L11_2 = L11_2.height
    L12_2 = L5_2.height
    L11_2 = L11_2 - L12_2
    L10_2[2] = L11_2
  end
  return L10_2
end

L4_1.align = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._side
  L3_2 = A0_2.widget
  L4_2 = nil
  if L2_2 == "bottom" then
    L5_2 = {}
    L6_2 = A1_2.left
    L7_2 = A1_2.width
    L7_2 = L7_2 / 2
    L6_2 = L6_2 + L7_2
    L7_2 = A1_2.top
    L8_2 = A1_2.height
    L7_2 = L7_2 + L8_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  elseif L2_2 == "top" then
    L5_2 = {}
    L6_2 = A1_2.left
    L7_2 = A1_2.width
    L7_2 = L7_2 / 2
    L6_2 = L6_2 + L7_2
    L7_2 = A1_2.top
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  elseif L2_2 == "left" then
    L5_2 = {}
    L6_2 = A1_2.left
    L7_2 = A1_2.top
    L8_2 = A1_2.height
    L8_2 = L8_2 / 2
    L7_2 = L7_2 + L8_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  elseif L2_2 == "right" then
    L5_2 = {}
    L6_2 = A1_2.left
    L7_2 = A1_2.width
    L6_2 = L6_2 + L7_2
    L7_2 = A1_2.top
    L8_2 = A1_2.height
    L8_2 = L8_2 / 2
    L7_2 = L7_2 + L8_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  elseif L2_2 == "center" then
    L5_2 = {}
    L6_2 = A1_2.left
    L7_2 = A1_2.width
    L7_2 = L7_2 / 2
    L6_2 = L6_2 + L7_2
    L7_2 = A1_2.top
    L8_2 = A1_2.height
    L8_2 = L8_2 / 2
    L7_2 = L7_2 + L8_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  else
    L5_2 = error
    L6_2 = "not specified popup side"
    L5_2(L6_2)
  end
  L5_2 = {}
  L6_2 = L4_2[1]
  L7_2 = A0_2._origin
  L7_2 = L7_2.left
  L6_2 = L6_2 - L7_2
  L7_2 = L4_2[2]
  L8_2 = A0_2._origin
  L8_2 = L8_2.top
  L7_2 = L7_2 - L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L5_2[1]
  if L6_2 < 0 then
    L5_2[1] = 0
  end
  L6_2 = L5_2[2]
  if L6_2 < 0 then
    L5_2[2] = 0
  end
  L6_2 = L5_2[1]
  L7_2 = L3_2.width
  L6_2 = L6_2 + L7_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  if L6_2 > L7_2 then
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L7_2 = L3_2.width
    L6_2 = L6_2 - L7_2
    L5_2[1] = L6_2
  end
  L6_2 = L5_2[2]
  L7_2 = L3_2.height
  L6_2 = L6_2 + L7_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  if L6_2 > L7_2 then
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.height
    L7_2 = L3_2.height
    L6_2 = L6_2 - L7_2
    L5_2[2] = L6_2
  end
  return L5_2
end

L4_1.update_align = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.IntRect
  L3_2 = A1_2.left
  L4_2 = A1_2.top
  L5_2 = A1_2.left
  L6_2 = A1_2.top
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_baloon_pos
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_baloon_pos_point = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.widget
  L3_2 = A1_2.top
  L4_2 = A1_2.height
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  if L3_2 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.align
    L6_2 = "bottom"
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.align
    L6_2 = "top"
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  end
end

L4_1.get_baloon_pos = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.IntRect
  L3_2 = A1_2.left
  L4_2 = A1_2.top
  L5_2 = A1_2.left
  L6_2 = A1_2.top
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_baloon_pos_vert
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_baloon_pos_point_vert = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.widget
  L3_2 = A1_2.left
  L4_2 = A1_2.width
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  if L3_2 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.align
    L6_2 = "right"
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.align
    L6_2 = "left"
    L7_2 = A1_2
    return L4_2(L5_2, L6_2, L7_2)
  end
end

L4_1.get_baloon_pos_vert = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.widget
  L4_2 = L4_2.size
  L5_2 = L4_2.width
  L5_2 = L5_2 + A1_2
  L4_2.width = L5_2
  L5_2 = L4_2.height
  L5_2 = L5_2 + A2_2
  L4_2.height = L5_2
  L5_2 = A0_2.widget
  L5_2.size = L4_2
  L5_2 = A0_2.size_data
  if L5_2 then
    L5_2 = A0_2.size_data
    L5_2 = L5_2.policy
    L5_2 = L5_2[1]
    L5_2 = A1_2 * L5_2
    L6_2 = A0_2.size_data
    L6_2 = L6_2.policy
    L6_2 = L6_2[2]
    L6_2 = A2_2 * L6_2
    L7_2 = A0_2._origin
    if L7_2 then
      L7_2 = A0_2._origin
      L8_2 = A0_2._origin
      L8_2 = L8_2.left
      L8_2 = L8_2 + L5_2
      L7_2.left = L8_2
      L7_2 = A0_2._origin
      L8_2 = A0_2._origin
      L8_2 = L8_2.top
      L8_2 = L8_2 + L6_2
      L7_2.top = L8_2
    end
    if A3_2 then
      L7_2 = A3_2[1]
      L7_2 = L7_2 - L5_2
      A3_2[1] = L7_2
      L7_2 = A3_2[2]
      L7_2 = L7_2 - L6_2
      A3_2[2] = L7_2
    end
  end
  return A3_2
end

L4_1.resize = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.widget
  L1_2 = L1_2.visible
  return L1_2
end

L4_1.is_visible = L6_1
return L4_1
