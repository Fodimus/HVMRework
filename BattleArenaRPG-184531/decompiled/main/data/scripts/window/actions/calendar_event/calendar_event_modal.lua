local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.modal_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_info_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.calendar_event.bank_road"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.vip.vip_shop_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.season_battle.reward_popup"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L7_1
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.anim.money_get"
L17_1 = L17_1(L18_1)

function L18_1(A0_2, A1_2)
  local L2_2
  A0_2.window = A1_2
  L2_2 = {}
  A0_2.days = L2_2
end

L16_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L15_1
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = "calendar_event"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.day_popup = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_block_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "calendar_event_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tick"
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.visible = false
  L4_2.visible = false
  L3_2.visible = true
  L1_2.visible = false
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.add_rewards
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_bank_block
  L5_2(L6_2)
  if L3_2 then
    L5_2 = A0_2.valid_days
    if L5_2 then
      L5_2 = 95
      L6_2 = 5
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = A0_2.valid_days
      L8_2 = L8_2 - 1
      L8_2 = L8_2 / L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = L7_2 * L5_2
      L3_2.scroll = L8_2
    end
  end
end

L16_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.calendar_event
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_rewards
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_reward_num
  L7_2 = L1_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_progress
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.get_modificator
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.valid_days = 0
  L8_2 = nil
  L9_2 = nil
  L10_2 = ipairs
  L11_2 = L4_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A0_2
    L15_2 = A0_2.get_reward_status
    L17_2 = L1_2
    L18_2 = L13_2
    L19_2 = L5_2
    L20_2 = L6_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
    L16_2 = L10_1.prepear_reward_data
    L17_2 = L14_2
    L16_2 = L16_2(L17_2)
    L17_2 = L16_2.amount
    L17_2 = L17_2 * L7_2
    L16_2.amount = L17_2
    L17_2 = A0_2.days
    L18_2 = {}
    L18_2.id = L13_2
    L19_2 = L13_2 - 1
    L18_2.idx = L19_2
    L18_2.reward = L16_2
    L18_2.status = L15_2
    L17_2[L13_2] = L18_2
    if L15_2 == "can_take" and not L8_2 then
      L8_2 = L13_2
    end
    if L15_2 == "taken" then
      L9_2 = L13_2
    end
  end
  L10_2 = L8_2 or L10_2
  L10_2 = L9_2 or L10_2
  if not L8_2 and not L9_2 then
    L10_2 = 0
  end
  A0_2.valid_days = L10_2
end

L16_1.fill_data = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = "not_available"
  L6_2 = A1_2.model
  L6_2 = L6_2.calendar_event_rewards
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if A2_2 <= A3_2 then
    L5_2 = "available"
    L7_2 = L6_2.taken_multiplicator
    if 0 < L7_2 then
      L5_2 = "taken"
    elseif A2_2 <= A4_2 then
      L5_2 = "can_take"
    end
  end
  return L5_2
end

L16_1.get_reward_status = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "calendar_event_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bank_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.calendar_event
  L6_2 = L5_2
  L5_2 = L5_2.get_pass_to_buy
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.visible = true
  if L5_2 then
    L6_2 = A0_2.bank_road
    if not L6_2 then
      L6_2 = L13_1
      L7_2 = A0_2.window
      L8_2 = A0_2.day_popup
      L6_2 = L6_2(L7_2, L8_2)
      A0_2.bank_road = L6_2
    end
    L6_2 = A0_2.bank_road
    L7_2 = L6_2
    L6_2 = L6_2.fill
    L6_2(L7_2)
  else
    L2_2.visible = false
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = 415
    L8_2 = 255
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.size = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = 11
    L8_2 = 35
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.position = L6_2
  end
end

L16_1.setup_bank_block = L18_1

function L18_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L2_1.instance
  L1_2 = L0_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.calendar_event
  L2_2 = L1_2
  L1_2 = L1_2.has_avail_reward
  L3_2 = L0_2
  return L1_2(L2_2, L3_2)
end

