local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.bubble"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.widget = A1_2
  A1_2.visible = false
  L2_2 = L1_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.fader = L2_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.isUserString
  L4_2 = "origin"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L2_2 = L2_2.parse
    L3_2 = A0_2.widget
    L4_2 = L3_2
    L3_2 = L3_2.getUserString
    L5_2 = "origin"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2._origin = L2_2
  else
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = A0_2.widget
    L3_2 = L3_2.width
    L3_2 = L3_2 / 2
    L4_2 = A0_2.widget
    L4_2 = L4_2.height
    L4_2 = L4_2 / 2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._origin = L2_2
  end
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2._setup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.show
  L5_2 = A0_2
  L4_2 = A0_2.get_origin
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L2_1.show = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L2_1.hide = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_visible
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._setup
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.realign = L3_1

function L3_1(A0_2)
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

L2_1.get_origin = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = {}
    L3_2 = A1_2.x
    L4_2 = A1_2.y
    L4_2 = L4_2 - 15
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = A0_2.widget
    L3_2.position = L2_2
  end
end

L2_1._setup = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.widget
  if L1_2 then
    L1_2 = A0_2.widget
    L1_2 = L1_2.visible
  end
  return L1_2
end

L2_1.is_visible = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.update = L3_1
return L2_1
