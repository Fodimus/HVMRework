local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.bubble"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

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
  L4_2 = A1_2.Transform
  if L4_2 then
    L4_2 = L1_1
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
  else
    L4_2 = error
    L5_2 = "popup widget must has \"Transform\""
    L4_2(L5_2)
  end
  A0_2.duration = 5
  L4_2 = L3_2.skin_prefix
  if not L4_2 then
    L4_2 = "ng_common_popup"
  end
  A0_2.skin_prefix = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.init_size
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
  end
  
  L4_2(L5_2, L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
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
  L4_2 = os
  L4_2 = L4_2.time
  L4_2 = L4_2()
  A0_2.show_time = L4_2
  L4_2 = A0_2.animate_widget_scale
  L5_2 = A0_2.widget
  L6_2 = 1
  L7_2 = 0.2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.is_showed = true
  L4_2 = A0_2.widget
  L4_2.visible = true
end

L4_1.show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.animate_widget_scale
  L2_2 = A0_2.widget
  L3_2 = 0
  L4_2 = 0.2
  L1_2(L2_2, L3_2, L4_2)
  A0_2.is_showed = nil
end

L4_1.hide = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.show_time
  if L1_2 then
    L1_2 = os
    L1_2 = L1_2.time
    L1_2 = L1_2()
    L2_2 = A0_2.show_time
    L1_2 = L1_2 - L2_2
    L2_2 = A0_2.duration
    if L1_2 > L2_2 then
      A0_2.show_time = nil
      L3_2 = A0_2
      L2_2 = A0_2.hide
      L2_2(L3_2)
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A3_2 or L6_2
  if not A3_2 or not A3_2 then
    L6_2 = 1
  end
  L7_2 = A4_2 or L7_2
  if not A4_2 then
    L7_2 = 1
  end
  L8_2 = L3_1.build_sequency
  L9_2 = {}
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerScale
  L14_2 = A1_2
  L13_2 = L13_2(L14_2)
  L14_2 = A1_2.Scale
  L12_2.Begin = L14_2
  L12_2.End = L6_2
  L12_2[1] = L13_2
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerAlpha
  L15_2 = A2_2
  L14_2 = L14_2(L15_2)
  L15_2 = A2_2.Alpha
  L13_2.Begin = L15_2
  L13_2.End = L6_2
  L13_2[1] = L14_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.time = L7_2
  
  function L12_2()
    local L0_3, L1_3
    L0_3 = L6_2
    L0_3 = L0_3 == 1
    A5_2.visible = L0_3
  end
  
  L10_2.on_end = L12_2
  L10_2[1] = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L10_2 = A0_2
  L9_2 = A0_2.AddThread
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.Start
  L9_2(L10_2)
  return L8_2
end

L4_1.do_animate = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.Transform
  if not L3_2 then
    L3_2 = error
    L4_2 = "widget not animated"
    L3_2(L4_2)
  end
  L3_2 = custom_origin
  if not L3_2 then
    L3_2 = {}
    L4_2 = A0_2.width
    L4_2 = L4_2 / 2
    L5_2 = A0_2.height
    L5_2 = L5_2 / 2
    L3_2[1] = L4_2
    L3_2[2] = L5_2
  end
  A0_2.Origin = L3_2
  L4_2 = L4_1.do_animate
  L5_2 = A0_2.Thread
  L6_2 = A0_2.Transform
  L7_2 = A0_2.Color
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A0_2
  return L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L4_1.animate_widget_scale = L5_1
return L4_1
