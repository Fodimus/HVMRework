local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._root = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_size
  L4_2 = A1_2.size
  if not L4_2 then
    L4_2 = {}
    L5_2 = 10
    L6_2 = 10
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pos
  L4_2 = A1_2.pos
  if not L4_2 then
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.scale
  if L2_2 then
    L2_2 = A0_2._root
    L3_2 = A1_2.scale
    L2_2.Scale = L3_2
  end
  L2_2 = A1_2.parent
  if L2_2 then
    L2_2 = A1_2.parent
    L2_2 = L2_2._root
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = A0_2._root
    L2_2(L3_2, L4_2)
  end
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A1_2._root
  L2_2(L3_2, L4_2)
end

L1_1.add_widget = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._root
  L2_2.Translate = A1_2
end

L1_1.set_pos = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2[1]
  A0_2._width = L2_2
  L2_2 = A1_2[2]
  A0_2._height = L2_2
end

L1_1.set_size = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.RemoveFromScene
  L1_2(L2_2)
end

L1_1.destroy = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L1_1.check_over = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.check_over_local = L2_1
return L1_1
