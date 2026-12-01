local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.cinema.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.anim.money_get"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1._layout = "item_cell"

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L4_2 = A0_2
  L3_2 = A0_2.check_item_locked
  L3_2 = L3_2(L4_2)
  L2_2.enabled = L3_2
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._def
  L5_2 = L5_2.tag
  if L5_2 == "spaceport_attempts" then
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/quests_icons/daily_quest_icon_spaceport.nxi"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.image = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.findWidget
    L7_2 = "name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["cinema.spaceport_attempts.name"]
    L5_2.caption = L6_2
  end
  if not L3_2 then
    L5_2 = shaders
    L5_2 = L5_2.grayscaled
    L4_2.shader = L5_2
    L4_2.item_color = "#969696"
  else
    L4_2.shader = nil
    L4_2.item_color = "#ffffff"
  end
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "price"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L3_2
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "line_strike"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "problem_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not L3_2
  L5_2.visible = L6_2
  if L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.fill_price
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.set_problem_lb
    L5_2(L6_2)
  end
end

L4_1.fill_layout = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2
  L3_2 = A1_2.free
  L3_2(L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_1.absolute_center
    L5_2 = A0_2.layout
    L4_2 = L4_2(L5_2)
    L6_2 = A2_2
    L5_2 = A2_2.get_effects_scene
    L5_2 = L5_2(L6_2)
    L6_2 = L2_1.number_effect
    L7_2 = A2_2.thread
    L8_2 = L5_2
    L9_2 = nil
    L10_2 = A0_2._def
    L10_2 = L10_2.amount
    L11_2 = L4_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L4_1.drop_reward = L5_1
return L4_1
