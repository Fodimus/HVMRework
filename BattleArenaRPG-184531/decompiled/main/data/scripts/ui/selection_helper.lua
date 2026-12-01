local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = 0.25
L4_1 = 0.5
L5_1 = 1
L6_1 = 1.3
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  A0_2._selection_items = L4_2
  A0_2.root = A1_2
  A0_2.bg_prefix = A2_2
  L4_2 = 1
  L5_2 = A3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = A0_2.bg_prefix
    L11_2 = tostring
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.active = false
  end
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.selection_hide_all
  L4_2 = false
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_selection_show
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.on_mouse_pressed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L7_1.on_mouse_released = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._selected_index = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.selection_hide_all
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L7_1.on_selection_change = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A0_2.bg_prefix
  L5_2 = tostring
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.active = true
  end
  L3_2 = A0_2._selection_items
  L3_2[A1_2] = true
end

L7_1.add_selection_show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A0_2.bg_prefix
  L5_2 = tostring
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.active = false
  end
  L3_2 = A0_2._selection_items
  L3_2[A1_2] = nil
end

L7_1.start_hiding = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2._selection_items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 then
      L7_2 = A0_2._selected_index
      if L5_2 == L7_2 then
        goto lbl_13
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.start_hiding
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    ::lbl_13::
  end
  if A1_2 then
    L2_2 = A0_2._selected_index
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.add_selection_show
      L4_2 = A0_2._selected_index
      L2_2(L3_2, L4_2)
    end
  end
end

L7_1.selection_hide_all = L8_1
return L7_1
