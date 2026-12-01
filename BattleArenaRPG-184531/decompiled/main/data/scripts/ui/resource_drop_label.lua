local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.icon"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.counter"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_label"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.drop_target"
L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
L9_1 = pairs
L10_1 = L7_1
L9_1, L10_1, L11_1 = L9_1(L10_1)
for L12_1, L13_1 in L9_1, L10_1, L11_1 do
  L14_1 = type
  L15_1 = L13_1
  L14_1 = L14_1(L15_1)
  if L14_1 == "function" then
    L8_1[L12_1] = L13_1
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  A0_2._lockers = L3_2
  L3_2 = L7_1._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._icon
  L3_2 = L3_2._widget
  L4_2 = L3_2
  L3_2 = L3_2.getUserString
  L5_2 = "resource"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._resource_name = L3_2
  L3_2 = assert
  L4_2 = L2_1.instance
  L4_2 = L4_2.resources
  L5_2 = A0_2._resource_name
  L4_2 = L4_2[L5_2]
  L5_2 = "unknown resource "
  L6_2 = A0_2._resource_name
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._resource = L3_2
  L3_2 = "label_"
  L4_2 = tostring
  L5_2 = A2_2.name
  L4_2 = L4_2(L5_2)
  L5_2 = "_"
  L6_2 = A0_2._resource_name
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  A0_2._name = L3_2
  L3_2 = {}
  L3_2.label = A0_2
  L4_2 = A0_2._name
  L3_2.name = L4_2
  A0_2._delegate = L3_2
  L3_2 = A0_2._delegate
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.label
    L3_3 = L2_3
    L2_3 = L2_3.get_counter
    L2_3 = L2_3(L3_3)
    L3_3 = L2_3
    L2_3 = L2_3.set_value
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L3_2.set_value = L4_2
  L3_2 = A0_2._delegate
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.label
    L1_3 = L1_3._is_scene_control
    if L1_3 then
      L1_3 = A0_3.label
      L2_3 = L1_3
      L1_3 = L1_3.animate_spent
      L1_3(L2_3)
      L1_3 = true
      return L1_3
    end
  end
  
  L3_2.animate_spent = L4_2
  L3_2 = A0_2._resource
  L4_2 = L3_2
  L3_2 = L3_2.add_visual
  L5_2 = A0_2._delegate
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.is_a
  L4_2 = require
  L5_2 = "ui.scene_base"
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  A0_2._is_scene_control = L3_2
  L3_2 = A0_2._is_scene_control
  if L3_2 then
    L3_2 = A2_2._reset_on_discard
    L4_2 = A0_2._resource_name
    L5_2 = "_label"
    L4_2 = L4_2 .. L5_2
    L3_2[L4_2] = true
  else
    L3_2 = A2_2.is_a
    L4_2 = require
    L5_2 = "ui.tab_page_base"
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2[L4_2]
    if L3_2 then
      A0_2._dnt_destroy = true
    end
  end
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.start_drop
  L3_2 = L6_1.current_scene
  L1_2(L2_2, L3_2)
  L1_2 = L0_1.call_delayed
  L2_2 = A0_2._root
  L2_2 = L2_2.Thread
  L3_2 = 0.5
  L4_2 = A0_2.end_drop
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L8_1.animate_spent = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._resource
  if L1_2 then
    L1_2 = A0_2._delegate
    if L1_2 then
      L1_2 = A0_2._delegate
      L2_2 = L1_2
      L1_2 = L1_2.set_value
      L3_2 = A0_2._resource
      L4_2 = L3_2
      L3_2 = L3_2.get_current
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L8_1.update_value = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2._resource
    if L2_2 then
      L2_2 = A0_2._resource
      L3_2 = L2_2
      L2_2 = L2_2.get_locker
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end
  L2_2 = nil
  return L2_2
end

