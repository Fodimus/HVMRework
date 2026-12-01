local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.chest.chest_opening_base_modal"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L5_1.name = "offer_return_chest_open_wnd"

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.offer_return
  L3_2 = L1_2
  L2_2 = L1_2.get_chest_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L3_2.scale = 0.5
  L3_2.final_scale = 0.5
  L4_2 = {}
  L5_2 = 50
  L6_2 = 150
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.chest_pos = L4_2
  L3_2.type = "gold"
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.get_reward_icon
    L12_2 = L10_2.type
    L11_2, L12_2 = L11_2(L12_2)
    L13_2 = L2_1.instance
    L13_2 = L13_2.resources
    L13_2 = L13_2[L12_2]
    if L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L10_2.amount
      L13_2(L14_2, L15_2)
    end
  end
  L6_2 = L2_1.instance
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.test_drop
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_1.baseclass
  L7_2 = L7_2._init
  L8_2 = A0_2
  L9_2 = L3_2
  L10_2 = {}
  L11_2 = L2_2
  L10_2[1] = L11_2
  L11_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  A0_2.layout = "ui/offer_return/chest_offer_return_window.layout"
end

L5_1._init = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L3_2 = L3_2 + 150
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L4_2 = L4_2 + 160
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = 280
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.prepare_gui
  L4_2 = A0_2
  L5_2 = ...
  L3_2(L4_2, L5_2)
end

L5_1.prepare_gui = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.fill_items_thread
  if not L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
    L1_2 = L1_1.offer_return_chest_rewards
    L2_2 = {}
    L1_2 = L1_2(L2_2)
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.execute_drop
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.drop = L2_2
    L3_2 = L5_1.baseclass
    L3_2 = L3_2.on_next_MouseButtonClick
    L4_2 = A0_2
    L3_2(L4_2)
  end
end

L5_1.on_next_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
end

L5_1.on_close = L6_1
return L5_1
