local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.iap"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  A0_2.height = 130
  A0_2.id = A1_2
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "need override"
  return L1_2(L2_2)
end

L2_1.get_donate_type = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_donate_type
  return L1_2(L2_2)
end

L2_1.get_grouping_type = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "need override"
  return L1_2(L2_2)
end

L2_1.get_gems = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L2_1.update = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.update_data = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.fill_layout = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.on_mouse_clicked = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_gems
  return L1_2(L2_2)
end

L2_1.get_sort_order = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.root
  if not L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = assert
    L7_2 = A0_2.layout
    L8_2 = "need layout"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ""
    L8_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    A0_2.root = L4_2
    L4_2 = A0_2.root
    L4_2 = L4_2.width
    A0_2.width = L4_2
    L4_2 = A0_2.root
    L5_2 = {}
    L6_2 = A0_2.width
    L7_2 = A0_2.height
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.size = L5_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.eventMouseButtonClick
    L6_2 = A3_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "price_tb"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.eventMouseButtonClick
      L7_2 = A3_2
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_layout
  L4_2(L5_2)
  L4_2 = A0_2.root
  L4_2.position = A1_2
  L4_2 = A0_2.root
  L4_2 = L4_2.width
  A0_2.width = L4_2
end

L2_1.update_layout = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hot"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  if A1_2 and A1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "hot_count"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = "x"
    L4_2 = A1_2
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
  end
end

L2_1.update_hot = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.root
    L1_2(L2_2, L3_2)
    A0_2.root = nil
  end
end

L2_1.destroy = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.drop_rewards = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_localized_price
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = A0_2.def
  end
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.localized_price
  if L3_2 then
    L3_2 = A0_2.localized_price
    if L3_2 == L2_2 then
      goto lbl_16
    end
  end
  A0_2.localized_price = L2_2
  L3_2 = true
  do return L3_2 end
  ::lbl_16::
  L3_2 = false
  return L3_2
end

L2_1.update_localized_price = L3_1
return L2_1
