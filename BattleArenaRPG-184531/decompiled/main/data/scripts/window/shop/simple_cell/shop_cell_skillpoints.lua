local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.simple_cell.shop_cell_base"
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

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.layout
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2.skillpoints
  L3_2.caption = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "button"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = L2_2
  L3_2 = {}
  L3_2.scale = 1.5
  L4_2 = {}
  L4_2.x = 0
  L4_2.y = 0
  L3_2.position = L4_2
  L3_2.disabled = false
  L4_2 = L2_1.create_skillpoints
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._def
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L4_2.inheritsPick = true
  L6_2 = L4_2
  L5_2 = L4_2.setUserString
  L7_2 = "drop_to"
  L8_2 = "heroes"
  L5_2(L6_2, L7_2, L8_2)
  if not L2_2 then
    L4_2.item_color = "#969696"
  else
    L4_2.item_color = "#ffffff"
  end
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "price"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L2_2
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "problem_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not L2_2
  L5_2.visible = L6_2
  if L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.fill_price
    L7_2 = L1_2
    L5_2(L6_2, L7_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.set_problem_lb
    L5_2(L6_2)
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