L16_1.get_notification = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "calendar_event_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L9_1.scroll_list_with_popup_delegate
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.days
  L2_2.days_list = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.days_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.days_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    if A1_3 then
      L3_3 = A1_3.status
      if L3_3 == "can_take" then
        L3_3 = L1_2
        L4_3 = L3_3
        L3_3 = L3_3.getWidgetByIndex
        L5_3 = A2_3
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = A0_3.window
        L5_3 = L4_3
        L4_3 = L4_3.get_reward
        L6_3 = L3_3
        L7_3 = A2_3
        L8_3 = A1_3
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
    end
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    if A2_3 then
      L3_3 = A2_3.status
      if L3_3 ~= "can_take" then
        L3_3 = A0_3.window
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A1_3
        L6_3 = A2_3
        L3_3(L4_3, L5_3, L6_3)
      end
    end
  end
  
  L2_2.show_popup = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/calendar_event/day_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = L2_3[1]
    L4_3 = {}
    L5_3 = 0
    L6_3 = 0
    L4_3[1] = L5_3
    L4_3[2] = L6_3
    L3_3.position = L4_3
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.status
    L4_3 = L4_3 == "taken"
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "day_number"
    L5_3 = L5_3(L6_3, L7_3)
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "back"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.status
    if L7_3 == "not_available" then
      L7_3 = "#5f8296"
      if L7_3 then
        goto lbl_23
      end
    end
    L7_3 = "#416074"
    ::lbl_23::
    L9_3 = L6_3
    L8_3 = L6_3.setProperty
    L10_3 = "Colour"
    L11_3 = L7_3
    L8_3(L9_3, L10_3, L11_3)
    L9_3 = A1_3
    L8_3 = A1_3.findWidget
    L10_3 = "check"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.visible = L4_3
    L9_3 = A1_3
    L8_3 = A1_3.findWidget
    L10_3 = "reward"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.visible = true
    L9_3 = A0_3.window
    L10_3 = L9_3
    L9_3 = L9_3.setup_reward_item
    L11_3 = L8_3
    L13_3 = A1_3
    L12_3 = A1_3.findWidget
    L14_3 = "item_name"
    L12_3 = L12_3(L13_3, L14_3)
    L13_3 = A2_3
    L14_3 = L4_3
    L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
    L10_3 = A1_3
    L9_3 = A1_3.findWidget
    L11_3 = "item_bg"
    L9_3 = L9_3(L10_3, L11_3)
    L10_3 = A2_3.status
    L10_3 = L10_3 ~= "can_take"
    L9_3.inheritsPick = L10_3
    L10_3 = A1_3
    L9_3 = A1_3.findWidget
    L11_3 = "item_bg"
    L9_3 = L9_3(L10_3, L11_3)
    L10_3 = L9_3
    L9_3 = L9_3.eventMouseButtonClick
    
    function L11_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = A2_3
      L3_4 = A2_3.idx
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L9_3(L10_3, L11_3)
    L9_3 = "#FFFFFF"
    L10_3 = A2_3.status
    if L10_3 ~= "available" then
      L10_3 = A2_3.status
      if L10_3 ~= "taken" then
        L10_3 = A2_3.status
        if L10_3 ~= "can_take" then
          goto lbl_70
        end
      end
    end
    L9_3 = "#00ff00"
    ::lbl_70::
    L10_3 = L9_3
    L11_3 = L0_1.format
    L12_3 = TRSTR
    L12_3 = L12_3["calendar_event.day"]
    L13_3 = {}
    L14_3 = A2_3.id
    L13_3.day = L14_3
    L11_3 = L11_3(L12_3, L13_3)
    L10_3 = L10_3 .. L11_3
    L5_3.caption = L10_3
    L11_3 = A1_3
    L10_3 = A1_3.findWidget
    L12_3 = "item_bg_open"
    L10_3 = L10_3(L11_3, L12_3)
    L11_3 = A2_3.status
    L11_3 = L11_3 == "can_take"
    L10_3.visible = L11_3
    L11_3 = A1_3
    L10_3 = A1_3.findWidget
    L12_3 = "item_bg_opened"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.visible = L4_3
    L10_3.inheritsPick = L4_3
    L12_3 = A1_3
    L11_3 = A1_3.findWidget
    L13_3 = "item_bg_unavailable"
    L11_3 = L11_3(L12_3, L13_3)
    L12_3 = A2_3.status
    L12_3 = L12_3 ~= "can_take"
    L11_3.visible = L12_3
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2.baseclass
    L1_3 = L1_3.onBeginScroll
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = A0_3.window
    L1_3 = L1_3.day_popup
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  L3_2 = L2_2
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L1_2.delegate = L3_2
end

