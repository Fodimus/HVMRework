local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.layout = "ui/common/endless_bank_panel.layout"
  A0_2._window = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.load
  L2_2(L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.root = L2_2
end

L2_1.load = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2.position = A1_2
end

L2_1.set_position = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.visible
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.width
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L2_1.get_width = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._window
  L3_2 = L3_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L2_1.show_popup = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A3_2.chests
  if L4_2 then
    L4_2 = {}
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = A3_2.chests
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.rewards
      L12_2 = {}
      L12_2.scale = 0.18
      L13_2 = L1_1.absolute_center
      L14_2 = A1_2
      L13_2 = L13_2(L14_2)
      L12_2.chest_pos = L13_2
      L13_2 = L10_2.type
      L12_2.type = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
    L7_2 = A0_2
    L6_2 = A0_2.multi_animate_open
    L8_2 = L5_2
    L9_2 = A2_2
    L10_2 = L4_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  L4_2 = L1_1.drop_rewards_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L2_1.drop_reward = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L2_1.multi_animate_open = L3_1
return L2_1
