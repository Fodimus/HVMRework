local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_event.shop_cell_item"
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
L4_1._layout = "icon_cell_2"

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L4_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A2_2
  L4_2 = A2_2.get_type
  L4_2 = L4_2(L5_2)
  A0_2.reward_type = L4_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = A0_2.item
  A0_2.disable_buy = nil
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "problem_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.level_disable_check
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.disable_buy
  L6_2 = L3_2
  L5_2 = L3_2.is_out_of_stock
  L5_2 = L5_2(L6_2)
  L5_2 = not L5_2 and L5_2
  L6_2 = "skillpoints"
  L2_2.enabled = L5_2
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_amount_per_purchase
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L9_2.scale = 1.5
  L10_2 = {}
  L10_2.x = 0
  L10_2.y = 0
  L9_2.position = L10_2
  L10_2 = not L5_2
  L9_2.disabled = L10_2
  L10_2 = L2_1.create_skillpoints
  L11_2 = L7_2
  L12_2 = {}
  L12_2.amount = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L10_2.inheritsPick = true
  L12_2 = L7_2
  L11_2 = L7_2.setUserString
  L13_2 = "dnt_destroy"
  L14_2 = "true"
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L7_2
  L11_2 = L7_2.setUserString
  L13_2 = "drop_to"
  L14_2 = "heroes"
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L2_2
  L11_2 = L2_2.findWidget
  L13_2 = "price"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = L5_2
  L12_2 = L2_2
  L11_2 = L2_2.findWidget
  L13_2 = "line_strike"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = L5_2
  L4_2.visible = false
  L12_2 = L2_2
  L11_2 = L2_2.findWidget
  L13_2 = "name"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2[L6_2]
  L11_2.caption = L12_2
  L11_2 = A0_2.disable_buy
  if L11_2 then
    L12_2 = L4_2
    L11_2 = L4_2.changeWidgetSkin
    L13_2 = "nx_label_h4_ol"
    L11_2(L12_2, L13_2)
    L12_2 = L4_2
    L11_2 = L4_2.setProperty
    L13_2 = "TextColour"
    L14_2 = "#ffe21d"
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L4_2
    L11_2 = L4_2.setProperty
    L13_2 = "TextOutlineColour"
    L14_2 = "#382c18"
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L4_2
    L11_2 = L4_2.setProperty
    L13_2 = "WordWrap"
    L14_2 = "true"
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = A0_2
    L11_2 = A0_2.get_disable_text
    L11_2 = L11_2(L12_2)
    L4_2.visible = true
    L4_2.caption = L11_2
  end
  L12_2 = A0_2
  L11_2 = A0_2.check_remains_count
  L13_2 = L5_2
  L11_2(L12_2, L13_2)
  if L5_2 then
    L12_2 = A0_2
    L11_2 = A0_2.fill_price
    L13_2 = L2_2
    L14_2 = L3_2
    L11_2(L12_2, L13_2, L14_2)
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
