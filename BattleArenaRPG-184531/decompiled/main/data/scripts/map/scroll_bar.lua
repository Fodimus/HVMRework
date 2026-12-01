local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()
L2_1 = 6

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._scroll = A1_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._container = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  L2_2.Alpha = 0.75
  A0_2._area_scale = 1
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.SpriteBox
  L4_2 = L4_2()
  L5_2 = images
  L5_2 = L5_2.battle
  L5_2 = L5_2.bar_bg
  L3_2.Image = L5_2
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2.Pos = L5_2
  L5_2 = {}
  L6_2 = 10
  L7_2 = 10
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2.Size = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._bg = L2_2
  L2_2 = "#888888"
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.bar_fg_mask
  L4_2.Image = L6_2
  L4_2.Color = L2_2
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
  A0_2._fg = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._bg
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._fg
  L3_2(L4_2, L5_2)
end

L1_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._scroll
  L1_2 = L1_2.ContentSize
  L1_2 = L1_2.w
  L2_2 = A0_2._scroll
  L2_2 = L2_2.ViewSize
  L2_2 = L2_2.w
  L1_2 = L1_2 / L2_2
  A0_2._area_scale = L1_2
  L1_2 = A0_2._scroll
  L1_2 = L1_2.ViewSize
  L1_2 = L1_2.w
  L2_2 = A0_2._area_scale
  L1_2 = L1_2 / L2_2
  L2_2 = A0_2._scroll
  L2_2 = L2_2.ViewPos
  L2_2 = L2_2.x
  L3_2 = A0_2._area_scale
  L2_2 = L2_2 / L3_2
  if L2_2 < 0 then
    L1_2 = L1_2 + L2_2
    L2_2 = 0
  else
    L3_2 = L2_2 + L1_2
    L4_2 = A0_2._scroll
    L4_2 = L4_2.ViewSize
    L4_2 = L4_2.w
    if L3_2 > L4_2 then
      L3_2 = A0_2._scroll
      L3_2 = L3_2.ViewSize
      L3_2 = L3_2.w
      L1_2 = L3_2 - L2_2
    end
  end
  L3_2 = A0_2._fg
  L4_2 = {}
  L5_2 = L1_2 - 2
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
  L4_2 = L4_2.ViewSize
  L4_2 = L4_2.h
  L5_2 = L2_1
  L4_2 = L4_2 - L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
  L1_2 = A0_2._bg
  L2_2 = {}
  L3_2 = A0_2._scroll
  L3_2 = L3_2.ViewSize
  L3_2 = L3_2.w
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.AddObject
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
end

L1_1.put_to_scene = L3_1
return L1_1