L16_1.add_rewards = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "calendar_event_list"
  L4_2 = L4_2(L5_2, L6_2)
  if not A1_2 then
    L5_2 = A0_2.has_reward
    A2_2 = L5_2 - 1
    L6_2 = L4_2
    L5_2 = L4_2.getWidgetByIndex
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2 = L5_2
    L5_2 = A0_2.days
    L6_2 = A2_2 + 1
    A3_2 = L5_2[L6_2]
  end
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L6_1.calendar_event_take_reward
    L1_3 = {}
    L2_3 = A2_2
    L2_3 = L2_3 + 1
    L1_3.reward_id = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L2_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = L0_3.rewards
      if L2_3 then
        L2_3 = L3_1.stat_rewards
        L3_3 = L0_3.rewards
        L4_3 = {}
        L5_3 = "calendar_event"
        L6_3 = A2_2
        L6_3 = L6_3 + 1
        L4_3.k1 = L6_3
        L4_3[1] = L5_3
        L5_3 = {}
        L5_3.mechanics = "calendar"
        L2_3(L3_3, L4_3, L5_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.drop_reward
      L4_3 = A1_2
      L5_3 = L1_3
      L6_3 = L0_3
      L7_3 = A3_2
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
      L2_3 = ui_event_sound
      L3_3 = "tap_gui"
      L2_3(L3_3)
      A3_2.status = "taken"
      L2_3 = L4_2
      L3_3 = L2_3
      L2_3 = L2_3.redrawItemAt
      L4_3 = A2_2
      L2_3(L3_3, L4_3)
    end
  end
  
  L5_2(L6_2, L7_2)
end

L16_1.get_reward = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "reward"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L10_1.get_reward_icon
  L8_2 = A4_2.reward
  L8_2 = L8_2.type
  L7_2 = L7_2(L8_2)
  L8_2 = L9_1.absolute_center
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  if not L7_2 then
    L9_2 = A3_2.chests
    if L9_2 then
      L9_2 = A3_2.chests
      L9_2 = #L9_2
      if 0 < L9_2 then
        L9_2 = {}
        L10_2 = {}
        L11_2 = ipairs
        L12_2 = A3_2.chests
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = L15_2.rewards
          L17_2 = {}
          L17_2.scale = 0.18
          L18_2 = L9_1.absolute_center
          L19_2 = A1_2
          L18_2 = L18_2(L19_2)
          L17_2.chest_pos = L18_2
          L18_2 = L15_2.type
          L17_2.type = L18_2
          L18_2 = L15_2.level
          L17_2.league = L18_2
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = L9_2
          L20_2 = L17_2
          L18_2(L19_2, L20_2)
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = L10_2
          L20_2 = L16_2
          L18_2(L19_2, L20_2)
        end
        L12_2 = A0_2
        L11_2 = A0_2.multi_animate_open
        L13_2 = L10_2
        L14_2 = A2_2
        L15_2 = L9_2
        L11_2(L12_2, L13_2, L14_2, L15_2)
    end
  end
  else
    L9_2 = L9_1.drop_rewards_widget
    L10_2 = L6_2
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = A0_2.bank_road
  if L9_2 then
    L9_2 = A0_2.window
    L10_2 = A0_2.bank_road
    L11_2 = L10_2
    L10_2 = L10_2.get_reward_pos
    L12_2 = A4_2.reward
    L12_2 = L12_2.type
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_1.widget_to_sprite
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L12_2 = L17_1.play
    L13_2 = {}
    L13_2.modal = L9_2
    L13_2.icon = L11_2
    L13_2.start_pos = L8_2
    L13_2.end_pos = L10_2
    L13_2.time = 0.8
    L13_2.hide_time = 0.05
    L13_2.end_scale = 0.6
    L14_2 = {}
    L15_2 = 0
    L16_2 = -50
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.delta = L14_2
    
    function L14_2()
      local L0_3, L1_3
      L0_3 = A0_2.bank_road
      if L0_3 then
        L0_3 = A0_2.bank_road
        L1_3 = L0_3
        L0_3 = L0_3.update_reward_road
        L0_3(L1_3)
      end
    end
    
    L13_2.on_end = L14_2
    L12_2(L13_2)
  end
end

L16_1.drop_reward = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L16_1.multi_animate_open = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
end

L16_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.calendar_event
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["clanwar.wnd.timer_complete"]
    L2_2.caption = L6_2
    L6_2 = A0_2.window
    L7_2 = L6_2
    L6_2 = L6_2.close
    L6_2(L7_2)
    return
  end
  if L5_2 then
    L6_2 = L5_2.end_at
    if L6_2 then
      goto lbl_34
    end
  end
  L6_2 = 0
  ::lbl_34::
  L7_2 = L6_2 or L7_2
  if not L6_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 - L4_2
  if L7_2 < 0 then
    L7_2 = 0
  end
  L8_2 = L1_1.timediff_tostring
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L2_2.caption = L8_2
end

L16_1.update_timer = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A3_2.reward
  L6_2 = L10_1.fill_event_reward
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = {}
  L9_2.disabled = A4_2
  L9_2.hide_tick = true
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L12_1.get_reward_info
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  if A2_2 then
    L9_2 = L8_2.title
    if L9_2 then
      L9_2 = L8_2.title
      A2_2.caption = L9_2
    end
  end
end

L16_1.setup_reward_item = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L10_1.get_popup_reward_info
  L6_2 = A2_2.reward
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2.reward
  L6_2 = L6_2.type
  L7_2 = L5_1.extra_reward_type
  L7_2 = L7_2.paragon_mana
  if L6_2 ~= L7_2 then
    L6_2 = A2_2.reward
    L6_2 = L6_2.type
    L7_2 = L5_1.extra_reward_type
    L7_2 = L7_2.titan_soul_stone_rnd
    if L6_2 ~= L7_2 then
      L6_2 = A2_2.reward
      L6_2 = L6_2.type
      L7_2 = L5_1.extra_reward_type
      L7_2 = L7_2.legend_titan_soul_stone_rnd
      if L6_2 ~= L7_2 then
        goto lbl_26
      end
    end
  end
  L6_2 = L12_1.get_reward_info
  L7_2 = A2_2.reward
  L6_2 = L6_2(L7_2)
  L5_2 = L6_2
  ::lbl_26::
  L6_2 = A2_2.status
  if L6_2 ~= "taken" then
    L6_2 = A2_2.status
    if L6_2 ~= "can_take" then
      L6_2 = "#F2DB22"
      L7_2 = L11_1.get_plural_with_number
      L8_2 = TRSTR
      L8_2 = L8_2["calendar_event.reward_descr"]
      L9_2 = {}
      L10_2 = A2_2.id
      L9_2.day = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L6_2 .. L7_2
      L5_2.status = L6_2
    end
  end
  if L5_2 then
    L6_2 = L5_2.title
    if L6_2 then
      L6_2 = A0_2.day_popup
      L7_2 = L6_2
      L6_2 = L6_2.update_info
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = A0_2.day_popup
      L6_2 = L6_2.root
      L7_2 = L6_2
      L6_2 = L6_2.show_on_widget
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    end
  end
end

L16_1.show_popup = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.day_popup
  if L1_2 then
    L1_2 = A0_2.day_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L16_1.on_close = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2.bank_road
  if L6_2 then
    L6_2 = A0_2.bank_road
    L7_2 = L6_2
    L6_2 = L6_2.drop_rewards
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L16_1.drop_rewards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.calendar_event
  L5_2 = L3_2
  L4_2 = L3_2.get_pass_to_buy
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.start_thread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      A0_2._lock_close = true
      L0_3 = L4_1.donate
      L0_3 = L0_3.by_id
      L1_3 = L4_2.donate_id
      L0_3 = L0_3[L1_3]
      L1_3 = L14_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2.window
      L4_3 = A0_2.window
      L4_3 = L4_3.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "trophy"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = A0_2.bank_road
        if L1_3 then
          L1_3 = A0_2.bank_road
          L2_3 = L1_3
          L1_3 = L1_3.update_pass_button
          L1_3(L2_3)
          L1_3 = A0_2.bank_road
          L2_3 = L1_3
          L1_3 = L1_3.update_reward_road
          L1_3(L2_3)
        end
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.fill_data
        L1_3(L2_3)
        L1_3 = A0_2.window
        L1_3 = L1_3.root
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "calendar_event_list"
        L1_3 = L1_3(L2_3, L3_3)
        L3_3 = L1_3
        L2_3 = L1_3.redrawAllItems
        L2_3(L3_3)
        L2_3 = L3_2
        L3_3 = L2_3
        L2_3 = L2_3.get_pass_to_buy
        L4_3 = L2_2
        L2_3 = L2_3(L3_3, L4_3)
        if not L2_3 then
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.setup_bank_block
          L3_3(L4_3)
          A0_2.bank_road = nil
        end
      end
      A0_2._lock_close = nil
    end
    
    L5_2(L6_2, L7_2)
  end
end

L16_1.buy_pass = L18_1
return L16_1
