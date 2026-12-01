local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.simple_cell.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1._layout = "item_cell"

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.layout
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.extra_reward_type
  L3_2 = L3_2._tostring
  L4_2 = A0_2._def
  L4_2 = L4_2.type
  L3_2 = L3_2[L4_2]
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._def
  L5_2 = L5_2.type
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.skin_coins
  if L5_2 == L6_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["hero_skin.skin_signs"]
    L4_2.caption = L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2[L3_2]
    L4_2.caption = L5_2
  end
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.enabled = L2_2
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_1.resource_cell
  L7_2 = L5_2
  L8_2 = {}
  L8_2.resource_name = L3_2
  L9_2 = L4_1.int_to_string
  L10_2 = A0_2._def
  L10_2 = L10_2.amount
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L8_2.disabled = false
  L6_2(L7_2, L8_2)
  if not L2_2 then
    L5_2.item_color = "#969696"
  else
    L5_2.item_color = "#ffffff"
  end
  L7_2 = L5_2
  L6_2 = L5_2.setUserString
  L8_2 = "create_fireworks"
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.setUserString
  L8_2 = "item_amount"
  L9_2 = A0_2._def
  L9_2 = L9_2.amount
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "price"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L2_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "line_strike"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "problem_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L2_2
  L6_2.visible = L7_2
  if L2_2 then
    L7_2 = A0_2
    L6_2 = A0_2.fill_price
    L8_2 = L1_2
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.set_problem_lb
    L6_2(L7_2)
  end
end

L5_1.fill_layout = L6_1
return L5_1
