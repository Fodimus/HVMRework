local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()
L2_1 = 6

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2._scroll = A1_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  A0_2._container = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L3_2.Alpha = 0.75
  A0_2._area_scale = 1
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.SpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.bar_bg
  L4_2.Image = L6_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Pos = L6_2
  L6_2 = {}
  L7_2 = 10
  L8_2 = 10
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Size = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg = L3_2
  L3_2 = "#888888"
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ColorizedSpriteBox
  L6_2 = L6_2()
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_fg_mask
  L5_2.Image = L7_2
  L5_2.Color = L3_2
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Pos = L7_2
  L7_2 = {}
  L8_2 = 10
  L9_2 = 10
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Size = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2._fg = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._bg
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._fg
  L4_2(L5_2, L6_2)
  A0_2._scene = A2_2
  L4_2 = A0_2._container
  A2_2.object = L4_2
end

L1_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._scroll
  L1_2 = L1_2.canvasSize
  L1_2 = L1_2.width
  L2_2 = A0_2._scroll
  L2_2 = L2_2.width
  L1_2 = L1_2 / L2_2
  A0_2._area_scale = L1_2
  L1_2 = A0_2._scroll
  L1_2 = L1_2.width
  L2_2 = A0_2._area_scale
  L1_2 = L1_2 / L2_2
  L2_2 = A0_2._scroll
  L2_2 = L2_2.scrollPos
  L2_2 = L2_2.left
  L3_2 = A0_2._area_scale
  L2_2 = L2_2 / L3_2
  if L2_2 < 0 then
    L1_2 = L1_2 + L2_2
    L2_2 = 0
  else
    L3_2 = L2_2 + L1_2
    L4_2 = A0_2._scroll
    L4_2 = L4_2.width
    if L3_2 > L4_2 then
      L3_2 = A0_2._scroll
      L3_2 = L3_2.width
      L1_2 = L3_2 - L2_2
    end
  end
  L3_2 = A0_2._fg
  L4_2 = {}
  L5_2 = L1_2 - 2
  L6_2 = math
  L6_2 = L6_2.abs
  L7_2 = A0_2._scroll
  L7_2 = L7_2.position
  L7_2 = L7_2.left
  L7_2 = 2 * L7_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  L6_2 = L2_1
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Size = L4_2
  L3_2 = A0_2._fg
  L4_2 = {}
  L5_2 = L2_2 + 1
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Pos = L4_2
end

L1_1.update = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = A0_2._scroll
  L4_2 = L4_2.height
  L5_2 = L2_1
  L4_2 = L4_2 - L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
  L1_2 = A0_2._bg
  L2_2 = {}
  L3_2 = A0_2._scroll
  L3_2 = L3_2.width
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = A0_2._scroll
  L5_2 = L5_2.position
  L5_2 = L5_2.left
  L5_2 = 2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = L2_1
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Size = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update
  L1_2(L2_2)
end

L1_1.init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.init
  L1_2(L2_2)
end

L1_1.on_screen_resize = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._scene
  L1_2 = L1_2.visible
  return L1_2
end

L1_1.get_visible = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._scene
  L2_2.visible = A1_2
end

L1_1.set_visible = L3_1
return L1_1
