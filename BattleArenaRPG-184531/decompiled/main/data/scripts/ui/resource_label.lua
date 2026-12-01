local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.icon"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.counter"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._root = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "label"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._label = L2_2
  L2_2 = A0_2._label
  L3_2 = L2_2
  L2_2 = L2_2.isTypeOf
  L4_2 = "TextBox"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2._label
    L3_2 = assert
    L4_2 = A0_2._label
    L5_2 = L4_2
    L4_2 = L4_2.findSkinWidget
    L6_2 = "value_label"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2._label = L3_2
    L4_2 = L2_2
    L3_2 = L2_2.isTypeOf
    L5_2 = "AnimatedWidget"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      A0_2._label_anim = L2_2
    end
  end
  L2_2 = L1_1
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "icon"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._icon = L2_2
  L2_2 = L3_1
  L3_2 = {}
  L4_2 = A0_2._label
  L3_2.object = L4_2
  L3_2.window = nil
  L4_2 = L2_1.int_to_string
  L3_2.format = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._counter = L2_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L6_1.findWidget = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2._counter
  return L1_2
end

L6_1.get_counter = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.get_pos
  return L1_2(L2_2)
end

L6_1.get_icon_pos = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.get_pos
  return L1_2(L2_2)
end

L6_1.get_pos = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.animate
  L1_2(L2_2)
  L1_2 = A0_2._label_anim
  if L1_2 then
    L1_2 = A0_2._label
    L1_2 = L1_2.textCoord
    L2_2 = {}
    L3_2 = L1_2.left
    L4_2 = L1_2.width
    L4_2 = L4_2 / 2
    L3_2 = L3_2 + L4_2
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L5_2 = L5_2 / 2
    L4_2 = L4_2 + L5_2
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = A0_2._label_anim
    L3_2.Origin = L2_2
    L3_2 = L1_1.do_animate
    L4_2 = A0_2._label_anim
    L4_2 = L4_2.Thread
    L5_2 = A0_2._label_anim
    L5_2 = L5_2.Transform
    L6_2 = A0_2._label_anim_pr
    L7_2 = nil
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    A0_2._label_anim_pr = L3_2
  end
end

L6_1.animate = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2._icon
  return L1_2
end

L6_1.get_icon = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._counter
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.set_value = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.discard = L7_1
return L6_1
