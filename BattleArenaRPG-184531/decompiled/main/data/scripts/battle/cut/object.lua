local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._config = A1_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetImage
  L4_2 = A1_2.image
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Sprite
  L5_2 = L5_2()
  L4_2.Image = L2_2
  L6_2 = A0_2._config
  L6_2 = L6_2.position
  L4_2.Pos = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._spr = L3_2
  L3_2 = A1_2.order
  if L3_2 then
    L3_2 = A0_2._spr
    L4_2 = A1_2.order
    L3_2.Order = L4_2
  end
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2.battle = A2_2
  L3_2 = A0_2._config
  L3_2 = L3_2.layer
  L3_2 = A1_2[L3_2]
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._spr
  L3_2(L4_2, L5_2)
end

L1_1.put_to_battle = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ControllerPos
  L6_2 = A0_2._spr
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._spr
  L6_2 = L6_2.Pos
  L4_2.Begin = L6_2
  L6_2 = A0_2._spr
  L6_2 = L6_2.Pos
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = A1_2[1]
  L9_2 = A1_2[2]
  L7_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2 + L7_2
  L4_2.End = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Processor
  L6_2 = L6_2()
  L5_2.Controller = L3_2
  L5_2.Time = A2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  L5_2 = A0_2.battle
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L1_1.move = L2_1
return L1_1
