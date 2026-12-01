local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.cinema.shop_cell_base"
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L4_2 = A0_2
  L3_2 = A0_2.check_item_locked
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A0_2._def
  L5_2 = L5_2.type
  L4_2 = L4_2[L5_2]
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._def
  L6_2 = L6_2.type
  L7_2 = L3_1.extra_reward_type
  L7_2 = L7_2.skin_coins
  if L6_2 == L7_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["hero_skin.skin_signs"]
    L5_2.caption = L6_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2[L4_2]
    L5_2.caption = L6_2
  end
  L2_2.enabled = L3_2
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.resource_cell
  L8_2 = L6_2
  L9_2 = {}
  L9_2.resource_name = L4_2
  L10_2 = L4_1.int_to_string
  L11_2 = A0_2._def
  L11_2 = L11_2.amount
  L10_2 = L10_2(L11_2)
  L9_2.amount = L10_2
  L10_2 = not L3_2
  L9_2.disabled = L10_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "create_fireworks"
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "item_amount"
  L10_2 = A0_2._def
  L10_2 = L10_2.amount
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "price"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L3_2
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "line_strike"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "problem_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = not L3_2
  L7_2.visible = L8_2
  if L3_2 then
    L8_2 = A0_2
    L7_2 = A0_2.fill_price
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.set_problem_lb
    L7_2(L8_2)
  end
end

L5_1.fill_layout = L6_1
return L5_1