L8_1.get_locker = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._lockers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L4_2
    L6_2 = L4_2.free
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2._lockers = L1_2
  L1_2 = A0_2._resource
  if L1_2 then
    L1_2 = A0_2._delegate
    if L1_2 then
      L1_2 = A0_2._resource
      L2_2 = L1_2
      L1_2 = L1_2.remove_visual
      L3_2 = A0_2._delegate
      L1_2(L2_2, L3_2)
      L1_2 = A0_2._dnt_destroy
      if not L1_2 then
        L1_2 = MyGUI
        L1_2 = L1_2.Gui
        L1_2 = L1_2.getInstancePtr
        L1_2 = L1_2()
        L2_2 = L1_2
        L1_2 = L1_2.destroyWidget
        L3_2 = A0_2._root
        L1_2(L2_2, L3_2)
      end
      A0_2._root = nil
      A0_2._resource = nil
      A0_2._delegate = nil
    end
  end
end

L8_1.discard = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2._counter
  return L1_2
end

L8_1.get_counter = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.get_pos
  return L1_2(L2_2)
end

L8_1.get_icon_pos = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.get_image
  return L1_2(L2_2)
end

L8_1.get_icon_image = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = error
  L3_2 = "never call"
  L2_2(L3_2)
end

L8_1.set_value = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "resource anim info"
  L5_2 = "label:start_drop"
  L3_2(L4_2, L5_2)
  if A2_2 then
    L3_2 = A0_2._lockers
    L3_2[A2_2] = true
  end
  L3_2 = A0_2._is_scene_control
  if L3_2 then
    L3_2 = L8_1.baseclass
    L3_2 = L3_2.start_drop
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L8_1.start_drop = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "resource anim info"
  L4_2 = "label:end_drop"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._is_scene_control
  if L2_2 then
    L2_2 = L8_1.baseclass
    L2_2 = L2_2.end_drop
    L3_2 = A0_2
    L2_2(L3_2)
  end
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.free
    L2_2(L3_2)
    L2_2 = A0_2._lockers
    L2_2[A1_2] = nil
  end
end

L8_1.end_drop = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.accept
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L7_1.animate
  L4_2 = A0_2
  L3_2(L4_2)
end

L8_1.animate = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.baseclass
  L2_2 = L2_2.start_drop
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._delegate
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.animate
  L2_2(L3_2)
  L2_2 = A0_2._root
  L2_2 = L2_2.Thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2._resource
    L1_3 = L0_3
    L0_3 = L0_3.get
    L0_3 = L0_3(L1_3)
    if 0 < L0_3 then
      L1_3 = math
      L1_3 = L1_3.floor
      L2_3 = L0_3 / 10
      L1_3 = L1_3(L2_3)
      L2_3 = math
      L2_3 = L2_3.floor
      L3_3 = L0_3 / 2
      L2_3 = L2_3(L3_3)
      L3_3 = L0_3
      L4_3 = L1_3
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = A0_2._delegate
        L7_3 = L6_3
        L6_3 = L6_3.set_value
        L8_3 = L5_3
        L6_3(L7_3, L8_3)
        L6_3 = L0_1.pause
        L7_3 = 0.01
        L6_3(L7_3)
      end
      L2_3 = A0_2._delegate
      L3_3 = L2_3
      L2_3 = L2_3.set_value
      L4_3 = L0_3
      L2_3(L3_3, L4_3)
    end
    L1_3 = A0_2.baseclass
    L1_3 = L1_3.end_drop
    L2_3 = A0_2
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L8_1.counter_roll_animation = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "ui.anim.money_get"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.create_fireworks
  L4_2 = {}
  L5_2 = A1_2.start_pos
  L4_2.start_pos = L5_2
  L4_2.to_label = A0_2
  L6_2 = A0_2
  L5_2 = A0_2.get_icon_image
  L5_2 = L5_2(L6_2)
  L4_2.icon = L5_2
  L5_2 = L6_1.current_scene
  L4_2.modal = L5_2
  L5_2 = A1_2.count
  L4_2.count = L5_2
  L5_2 = A1_2.locker
  L4_2.locker = L5_2
  L3_2(L4_2)
end

L8_1.drop_items = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._label
  if L2_2 then
    L2_2 = A0_2._label
    L3_2 = L2_2
    L2_2 = L2_2.setProperty
    L4_2 = "TextColour"
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L8_1.set_lable_color = L9_1
return L8_1
