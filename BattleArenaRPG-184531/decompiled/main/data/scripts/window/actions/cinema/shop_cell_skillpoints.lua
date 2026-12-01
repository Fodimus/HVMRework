local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.cinema.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1._layout = "icon_cell"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L4_2 = A0_2
  L3_2 = A0_2.check_item_locked
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2.skillpoints
  L4_2.caption = L5_2
  L2_2.enabled = L3_2
  L4_2 = {}
  L4_2.scale = 1.5
  L5_2 = {}
  L5_2.x = 0
  L5_2.y = 0
  L4_2.position = L5_2
  L5_2 = not L3_2
  L4_2.disabled = L5_2
  L5_2 = L2_1.create_skillpoints
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._def
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2.inheritsPick = true
  L7_2 = L5_2
  L6_2 = L5_2.setUserString
  L8_2 = "drop_to"
  L9_2 = "heroes"
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "price"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L3_2
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "problem_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L3_2
  L6_2.visible = L7_2
  if L3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.fill_price
    L8_2 = L2_2
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.set_problem_lb
    L6_2(L7_2)
  end
end

L4_1.fill_layout = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_container"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L3_1.drop_rewards
    L4_2 = L2_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L4_1.drop_reward = L5_1
return L4_1
