local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_info_popup"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.info = A2_2
  A0_2.layout = "ui/actions/titans/start_titans_rewards_list_item.layout"
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.widget = L2_2
  L2_2 = A0_2.widget
  return L2_2
end

L3_1.createWidget = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.prepear_reward_data
  L5_2 = A0_2.info
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.fill_event_reward
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = {}
  L8_2.is_small = true
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.string_type
  if L5_2 then
    L5_2 = string
    L5_2 = L5_2.find
    L6_2 = L4_2.string_type
    L7_2 = "elemental_stone_"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = TRSTR
      L5_2 = L5_2["elemental_stone.common"]
      L2_2.caption = L5_2
  end
  else
    L5_2 = L2_1.get_reward_info
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L5_2.title
      L2_2.caption = L6_2
    end
  end
end

L3_1.updateWidget = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.prepear_reward_data
  L2_2 = A0_2.info
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.get_reward_info
  L3_2 = L1_2
  return L2_2(L3_2)
end

L3_1.get_popup_data = L4_1
return L3_1
