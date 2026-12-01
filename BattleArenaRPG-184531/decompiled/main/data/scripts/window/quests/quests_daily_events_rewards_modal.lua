local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "quests_events_rewards"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/quests_daily_events/reward_window.layout"
  L2_2 = A1_2.type
  A0_2.type = L2_2
  L2_2 = A1_2.event
  A0_2.event = L2_2
  L2_2 = A0_2.event
  L2_2 = L2_2.def
  L2_2 = L2_2.triggers
  L2_2 = L2_2[1]
  L2_2 = L2_2.type
  L3_2 = L4_1.quest_trigger_type
  L3_2 = L3_2.payment_active
  if L2_2 == L3_2 then
    A0_2.show_sound = "purchase_crystall"
  end
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L1_2 = TRSTR
  L1_2 = L1_2.QUEST
  L2_2 = A0_2.type
  if L2_2 == "daily_events" then
    L2_2 = A0_2.root
    L3_2 = TRSTR
    L3_2 = L3_2.daily_event_completing
    L2_2.caption = L3_2
    L2_2 = TRSTR
    L3_2 = "quest.daily."
    L4_2 = A0_2.event
    L4_2 = L4_2.id
    L5_2 = ".name"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L1_2 = L2_2[L3_2]
  else
    L2_2 = A0_2.type
    if L2_2 == "quests" then
      L2_2 = A0_2.root
      L3_2 = TRSTR
      L3_2 = L3_2.quest_completing
      L2_2.caption = L3_2
      L2_2 = TRSTR
      L3_2 = "quest."
      L4_2 = A0_2.event
      L4_2 = L4_2.id
      L5_2 = ".name"
      L3_2 = L3_2 .. L4_2 .. L5_2
      L1_2 = L2_2[L3_2]
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_level_rewards
  L4_2 = A0_2.event
  L4_2 = L4_2.def
  L4_2 = L4_2.rewards
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L11_1.fill_rewards
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A0_2
  L3_2 = A0_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L4_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = 44
  L6_2 = 50
  L7_2 = 20
  L8_2 = 4
  L9_2 = 4
  L10_2 = #L3_2
  if 0 < L10_2 then
    L10_2 = L9_2 * 2
    L10_2 = L5_2 + L10_2
    if L10_2 then
      goto lbl_40
    end
  end
  L10_2 = L9_2
  ::lbl_40::
  L11_2 = #L4_2
  L11_2 = L11_2 * L7_2
  L11_2 = L10_2 + L11_2
  L12_2 = L0_1.iif
  L13_2 = #L4_2
  L13_2 = 0 < L13_2
  L14_2 = 1
  L15_2 = 0
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L12_2 = L9_2 * L12_2
  L11_2 = L11_2 + L12_2
  L12_2 = A0_2.height
  L12_2 = L11_2 - L12_2
  L13_2 = A2_2.root
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = A2_2.root
  L15_2 = L15_2.width
  L16_2 = A2_2.root
  L16_2 = L16_2.height
  L16_2 = L16_2 + L12_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.size = L14_2
  L13_2 = {}
  L14_2 = A0_2.width
  L15_2 = #L3_2
  L15_2 = L15_2 * L6_2
  L14_2 = L14_2 - L15_2
  L15_2 = #L3_2
  L15_2 = L15_2 - 1
  L15_2 = L15_2 * L8_2
  L14_2 = L14_2 - L15_2
  L14_2 = L14_2 / 2
  L13_2.x = L14_2
  L13_2.y = L9_2
  L13_2.width = L6_2
  L13_2.height = L5_2
  L13_2.centered = true
  L14_2 = ipairs
  L15_2 = L3_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L10_1.create_one_reward
    L20_2 = A0_2
    L21_2 = L13_2
    L22_2 = L18_2
    L23_2 = {}
    L23_2.big = true
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
    L20_2 = L13_2.x
    L20_2 = L20_2 + L6_2
    L20_2 = L20_2 + L8_2
    L13_2.x = L20_2
    L19_2.inheritsPick = false
    L21_2 = L19_2
    L20_2 = L19_2.eventMouseButtonPressed
    
    function L22_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = A2_2
      L5_3 = L4_3
      L4_3 = L4_3.show_baloon_popup
      L6_3 = A0_3
      L7_3 = L6_1.get_item_full_descr
      L8_3 = L18_2.id
      L7_3, L8_3 = L7_3(L8_3)
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    
    L20_2(L21_2, L22_2)
  end
  L14_2 = ipairs
  L15_2 = L4_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L10_1.create_one_reward
    L20_2 = A0_2
    L21_2 = {}
    L21_2.x = 100
    L21_2.y = L10_2
    L22_2 = L18_2
    L19_2(L20_2, L21_2, L22_2)
    L10_2 = L10_2 + L7_2
  end
end

L11_1.fill_rewards = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_baloon_popup = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2.type
  if L3_2 == "daily_events" then
    L3_2 = L2_1.take_quest
    L4_2 = {}
    L4_2.type = "daily"
    L5_2 = A0_2.event
    L5_2 = L5_2.id
    L4_2.quest_id = L5_2
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
    L2_2 = "daily_quests"
  else
    L3_2 = A0_2.type
    if L3_2 == "quests" then
      L3_2 = L2_1.take_quest
      L4_2 = {}
      L4_2.type = "line"
      L5_2 = A0_2.event
      L5_2 = L5_2.id
      L4_2.quest_id = L5_2
      L3_2 = L3_2(L4_2)
      L1_2 = L3_2
      L2_2 = "quests"
    end
  end
  if L1_2 then
    L3_2 = L5_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = L2_2
      L7_2 = "_complete"
      L6_2 = L6_2 .. L7_2
      L7_2 = {}
      L8_2 = L2_2
      L9_2 = A0_2.event
      L9_2 = L9_2.id
      L7_2.k1 = L9_2
      L7_2[1] = L8_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = L6_1.stat_rewards
      L5_2 = L1_2.rewards
      L6_2 = {}
      L7_2 = L2_2
      L8_2 = A0_2.event
      L8_2 = L8_2.id
      L6_2.k1 = L8_2
      L6_2[1] = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = L9_1.drop_rewards
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "container"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L5_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.force_checker
    L2_3 = "team_level_up"
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L11_1.on_ok_MouseButtonClick = L12_1
return L11_1
