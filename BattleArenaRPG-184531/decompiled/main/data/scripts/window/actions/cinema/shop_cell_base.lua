local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2._def = A2_2
  A0_2.slot_idx = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.check_item_locked
  L3_2 = L3_2(L4_2)
  A0_2._available = L3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.cinema
  return L1_2
end

L6_1.get_model = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_layout
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update_data = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/actions/cinema/"
  L6_2 = A0_2._layout
  L7_2 = ".layout"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.layout = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_layout
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L6_1.load_layout = L7_1

function L7_1(A0_2, A1_2)
end

L6_1.fill_layout = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = "cinema_tickets"
  return L1_2
end

L6_1.get_currency_name = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._def
  L2_2 = L2_2.price
  L3_2 = L2_1.int_to_string
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = "#FFFFFF"
  L5_2 = TRSTR
  L6_2 = "icon_"
  L8_2 = A0_2
  L7_2 = A0_2.get_currency_name
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2 .. L5_2
  L6_2 = A0_2
  L5_2 = A0_2.can_afford
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = "#FFFFFF"
    L7_2 = L3_2
    L8_2 = L4_2
    L3_2 = L6_2 .. L7_2 .. L8_2
  else
    L6_2 = L1_1.colors
    L6_2 = L6_2.insufficient_dark
    L7_2 = L3_2
    L8_2 = L4_2
    L3_2 = L6_2 .. L7_2 .. L8_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "price"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "line_strike"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2.visible = false
  end
  L6_2.caption = L3_2
end

L6_1.fill_price = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._def
  L1_2 = L1_2.level
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_2 <= L2_2
  return L3_2
end

L6_1.check_item_locked = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._def
  L1_2 = L1_2.price
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_tickets
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2 <= L3_2
  return L4_2
end

L6_1.can_afford = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "problem_label"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L0_1.format
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["cinema.need_level"]
    L5_2 = A0_2._def
    L5_2 = L5_2.level
    L3_2.level = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L6_1.set_problem_lb = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L3_1.show
    L3_2 = {}
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["cinema.need_level"]
    L7_2 = A0_2._def
    L7_2 = L7_2.level
    L5_2.level = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.can_afford
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L3_1.show
    L3_2 = {}
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["actions.need_more_resource_format"]
    L7_2 = A0_2._def
    L7_2 = L7_2.price
    L5_2.cost = L7_2
    L5_2.resource = "#{icon_cinema_tickets}"
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = "\n"
    L6_2 = TRSTR
    L6_2 = L6_2["cinema.ticket.descr"]
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.buy_cimena_item
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.drop_reward
    L5_2 = L2_2
    L6_2 = A1_2
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A1_2
    L3_2 = A1_2.update_content
    L3_2(L4_2)
  end
end

L6_1.on_click = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L5_1.drop_rewards_widget
    L5_2 = L3_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L6_1.drop_reward = L7_1
return L6_1
