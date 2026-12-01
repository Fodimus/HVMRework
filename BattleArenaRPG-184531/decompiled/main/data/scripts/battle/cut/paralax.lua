local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.background"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._container = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  A0_2._tr = L1_2
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.create
  L1_2 = L1_2(L2_2)
  A0_2._bg = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._bg
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._bg
  L1_2.Fullscreen = false
  A0_2._pos_y = 0
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.load
  L4_2 = A0_2._bg
  L5_2 = A1_2[1]
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.name
  A0_2._name = L2_2
  L2_2 = A0_2._bg
  L2_2 = L2_2.Width
  A0_2._width = L2_2
  L2_2 = A1_2.pos_y
  if L2_2 then
    L2_2 = A1_2.pos_y
    A0_2._pos_y = L2_2
  end
  L2_2 = A1_2.dublicate_mirror
  if L2_2 then
    L2_2 = L1_1
    L3_2 = L2_2
    L2_2 = L2_2.create
    L2_2 = L2_2(L3_2)
    A0_2._bg2 = L2_2
    L2_2 = L1_1
    L3_2 = L2_2
    L2_2 = L2_2.load
    L4_2 = A0_2._bg2
    L5_2 = A1_2[1]
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2._bg2
    L2_2.Fullscreen = false
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.AddObject
    L5_2 = A0_2._bg2
    L3_2(L4_2, L5_2)
    L3_2 = {}
    L4_2 = A0_2._width
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.Translate = L3_2
    L3_2 = A0_2._container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._width
    L3_2 = L3_2 * 2
    A0_2._width = L3_2
  end
end

L2_1.load = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._container
  L4_2 = A2_2.order
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.Order = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.AddObject
  L5_2 = A0_2._container
  L3_2(L4_2, L5_2)
end

L2_1.attach = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.get_pos_x
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_background_w
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_screen_w
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2 - L4_2
  L6_2 = A0_2._width
  L6_2 = L6_2 - L4_2
  L7_2 = L6_2 / L5_2
  L7_2 = 1 - L7_2
  L8_2 = A0_2._tr
  L9_2 = {}
  L10_2 = L2_2 * L7_2
  L11_2 = A0_2._pos_y
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.Translate = L9_2
end

L2_1.update = L3_1
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._layers = L1_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1
    L8_2 = L8_2()
    L10_2 = L8_2
    L9_2 = L8_2.load
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.attach
    L11_2 = assert
    L12_2 = L7_2.layer
    L12_2 = A1_2[L12_2]
    L11_2 = L11_2(L12_2)
    L12_2 = L7_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2._layers
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2._name
    if L9_2 then
      L9_2 = "paralax."
      L10_2 = L8_2._name
      L9_2 = L9_2 .. L10_2
      L10_2 = L8_2._container
      A1_2[L9_2] = L10_2
    end
  end
end

L3_1.load = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2._layers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L3_1.update = L4_1
return L3_1
