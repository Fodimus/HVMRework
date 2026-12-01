local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = Sandbox
L1_1 = L1_1.Vector2f
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  A0_2.invoke_list = L1_2
  L1_2 = L1_1
  L2_2 = 0
  L3_2 = 0
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.start_mouse_pos = L1_2
  L1_2 = L1_1
  L2_2 = 0
  L3_2 = 0
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.last_pos = L1_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.invoke_list
  L3_2 = A0_2.invoke_list
  L3_2 = #L3_2
  L3_2 = L3_2 + 1
  L2_2[L3_2] = A1_2
end

L2_1.add_listener = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.last_pos
  L3_2 = A1_2.x
  L2_2.x = L3_2
  L2_2 = A0_2.last_pos
  L3_2 = A1_2.y
  L2_2.y = L3_2
  L2_2 = A0_2.start_mouse_pos
  L3_2 = A1_2.x
  L2_2.x = L3_2
  L2_2 = A0_2.start_mouse_pos
  L3_2 = A1_2.y
  L2_2.y = L3_2
end

L2_1.on_mouse_down = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.last_pos
  L3_2 = A1_2.x
  L2_2.x = L3_2
  L2_2 = A0_2.last_pos
  L3_2 = A1_2.y
  L2_2.y = L3_2
end

L2_1.on_mouse_move = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.last_pos
  L2_2.x = 0
  L2_2 = A0_2.last_pos
  L2_2.y = 0
  L2_2 = A0_2.start_mouse_pos
  L2_2.x = 0
  L2_2 = A0_2.start_mouse_pos
  L2_2.y = 0
end

L2_1.on_mouse_up = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.invoke_list
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2
    L8_2 = A0_2.start_mouse_pos
    L9_2 = A0_2.last_pos
    L7_2(L8_2, L9_2)
  end
end

L2_1.update = L3_1
return L2_1
