local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.message_box"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.rewards_fill"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.chest"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.string"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L6_1
L16_1 = L16_1(L17_1)
L16_1.name = "daily_rewards_modal"
L17_1 = require
L18_1 = "model.daily_gift_drop"
L17_1 = L17_1(L18_1)

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.window = A1_2
  L2_2 = {}
  A0_2.days = L2_2
  A0_2.has_reward = nil
  A0_2.last_reward = 0
end

L16_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L7_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/calendar/day_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.window
  L6_2 = L6_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.day_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L1_2 = A0_2._chest_anim
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_chest_block
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.add_days
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "calendar_event_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chest_block_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bank_block"
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.visible = true
  L2_2.visible = false
  L3_2.visible = true
  L4_2.visible = false
  if L1_2 then
    L5_2 = A0_2.last_reward
    if L5_2 then
      L5_2 = 84
      L6_2 = 5
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = A0_2.last_reward
      L8_2 = L8_2 - 1
      L8_2 = L8_2 / L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = L7_2 * L5_2
      L1_2.scroll = L8_2
    end
  end
end

L16_1.on_show = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.animation
  if L1_2 then
    L1_2 = A0_2.animation
    L2_2 = L1_2
    L1_2 = L1_2.Stop
    L1_2(L2_2)
  end
  L1_2 = A0_2.day_popup
  if L1_2 then
    L1_2 = A0_2.day_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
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

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.days = L1_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L17_1.get_gifts_list
  L3_2 = L1_1.instance
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L17_1.current_gift_day
  L4_2 = L1_1.instance
  L5_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = "not_available"
    if L8_2 < L3_2 then
      L10_2 = "recieved"
    elseif L8_2 == L3_2 then
      A0_2.last_reward = L8_2
      if L4_2 then
        L10_2 = "available"
        A0_2.has_reward = L8_2
      else
        L10_2 = "recieved_today"
      end
    end
    L11_2 = A0_2.days
    L12_2 = {}
    L12_2.id = L8_2
    L13_2 = L8_2 - 1
    L12_2.idx = L13_2
    L13_2 = L9_2.gifts
    L13_2 = L13_2[1]
    L12_2.reward = L13_2
    L12_2.status = L10_2
    L13_2 = L9_2.vip_level
    L12_2.vip = L13_2
    L11_2[L8_2] = L12_2
  end
end

L16_1.fill_data = L18_1

function L18_1(A0_2)
  local L1_2
  A0_2._stop_animation = true
end

L16_1.on_hide = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L12_1.scroll_list_with_popup_delegate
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
      if L3_3 == "available" then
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
      if L3_3 ~= "available" then
        L3_3 = A0_3.window
        L4_3 = L3_3
        L3_3 = L3_3.show_day_popup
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
    L4_3 = "ui/calendar/day_cell.layout"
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
    L4_3 = L4_3 == "recieved"
    L5_3 = A2_3.reward
    L5_3 = L5_3.type
    L6_3 = L4_1.reward_type
    L6_3 = L6_3.hero
    if L5_3 == L6_3 then
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_container"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.visible = true
      L6_3 = A0_3.window
      L7_3 = L6_3
      L6_3 = L6_3.setup_reward_hero
      L8_3 = L5_3
      L10_3 = A1_3
      L9_3 = A1_3.findWidget
      L11_3 = "item_name"
      L9_3 = L9_3(L10_3, L11_3)
      L10_3 = A2_3
      L11_3 = L4_3
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "item_container"
      L6_3 = L6_3(L7_3, L8_3)
      L6_3.visible = false
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "chest_container"
      L6_3 = L6_3(L7_3, L8_3)
      L6_3.visible = false
    else
      L5_3 = A2_3.reward
      L5_3 = L5_3.type
      L6_3 = L4_1.extra_reward_type
      L6_3 = L6_3.pair_chest
      if L5_3 == L6_3 then
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "chest_container"
        L5_3 = L5_3(L6_3, L7_3)
        L5_3.visible = true
        L7_3 = A1_3
        L6_3 = A1_3.findWidget
        L8_3 = "hero_container"
        L6_3 = L6_3(L7_3, L8_3)
        L6_3.visible = false
        L7_3 = A1_3
        L6_3 = A1_3.findWidget
        L8_3 = "item_container"
        L6_3 = L6_3(L7_3, L8_3)
        L6_3.visible = false
        L6_3 = A0_3.window
        L7_3 = L6_3
        L6_3 = L6_3.setup_reward_item
        L8_3 = L5_3
        L10_3 = A1_3
        L9_3 = A1_3.findWidget
        L11_3 = "item_name"
        L9_3 = L9_3(L10_3, L11_3)
        L10_3 = A2_3
        L11_3 = L4_3
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
      else
        L6_3 = A1_3
        L5_3 = A1_3.findWidget
        L7_3 = "item_container"
        L5_3 = L5_3(L6_3, L7_3)
        L5_3.visible = true
        L6_3 = A0_3.window
        L7_3 = L6_3
        L6_3 = L6_3.setup_reward_item
        L8_3 = L5_3
        L10_3 = A1_3
        L9_3 = A1_3.findWidget
        L11_3 = "item_name"
        L9_3 = L9_3(L10_3, L11_3)
        L10_3 = A2_3
        L11_3 = L4_3
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
        L7_3 = A1_3
        L6_3 = A1_3.findWidget
        L8_3 = "hero_container"
        L6_3 = L6_3(L7_3, L8_3)
        L6_3.visible = false
        L7_3 = A1_3
        L6_3 = A1_3.findWidget
        L8_3 = "chest_container"
        L6_3 = L6_3(L7_3, L8_3)
        L6_3.visible = false
      end
    end
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "tick"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.visible = L4_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_bg"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.status
    L6_3 = L6_3 ~= "available"
    L5_3.inheritsPick = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_bg"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = A2_3
      L3_4 = A2_3.idx
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_bg_open"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.status
    L6_3 = L6_3 == "available"
    L5_3.visible = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_bg_opened"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.visible = L4_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_bg_unavailable"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.status
    L6_3 = L6_3 == "not_available"
    L5_3.visible = L6_3
    L5_3 = false
    L6_3 = 1
    L7_3 = A2_3.vip
    if L7_3 then
      L7_3 = A2_3.vip
      if L7_3 ~= 0 then
        L5_3 = true
        L7_3 = A2_3.reward
        L7_3 = L7_3.vip_multiplier
        L6_3 = L7_3 or L6_3
        if not L7_3 then
          L6_3 = 2
        end
      end
    end
    L7_3 = A2_3.reward
    L7_3 = L7_3.type
    L8_3 = L4_1.reward_type
    L8_3 = L8_3.gems
    if L7_3 == L8_3 then
      L8_3 = A1_3
      L7_3 = A1_3.findWidget
      L9_3 = "vip"
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = A2_3.reward
      L8_3 = L8_3.amount
      L8_3 = L8_3 * L6_3
      L9_3 = TRSTR
      L9_3 = L9_3.icon_gems
      L8_3 = L8_3 .. L9_3
      L7_3.caption = L8_3
    else
      L7_3 = A2_3.reward
      L7_3 = L7_3.type
      L8_3 = L4_1.reward_type
      L8_3 = L8_3.money
      if L7_3 == L8_3 then
        L8_3 = A1_3
        L7_3 = A1_3.findWidget
        L9_3 = "vip"
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = A2_3.reward
        L8_3 = L8_3.amount
        L8_3 = L8_3 * L6_3
        L9_3 = TRSTR
        L9_3 = L9_3.icon_gold
        L8_3 = L8_3 .. L9_3
        L7_3.caption = L8_3
      else
        L7_3 = A2_3.reward
        L7_3 = L7_3.type
        L8_3 = L4_1.reward_type
        L8_3 = L8_3.hero
        if L7_3 == L8_3 then
          L8_3 = A1_3
          L7_3 = A1_3.findWidget
          L9_3 = "vip"
          L7_3 = L7_3(L8_3, L9_3)
          L7_3.caption = ""
        elseif L5_3 and L4_3 then
          L8_3 = A1_3
          L7_3 = A1_3.findWidget
          L9_3 = "vip"
          L7_3 = L7_3(L8_3, L9_3)
          L8_3 = "x"
          L9_3 = A2_3.reward
          L9_3 = L9_3.amount
          L10_3 = "\n"
          L11_3 = A2_3.reward
          L11_3 = L11_3.amount
          L11_3 = L11_3 * L6_3
          L12_3 = TRSTR
          L12_3 = L12_3["common.for"]
          L13_3 = "VIP"
          L14_3 = A2_3.vip
          L8_3 = L8_3 .. L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3 .. L14_3
          L7_3.caption = L8_3
        elseif L5_3 then
          L8_3 = A1_3
          L7_3 = A1_3.findWidget
          L9_3 = "vip"
          L7_3 = L7_3(L8_3, L9_3)
          L8_3 = "x"
          L9_3 = A2_3.reward
          L9_3 = L9_3.amount
          L10_3 = [[

#FFEF98x]]
          L11_3 = A2_3.reward
          L11_3 = L11_3.amount
          L11_3 = L11_3 * L6_3
          L12_3 = TRSTR
          L12_3 = L12_3["common.for"]
          L13_3 = L12_1.format_vip
          L14_3 = A2_3.vip
          L13_3 = L13_3(L14_3)
          L8_3 = L8_3 .. L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3
          L7_3.caption = L8_3
        else
          L7_3 = A2_3.reward
          L7_3 = L7_3.amount
          if 1 < L7_3 then
            L8_3 = A1_3
            L7_3 = A1_3.findWidget
            L9_3 = "vip"
            L7_3 = L7_3(L8_3, L9_3)
            L8_3 = "x"
            L9_3 = A2_3.reward
            L9_3 = L9_3.amount
            L8_3 = L8_3 .. L9_3
            L7_3.caption = L8_3
          else
            L8_3 = A1_3
            L7_3 = A1_3.findWidget
            L9_3 = "vip"
            L7_3 = L7_3(L8_3, L9_3)
            L7_3.caption = ""
          end
        end
      end
    end
    L8_3 = A1_3
    L7_3 = A1_3.findWidget
    L9_3 = "vip"
    L7_3 = L7_3(L8_3, L9_3)
    L8_3 = not L4_3
    L7_3.enabled = L8_3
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
    L1_3 = L1_3.hide
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  L3_2 = L2_2
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L1_2.delegate = L3_2
end

L16_1.add_days = L18_1

function L18_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L1_1.instance
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L17_1.is_time_to_get_gift
  L3_2 = L0_2
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = L1_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.stats
    L3_2 = L3_2.daily_gift_progress
    L4_2 = L3_1.settings
    L4_2 = L4_2.daily_gift_progress
    L2_2 = L3_2 >= L4_2
  end
  return L2_2
end

L16_1.get_notification = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "list"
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
  L5_2 = L5_1.daily_gift
  L6_2 = {}
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = L5_2.rewards
  L8_2 = L2_1.stat_rewards
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = "calendar"
  L12_2 = A0_2.has_reward
  L10_2.k1 = L12_2
  L10_2[1] = L11_2
  L11_2 = {}
  L11_2.mechanics = "calendar"
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = nil
  L9_2 = #L7_2
  if L9_2 == 1 then
    L9_2 = L7_2[1]
    L9_2 = L9_2.id
    L10_2 = L7_2[1]
    L10_2 = L10_2.type
    L11_2 = L4_1.reward_type
    L11_2 = L11_2.hero
    if L10_2 == L11_2 then
      L10_2 = L5_1.accept_hero
      L11_2 = {}
      L11_2.hero_id = L9_2
      L10_2 = L10_2(L11_2)
      L11_2 = L1_1.instance
      L12_2 = L11_2
      L11_2 = L11_2.execute
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2 = L10_2.accepted
        if L11_2 then
          L11_2 = L1_1.instance
          L11_2 = L11_2.model
          L11_2 = L11_2.heroes
          L11_2 = L11_2[L9_2]
          L12_2 = L11_2
          L11_2 = L11_2.dump
          L11_2 = L11_2(L12_2)
          L12_2 = require
          L13_2 = "window.new_hero_modal"
          L12_2 = L12_2(L13_2)
          L13_2 = L11_2
          L12_2 = L12_2(L13_2)
          L8_2 = L12_2
        else
          L11_2 = {}
          L12_2 = L3_1.units
          L12_2 = L12_2.by_id
          L12_2 = L12_2[L9_2]
          L11_2.hero_def = L12_2
          L12_2 = L10_2.stones
          L11_2.stone_count = L12_2
          L12_2 = require
          L13_2 = "alerts.already_have_hero"
          L12_2 = L12_2(L13_2)
          L13_2 = L11_2
          L12_2 = L12_2(L13_2)
          L8_2 = L12_2
        end
      end
    end
  end
  if not L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.animate_drop
    L11_2 = A1_2
    L12_2 = A3_2
    L13_2 = L6_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = ui_event_sound
    L10_2 = "tap_gui"
    L9_2(L10_2)
  else
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  end
  A3_2.status = "recieved_today"
  L10_2 = L4_2
  L9_2 = L4_2.redrawItemAt
  L11_2 = A2_2
  L9_2(L10_2, L11_2)
end

L16_1.get_reward = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A2_2.reward
  L4_2 = L4_2.type
  L5_2 = L4_1.extra_reward_type
  L5_2 = L5_2.pair_chest
  if L4_2 == L5_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1.get_reward_icon
  L6_2 = A2_2.reward
  L6_2 = L6_2.type
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.mygui
    L6_2 = L6_2.RenderManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.renderLayout
    L8_2 = {}
    L9_2 = 50
    L10_2 = 44
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = "ui/items/item_medium.layout"
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.setup_reward_item
    L9_2 = L6_2
    L10_2 = nil
    L11_2 = A2_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L6_2
    L7_2 = L6_2.render
    L7_2(L8_2)
    L7_2 = L6_2.image
    L8_2 = {}
    L9_2 = L6_2.width
    L9_2 = L9_2 / 2
    L10_2 = L6_2.height
    L10_2 = L10_2 / 2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.Hotspot = L8_2
    L8_2 = L12_1.drop_item
    L9_2 = {}
    L10_2 = L12_1.absolute_center
    L11_2 = L4_2
    L10_2 = L10_2(L11_2)
    L9_2.from = L10_2
    L9_2.image = L7_2
    L11_2 = L4_2
    L10_2 = L4_2.isUserString
    L12_2 = "drop_to"
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L4_2
      L10_2 = L4_2.getUserString
      L12_2 = "drop_to"
      L10_2 = L10_2(L11_2, L12_2)
    end
    L9_2.drop_to = L10_2
    L10_2 = L10_1.current_scene
    L8_2(L9_2, L10_2)
  else
    L6_2 = A2_2.reward
    L6_2 = L6_2.type
    L7_2 = L4_1.reward_type
    L7_2 = L7_2.skin_coins
    if L6_2 == L7_2 then
      L6_2 = L12_1.drop_rewards_widget
      L7_2 = L4_2
      L8_2 = A3_2
      L6_2(L7_2, L8_2)
    else
      L7_2 = A3_2
      L6_2 = A3_2.get_locker
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L10_1.current_scene
      L8_2 = L7_2
      L7_2 = L7_2.drop_resource
      L9_2 = {}
      L10_2 = L12_1.absolute_center
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L9_2.start_pos = L10_2
      if L6_2 then
        L11_2 = L6_2
        L10_2 = L6_2.get_diff
        L10_2 = L10_2(L11_2)
        if L10_2 then
          goto lbl_92
        end
      end
      L10_2 = A2_2.reward
      L10_2 = L10_2.amount
      ::lbl_92::
      L9_2.count = L10_2
      L9_2.locker = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L16_1.animate_drop = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = ""
  L6_2 = A3_2.reward
  L6_2 = L6_2.type
  L7_2 = L4_1.reward_type
  L7_2 = L7_2.item
  if L6_2 == L7_2 then
    L6_2 = L8_1.fill_layout
    L7_2 = A1_2
    L8_2 = A3_2.reward
    L8_2 = L8_2.id
    L9_2 = A4_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L2_1.get_item_name
    L7_2 = A3_2.reward
    L7_2 = L7_2.id
    L8_2 = A4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  else
    L6_2 = A3_2.reward
    L6_2 = L6_2.type
    L7_2 = L4_1.reward_type
    L7_2 = L7_2.gems
    if L6_2 == L7_2 then
      L6_2 = L8_1.resource_cell
      L7_2 = A1_2
      L8_2 = {}
      L9_2 = A3_2.reward
      L9_2 = L9_2.amount
      L8_2.amount1 = L9_2
      L9_2 = L4_1.currency
      L9_2 = L9_2._tostring
      L10_2 = L4_1.currency
      L10_2 = L10_2.gems
      L9_2 = L9_2[L10_2]
      L8_2.resource_name = L9_2
      L8_2.disabled = A4_2
      L6_2(L7_2, L8_2)
      L6_2 = TRSTR
      L5_2 = L6_2.gems
    else
      L6_2 = A3_2.reward
      L6_2 = L6_2.type
      L7_2 = L4_1.reward_type
      L7_2 = L7_2.money
      if L6_2 == L7_2 then
        L6_2 = L8_1.resource_cell
        L7_2 = A1_2
        L8_2 = {}
        L9_2 = A3_2.reward
        L9_2 = L9_2.amount
        L8_2.amount1 = L9_2
        L9_2 = L4_1.currency
        L9_2 = L9_2._tostring
        L10_2 = L4_1.currency
        L10_2 = L10_2.gold
        L9_2 = L9_2[L10_2]
        L8_2.resource_name = L9_2
        L8_2.disabled = A4_2
        L6_2(L7_2, L8_2)
        L6_2 = TRSTR
        L5_2 = L6_2.gold
      else
        L6_2 = A3_2.reward
        L6_2 = L6_2.type
        L7_2 = L4_1.reward_type
        L7_2 = L7_2.tournament_tickets
        if L6_2 == L7_2 then
          L6_2 = L8_1.resource_cell
          L7_2 = A1_2
          L8_2 = {}
          L9_2 = A3_2.reward
          L9_2 = L9_2.amount
          L8_2.amount1 = L9_2
          L9_2 = L4_1.currency
          L9_2 = L9_2._tostring
          L10_2 = L4_1.currency
          L10_2 = L10_2.tournament_tickets
          L9_2 = L9_2[L10_2]
          L8_2.resource_name = L9_2
          L8_2.disabled = A4_2
          L6_2(L7_2, L8_2)
          L6_2 = TRSTR
          L5_2 = L6_2.tournament_tickets
        else
          L6_2 = A3_2.reward
          L6_2 = L6_2.type
          L7_2 = L4_1.reward_type
          L7_2 = L7_2.energy
          if L6_2 == L7_2 then
            L6_2 = L8_1.resource_cell
            L7_2 = A1_2
            L8_2 = {}
            L9_2 = A3_2.reward
            L9_2 = L9_2.amount
            L8_2.amount1 = L9_2
            L9_2 = L4_1.reward_type
            L9_2 = L9_2._tostring
            L10_2 = L4_1.reward_type
            L10_2 = L10_2.energy
            L9_2 = L9_2[L10_2]
            L8_2.resource_name = L9_2
            L8_2.disabled = A4_2
            L6_2(L7_2, L8_2)
            L6_2 = TRSTR
            L5_2 = L6_2.energy
          else
            L6_2 = A3_2.reward
            L6_2 = L6_2.type
            L7_2 = L4_1.reward_type
            L7_2 = L7_2.skin_coins
            if L6_2 == L7_2 then
              L6_2 = L8_1.resource_cell
              L7_2 = A1_2
              L8_2 = {}
              L9_2 = A3_2.reward
              L9_2 = L9_2.amount
              L8_2.amount1 = L9_2
              L9_2 = L4_1.reward_type
              L9_2 = L9_2._tostring
              L10_2 = L4_1.reward_type
              L10_2 = L10_2.skin_coins
              L9_2 = L9_2[L10_2]
              L8_2.resource_name = L9_2
              L8_2.disabled = A4_2
              L6_2(L7_2, L8_2)
              L7_2 = A1_2
              L6_2 = A1_2.setUserString
              L8_2 = "create_fireworks"
              L9_2 = L4_1.reward_type
              L9_2 = L9_2._tostring
              L10_2 = L4_1.reward_type
              L10_2 = L10_2.skin_coins
              L9_2 = L9_2[L10_2]
              L6_2(L7_2, L8_2, L9_2)
              L6_2 = A3_2.reward
              L6_2 = L6_2.vip_multiplier
              if not L6_2 then
                L6_2 = 1
              end
              L8_2 = A1_2
              L7_2 = A1_2.setUserString
              L9_2 = "item_amount"
              L10_2 = A3_2.reward
              L10_2 = L10_2.amount
              L10_2 = L10_2 * L6_2
              L7_2(L8_2, L9_2, L10_2)
              L8_2 = A1_2
              L7_2 = A1_2.setUserString
              L9_2 = "dnt_destroy"
              L10_2 = "true"
              L7_2(L8_2, L9_2, L10_2)
              L7_2 = TRSTR
              L5_2 = L7_2["hero_skin.skin_signs"]
            else
              L6_2 = A3_2.reward
              L6_2 = L6_2.type
              L7_2 = L4_1.extra_reward_type
              L7_2 = L7_2.pair_chest
              if L6_2 == L7_2 then
                L6_2 = L13_1.create_pair_chest_item
                L7_2 = A1_2
                L8_2 = {}
                L9_2 = A3_2.reward
                L9_2 = L9_2.id
                L8_2.id = L9_2
                L9_2 = A3_2.reward
                L9_2 = L9_2.amount
                L8_2.amount = L9_2
                L9_2 = {}
                L9_2.scale = 2
                L9_2.disabled = A4_2
                L10_2 = {}
                L10_2.x = 10
                L10_2.y = 17
                L9_2.position = L10_2
                L10_2 = true
                L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
                L7_2 = TRSTR
                L5_2 = L7_2.pair_chest
                L6_2.inheritsPick = true
              else
                L6_2 = A3_2.reward
                L6_2 = L6_2.type
                L7_2 = L4_1.extra_reward_type
                L7_2 = L7_2.legend_soul_stone_rnd
                if L6_2 == L7_2 then
                  L6_2 = L13_1.create_pair_chest_item
                  L7_2 = A1_2
                  L8_2 = {}
                  L9_2 = A3_2.reward
                  L9_2 = L9_2.id
                  L8_2.id = L9_2
                  L9_2 = A3_2.reward
                  L9_2 = L9_2.amount
                  L8_2.amount = L9_2
                  L9_2 = {}
                  L9_2.scale = 2
                  L9_2.disabled = A4_2
                  L10_2 = {}
                  L10_2.x = 10
                  L10_2.y = 17
                  L9_2.position = L10_2
                  L10_2 = true
                  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
                  L7_2 = TRSTR
                  L5_2 = L7_2.pair_chest
                  L6_2.inheritsPick = true
                else
                  L7_2 = A1_2
                  L6_2 = A1_2.findSkinWidget
                  L8_2 = "frame"
                  L6_2 = L6_2(L7_2, L8_2)
                  L6_2.colour = "#969696"
                  L7_2 = A1_2
                  L6_2 = A1_2.findSkinWidget
                  L8_2 = "icon"
                  L6_2 = L6_2(L7_2, L8_2)
                  L6_2.colour = "#000000"
                  L7_2 = A1_2
                  L6_2 = A1_2.findSkinWidget
                  L8_2 = "icon"
                  L6_2 = L6_2(L7_2, L8_2)
                  L6_2.image = nil
                  L7_2 = A1_2
                  L6_2 = A1_2.findSkinWidget
                  L8_2 = "x_value"
                  L6_2 = L6_2(L7_2, L8_2)
                  if L6_2 then
                    L7_2 = A1_2
                    L6_2 = A1_2.findSkinWidget
                    L8_2 = "x_value"
                    L6_2 = L6_2(L7_2, L8_2)
                    L7_2 = "x"
                    L8_2 = A3_2.reward
                    L8_2 = L8_2.amount
                    L7_2 = L7_2 .. L8_2
                    L6_2.caption = L7_2
                  end
                  L7_2 = A1_2
                  L6_2 = A1_2.findSkinWidget
                  L8_2 = "type"
                  L6_2 = L6_2(L7_2, L8_2)
                  L7_2 = L6_2
                  L6_2 = L6_2.changeWidgetSkin
                  L8_2 = "PanelEmpty"
                  L6_2(L7_2, L8_2)
                end
              end
            end
          end
        end
      end
    end
  end
  if A2_2 then
    A2_2.caption = L5_2
  end
end

L16_1.setup_reward_item = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = {}
  if A4_2 then
    L5_2.disabled = A4_2
  end
  L6_2 = L9_1.fill_reward
  L7_2 = A1_2
  L8_2 = A3_2.reward
  L8_2 = L8_2.id
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  if A2_2 then
    L6_2 = L2_1.get_hero_name
    L7_2 = A3_2.reward
    L7_2 = L7_2.id
    L6_2 = L6_2(L7_2)
    A2_2.caption = L6_2
  end
end

L16_1.setup_reward_hero = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = tonumber
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = "MaxHeight"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.textSize
  L3_2 = A0_2.size
  L4_2 = false
  while true do
    L5_2 = L2_2.width
    L6_2 = L3_2.width
    if not (L5_2 > L6_2) then
      L5_2 = L2_2.height
      L6_2 = L3_2.height
    end
    if not (L5_2 > L6_2) or L4_2 then
      break
    end
    L5_2 = L3_2.height
    L5_2 = L5_2 + 10
    L3_2.height = L5_2
    L5_2 = L3_2.height
    if L1_2 <= L5_2 then
      L3_2.height = L1_2
      L4_2 = true
    end
    A0_2.size = L3_2
    L2_2 = A0_2.textSize
  end
  L5_2 = L2_2.width
  L6_2 = L3_2.width
  if L5_2 <= L6_2 then
    L5_2 = L2_2.height
    L6_2 = L3_2.height
    if L5_2 < L6_2 then
      L5_2 = L2_2.height
      L3_2.height = L5_2
      A0_2.size = L3_2
    end
  end
end

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L5_2 = A0_2.day_popup
  L7_2 = L5_2
  L6_2 = L5_2.get_baloon_pos
  L8_2 = A1_2.absoluteRect
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "descr"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "gift_descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A2_2.reward
  L10_2 = L10_2.type
  L11_2 = L4_1.reward_type
  L11_2 = L11_2.item
  if L10_2 == L11_2 then
    L10_2 = L2_1.get_item_name
    L11_2 = A2_2.reward
    L11_2 = L11_2.id
    L10_2 = L10_2(L11_2)
    L7_2.caption = L10_2
    L10_2 = L2_1.get_item_descr
    L11_2 = A2_2.reward
    L11_2 = L11_2.id
    L10_2 = L10_2(L11_2)
    L8_2.caption = L10_2
  else
    L10_2 = A2_2.reward
    L10_2 = L10_2.type
    L11_2 = L4_1.reward_type
    L11_2 = L11_2.gems
    if L10_2 == L11_2 then
      L10_2 = TRSTR
      L10_2 = L10_2.gems
      L7_2.caption = L10_2
      L10_2 = TRSTR
      L10_2 = L10_2["gems.descr"]
      L8_2.caption = L10_2
    else
      L10_2 = A2_2.reward
      L10_2 = L10_2.type
      L11_2 = L4_1.reward_type
      L11_2 = L11_2.tournament_tickets
      if L10_2 == L11_2 then
        L10_2 = TRSTR
        L10_2 = L10_2.tournament_tickets
        L7_2.caption = L10_2
        L10_2 = TRSTR
        L10_2 = L10_2["tournament_tickets.descr"]
        L8_2.caption = L10_2
      else
        L10_2 = A2_2.reward
        L10_2 = L10_2.type
        L11_2 = L4_1.reward_type
        L11_2 = L11_2.hero
        if L10_2 == L11_2 then
          L10_2 = L3_1.units
          L10_2 = L10_2.by_id
          L11_2 = A2_2.reward
          L11_2 = L11_2.id
          L10_2 = L10_2[L11_2]
          L11_2 = L2_1.get_hero_name
          L12_2 = A2_2.reward
          L12_2 = L12_2.id
          L11_2 = L11_2(L12_2)
          L7_2.caption = L11_2
          L11_2 = L2_1.get_hero_descr
          L12_2 = A2_2.reward
          L12_2 = L12_2.id
          L11_2 = L11_2(L12_2)
          L8_2.caption = L11_2
        else
          L10_2 = A2_2.reward
          L10_2 = L10_2.type
          L11_2 = L4_1.reward_type
          L11_2 = L11_2.skin_coins
          if L10_2 == L11_2 then
            L10_2 = TRSTR
            L10_2 = L10_2["hero_skin.skin_signs"]
            L7_2.caption = L10_2
            L10_2 = ""
            L11_2 = A2_2.reward
            L11_2 = L11_2.vip_multiplier
            if not L11_2 then
              L11_2 = 1
            end
            L12_2 = math
            L12_2 = L12_2.floor
            L13_2 = A2_2.reward
            L13_2 = L13_2.amount
            L13_2 = L13_2 * L11_2
            L14_2 = L4_1.skin_currency
            L14_2 = #L14_2
            L13_2 = L13_2 / L14_2
            L12_2 = L12_2(L13_2)
            L13_2 = ipairs
            L14_2 = L4_1.skin_currency
            L13_2, L14_2, L15_2 = L13_2(L14_2)
            for L16_2, L17_2 in L13_2, L14_2, L15_2 do
              L18_2 = L10_2
              L19_2 = "  "
              L20_2 = TRSTR
              L21_2 = "icon_"
              L22_2 = L17_2
              L21_2 = L21_2 .. L22_2
              L20_2 = L20_2[L21_2]
              L21_2 = "x"
              L22_2 = L15_1.int_to_string
              L23_2 = L12_2
              L22_2 = L22_2(L23_2)
              L10_2 = L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2
            end
            L8_2.caption = L10_2
          else
            L10_2 = A2_2.reward
            L10_2 = L10_2.type
            L11_2 = L4_1.extra_reward_type
            L11_2 = L11_2.pair_chest
            if L10_2 == L11_2 then
              L10_2 = TRSTR
              L10_2 = L10_2.pair_chest
              L7_2.caption = L10_2
              L10_2 = A2_2.reward
              L10_2 = L10_2.id
              L11_2 = L1_1.instance
              L11_2 = L11_2.model
              L11_2 = L11_2.pair_chests
              L11_2 = L11_2[L10_2]
              L12_2 = L11_2
              L11_2 = L11_2.get_quantums_configuration
              L11_2, L12_2, L13_2 = L11_2(L12_2)
              L14_2 = L0_1.format
              L15_2 = {}
              L16_2 = "#{icon_stone}  ${pairs} x ${quantums}"
              L15_2.pairs = L11_2
              L15_2.quantums = L12_2
              L15_2[1] = L16_2
              L14_2 = L14_2(L15_2)
              L8_2.caption = L14_2
            else
              L10_2 = A2_2.reward
              L10_2 = L10_2.type
              L11_2 = L4_1.reward_type
              L11_2 = L11_2.energy
              if L10_2 == L11_2 then
                L10_2 = TRSTR
                L10_2 = L10_2.energy
                L7_2.caption = L10_2
                L10_2 = TRSTR
                L10_2 = L10_2["energy.descr"]
                L8_2.caption = L10_2
              end
            end
          end
        end
      end
    end
  end
  L10_2 = L18_1
  L11_2 = L8_2
  L10_2(L11_2)
  L10_2 = L8_2.top
  L11_2 = L8_2.height
  L10_2 = L10_2 + L11_2
  L11_2 = A2_2.status
  if L11_2 == "not_available" then
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["calendar.gift_descr_format"]
    L14_2 = A2_2.id
    L12_2.num = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L9_2.caption = L11_2
    L11_2 = L9_2.position
    L12_2 = L10_2 + 5
    L11_2.top = L12_2
    L9_2.position = L11_2
    L12_2 = L18_1
    L13_2 = L9_2
    L12_2(L13_2)
    L12_2 = L10_2 + 5
    L13_2 = L9_2.height
    L10_2 = L12_2 + L13_2
    L9_2.visible = true
  else
    L9_2.visible = false
  end
  L10_2 = L10_2 + 10
  L12_2 = L5_2
  L11_2 = L5_2.show
  L14_2 = L5_2
  L13_2 = L5_2.resize
  L15_2 = 0
  L17_2 = L5_2
  L16_2 = L5_2.findWidget
  L18_2 = "content"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.height
  L16_2 = L10_2 - L16_2
  L17_2 = L6_2
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
end

L16_1.show_day_popup = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = L3_1.settings
  L4_2 = L4_2.daily_gift_progress
  if 1 < A0_2 then
    A0_2 = A0_2 - 1
  end
  if A1_2 then
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = A0_2 - 1
    L6_2 = L6_2 * L4_2
    L7_2 = 0
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L5_2 + 1
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = A0_2 * L4_2
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  else
    L5_2 = A0_2 * L4_2
    L2_2 = L5_2 + 1
    L5_2 = A0_2 + 1
    L3_2 = L5_2 * L4_2
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.daily_gift_progress
  L4_2 = L1_2
  L3_2 = L1_2.get_user_profile_data
  L5_2 = "last_daily_gift_show"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L3_1.settings
  L4_2 = L4_2.daily_gift_progress
  L5_2 = L1_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_dayly_gift_bonus
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.daily_gift_bonus
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest_block_btn"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "chest_block_r"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "chest_block_w"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "progress_lbl"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.findWidget
  L13_2 = "chest_x_value"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L1_2.model
  L12_2 = L12_2.user
  L13_2 = L12_2
  L12_2 = L12_2.daily_gift_is_taken
  L14_2 = L1_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L2_2 >= L4_2 and L13_2
  A0_2._chest_ready = L13_2
  L13_2 = ""
  L14_2 = L3_1.settings
  L14_2 = L14_2.daily_gift_bonus
  L14_2 = L14_2[L5_2]
  if 1 < L14_2 then
    L14_2 = "#0fe7ffx"
    L15_2 = L3_1.settings
    L15_2 = L15_2.daily_gift_bonus
    L15_2 = L15_2[L5_2]
    L16_2 = "#ffffff"
    L13_2 = L14_2 .. L15_2 .. L16_2
    if L12_2 then
      L14_2 = L6_2 - 1
      L15_2 = L3_1.settings
      L15_2 = L15_2.daily_gift_bonus
      L15_2 = #L15_2
      if L14_2 > L15_2 then
        L15_2 = L3_1.settings
        L15_2 = L15_2.daily_gift_bonus
        L14_2 = #L15_2
      end
      L15_2 = L3_1.settings
      L15_2 = L15_2.daily_gift_bonus
      L15_2 = L15_2[L14_2]
      if L15_2 and 1 < L15_2 then
        L16_2 = "x"
        L17_2 = L15_2
        L16_2 = L16_2 .. L17_2
        L11_2.caption = L16_2
      else
        L11_2.caption = ""
      end
    else
      L14_2 = "x"
      L15_2 = L3_1.settings
      L15_2 = L15_2.daily_gift_bonus
      L15_2 = L15_2[L5_2]
      L14_2 = L14_2 .. L15_2
      L11_2.caption = L14_2
    end
  end
  L14_2 = L19_1
  L15_2 = L6_2
  L16_2 = L12_2
  L14_2, L15_2 = L14_2(L15_2, L16_2)
  L16_2 = nil
  L17_2 = A0_2._chest_ready
  if L17_2 then
    L17_2 = L0_1.format
    L18_2 = {}
    L19_2 = TRSTR
    L19_2 = L19_2["daily_gift.progress.taken"]
    L18_2.bonus = L13_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L16_2 = L17_2
  else
    L17_2 = L0_1.format
    L18_2 = {}
    L19_2 = TRSTR
    L19_2 = L19_2["daily_gift.progress.text_new"]
    L20_2 = math
    L20_2 = L20_2.max
    L21_2 = L4_2 - L2_2
    L22_2 = 0
    L20_2 = L20_2(L21_2, L22_2)
    L18_2.value = L20_2
    L18_2.bonus = L13_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L16_2 = L17_2
  end
  L10_2.caption = L16_2
  L18_2 = L7_2
  L17_2 = L7_2.findWidget
  L19_2 = "day_lbl_start"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L0_1.format
  L19_2 = {}
  L20_2 = TRSTR
  L20_2 = L20_2["daily_gift.day_format"]
  L19_2.day = L14_2
  L19_2[1] = L20_2
  L18_2 = L18_2(L19_2)
  L17_2.caption = L18_2
  L19_2 = L7_2
  L18_2 = L7_2.findWidget
  L20_2 = "day_lbl_end"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L0_1.format
  L20_2 = {}
  L21_2 = TRSTR
  L21_2 = L21_2["daily_gift.day_format"]
  L20_2.day = L15_2
  L20_2[1] = L21_2
  L19_2 = L19_2(L20_2)
  L18_2.caption = L19_2
  L20_2 = L7_2
  L19_2 = L7_2.findWidget
  L21_2 = "progress_container"
  L19_2 = L19_2(L20_2, L21_2)
  L21_2 = L19_2
  L20_2 = L19_2.destroyAllChilds
  L20_2(L21_2)
  L21_2 = L7_2
  L20_2 = L7_2.findWidget
  L22_2 = "chest_container"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = A0_2._chest_anim
  if not L21_2 then
    L21_2 = L14_1
    L21_2 = L21_2()
    L23_2 = L21_2
    L22_2 = L21_2.load
    L24_2 = {}
    L25_2 = L3_1.settings
    L25_2 = L25_2.daily_gift_chest
    L24_2.type = L25_2
    L24_2.widget = L20_2
    L24_2.shadow = true
    L25_2 = {}
    L26_2 = L20_2.width
    L26_2 = L26_2 / 2
    L27_2 = L20_2.height
    L27_2 = L27_2 / 2
    L25_2[1] = L26_2
    L25_2[2] = L27_2
    L24_2.pos = L25_2
    L24_2.scale = 0.4
    L22_2(L23_2, L24_2)
    A0_2._chest_anim = L21_2
  end
  L21_2 = math
  L21_2 = L21_2.floor
  L22_2 = L19_2.width
  L22_2 = L22_2 / L4_2
  L21_2 = L21_2(L22_2)
  L22_2 = 1
  L23_2 = L4_2
  L24_2 = 1
  for L25_2 = L22_2, L23_2, L24_2 do
    L27_2 = L19_2
    L26_2 = L19_2.createWidget
    L28_2 = "ProgressBar"
    L29_2 = "nx_common_progress"
    L30_2 = MyGUI
    L30_2 = L30_2.IntCoord
    L31_2 = L21_2 - 1
    L32_2 = L25_2 - 1
    L31_2 = L31_2 * L32_2
    L32_2 = 0
    L33_2 = L21_2
    L34_2 = 14
    L30_2 = L30_2(L31_2, L32_2, L33_2, L34_2)
    L31_2 = MyGUI
    L31_2 = L31_2.Align
    L31_2 = L31_2()
    L32_2 = "progress_el_"
    L33_2 = L25_2
    L32_2 = L32_2 .. L33_2
    L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
    L26_2.progressRange = 100
    L26_2.progressPosition = 0
    L28_2 = L26_2
    L27_2 = L26_2.setProperty
    L29_2 = "Colour"
    L30_2 = "#e49313"
    L27_2(L28_2, L29_2, L30_2)
    L26_2.inheritsPick = true
  end
  L22_2 = nil
  L23_2 = nil
  L24_2 = nil
  if L12_2 then
    L24_2 = false
  elseif L2_2 < L3_2 then
    L22_2 = L3_2
    L23_2 = L2_2
    L24_2 = true
  elseif L2_2 > L3_2 then
    L22_2 = L3_2
    L23_2 = L2_2
    L24_2 = true
  end
  if not L24_2 then
    L25_2 = L4_2 or L25_2
    if not L12_2 or not L4_2 then
      L25_2 = L2_2
    end
    L26_2 = 1
    L27_2 = L25_2
    L28_2 = 1
    for L29_2 = L26_2, L27_2, L28_2 do
      L31_2 = L19_2
      L30_2 = L19_2.findWidget
      L32_2 = "progress_el_"
      L33_2 = L29_2
      L32_2 = L32_2 .. L33_2
      L30_2 = L30_2(L31_2, L32_2)
      L30_2.progressPosition = 100
    end
    L27_2 = A0_2
    L26_2 = A0_2.update_chest_block
    L26_2(L27_2)
  else
    L25_2 = L22_2
    L26_2 = 1
    L27_2 = L25_2
    L28_2 = 1
    for L29_2 = L26_2, L27_2, L28_2 do
      L31_2 = L19_2
      L30_2 = L19_2.findWidget
      L32_2 = "progress_el_"
      L33_2 = L29_2
      L32_2 = L32_2 .. L33_2
      L30_2 = L30_2(L31_2, L32_2)
      L30_2.progressPosition = 100
    end
    A0_2._stop_animation = false
    L26_2 = A0_2.window
    L27_2 = L26_2
    L26_2 = L26_2.start_thread
    
    function L28_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      A0_2._progress_animated = true
      L8_2.visible = false
      L9_2.visible = true
      L0_3 = A0_2._chest_anim
      L1_3 = L0_3
      L0_3 = L0_3.play
      L2_3 = "static"
      L0_3(L1_3, L2_3)
      L0_3 = math
      L0_3 = L0_3.abs
      L1_3 = L22_2
      L2_3 = L23_2
      L1_3 = L1_3 - L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = 400
      if L0_3 <= 2 then
        L1_3 = 200
      end
      L2_3 = L22_2
      L3_3 = L23_2
      L2_3 = L2_3 < L3_3
      if L2_3 then
        L3_3 = L22_2
        L3_3 = L3_3 + 1
        L4_3 = L23_2
        L5_3 = 1
        for L6_3 = L3_3, L4_3, L5_3 do
          L7_3 = L19_2
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = "progress_el_"
          L10_3 = L6_3
          L9_3 = L9_3 .. L10_3
          L7_3 = L7_3(L8_3, L9_3)
          if L7_3 then
            L8_3 = L7_3.progressPosition
            L9_3 = A0_2._stop_animation
            if L9_3 then
              L8_3 = 100
              L7_3.progressPosition = L8_3
            end
            while L8_3 < 100 do
              L9_3 = coroutine
              L9_3 = L9_3.yield
              L9_3 = L9_3()
              L10_3 = A0_2._stop_animation
              if L10_3 then
                L10_3 = 100
                if L10_3 then
                  goto lbl_58
                  L8_3 = L10_3 or L8_3
                end
              end
              L10_3 = L1_3 * L9_3
              L8_3 = L8_3 + L10_3
              ::lbl_58::
              L10_3 = math
              L10_3 = L10_3.min
              L11_3 = L8_3
              L12_3 = 100
              L10_3 = L10_3(L11_3, L12_3)
              L7_3.progressPosition = L10_3
            end
          end
        end
      else
        L3_3 = L22_2
        L4_3 = L23_2
        L4_3 = L4_3 + 1
        L5_3 = -1
        for L6_3 = L3_3, L4_3, L5_3 do
          L7_3 = L19_2
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = "progress_el_"
          L10_3 = L6_3
          L9_3 = L9_3 .. L10_3
          L7_3 = L7_3(L8_3, L9_3)
          if L7_3 then
            L8_3 = L7_3.progressPosition
            L9_3 = A0_2._stop_animation
            if L9_3 then
              L8_3 = 0
              L7_3.progressPosition = L8_3
            end
            while 0 < L8_3 do
              L9_3 = coroutine
              L9_3 = L9_3.yield
              L9_3 = L9_3()
              L10_3 = A0_2._stop_animation
              if L10_3 then
                L10_3 = 0
                if L10_3 then
                  goto lbl_99
                  L8_3 = L10_3 or L8_3
                end
              end
              L10_3 = L1_3 * L9_3
              L8_3 = L8_3 - L10_3
              ::lbl_99::
              L10_3 = math
              L10_3 = L10_3.max
              L11_3 = L8_3
              L12_3 = 0
              L10_3 = L10_3(L11_3, L12_3)
              L7_3.progressPosition = L10_3
            end
          end
        end
      end
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_chest_block
      L3_3(L4_3)
      A0_2._progress_animated = nil
    end
    
    L26_2(L27_2, L28_2)
  end
  L26_2 = L1_2
  L25_2 = L1_2.set_user_profile_data
  L27_2 = "last_daily_gift_show"
  L28_2 = L2_2
  L25_2(L26_2, L27_2, L28_2)
end

L16_1.setup_chest_block = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_block_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "chest_block_r"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "chest_block_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tick"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._chest_ready
  L2_2.visible = L5_2
  L5_2 = A0_2._chest_ready
  L5_2 = not L5_2
  L3_2.visible = L5_2
  L4_2.visible = false
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.daily_gift_is_taken
  L7_2 = L1_1.instance
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._chest_ready
  if L6_2 then
    L7_2 = L1_2
    L6_2 = L1_2.setProperty
    L8_2 = "PressedScale"
    L9_2 = 0.95
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2._chest_anim
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "chest_ready"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
  elseif L5_2 then
    L6_2 = A0_2._chest_anim
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "disable"
    L6_2(L7_2, L8_2)
    L4_2.visible = true
    L7_2 = L1_2
    L6_2 = L1_2.setProperty
    L8_2 = "PressedScale"
    L9_2 = 1
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2._chest_anim
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "static"
    L6_2(L7_2, L8_2)
    L7_2 = L1_2
    L6_2 = L1_2.setProperty
    L8_2 = "PressedScale"
    L9_2 = 1
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2._chest_event_handler
  if not L6_2 then
    A0_2._chest_event_handler = true
    L7_2 = L1_2
    L6_2 = L1_2.eventMouseButtonClick
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_chest_block_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L16_1.update_chest_block = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2._progress_animated
  if L2_2 then
    return
  end
  L2_2 = L1_1.instance
  L3_2 = A0_2._chest_ready
  if not L3_2 then
    L3_2 = A0_2.item_popup
    if not L3_2 then
      L3_2 = L7_1
      L4_2 = MyGUI
      L4_2 = L4_2.LayoutManager
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2()
      L5_2 = L4_2
      L4_2 = L4_2.loadLayout
      L6_2 = "ui/common/notification_popup.layout"
      L7_2 = ""
      L8_2 = A0_2.window
      L8_2 = L8_2.root
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = L4_2[1]
      L5_2 = {}
      L5_2.resizable = true
      L3_2 = L3_2(L4_2, L5_2)
      A0_2.item_popup = L3_2
    end
    L3_2 = L2_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.daily_gift_is_taken
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.stats
    L4_2 = L4_2.daily_gift_progress
    L5_2 = L3_1.settings
    L5_2 = L5_2.daily_gift_progress
    L6_2 = math
    L6_2 = L6_2.max
    L7_2 = L5_2 - L4_2
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_dayly_gift_bonus
    L7_2 = L7_2(L8_2)
    L8_2 = ""
    L9_2 = L3_1.settings
    L9_2 = L9_2.daily_gift_bonus
    L9_2 = L9_2[L7_2]
    if 1 < L9_2 then
      L9_2 = "#0fe7ffx"
      L10_2 = L3_1.settings
      L10_2 = L10_2.daily_gift_bonus
      L10_2 = L10_2[L7_2]
      L11_2 = "#ffffff"
      L8_2 = L9_2 .. L10_2 .. L11_2
    end
    if L3_2 then
      L9_2 = TRSTR
      L9_2 = L9_2["season_battle.reward_taken"]
      if L9_2 then
        goto lbl_74
      end
    end
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["daily_gift.progress.wait_text_new"]
    L10_2.value = L6_2
    L10_2.bonus = L8_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    ::lbl_74::
    L10_2 = A0_2.item_popup
    L11_2 = L10_2
    L10_2 = L10_2.show_on_widget
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
    return
  end
  L3_2 = L5_1.take_daily_gift_chest
  L4_2 = {}
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.get_user_profile_data
    L7_2 = "last_daily_gift_show"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = {}
    L7_2 = "daily_gift"
    L6_2.k1 = L5_2
    L8_2 = L3_1.settings
    L8_2 = L8_2.daily_gift_chest
    L6_2.k2 = L8_2
    L8_2 = L3_2.bonus_counter
    L6_2.k3 = L8_2
    L6_2[1] = L7_2
    L7_2 = L2_1.stat_rewards
    L8_2 = L3_2.rewards
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.window
    L7_2 = L7_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "chest_block_btn"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "chest_container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = {}
    L10_2 = L8_2.absolutePosition
    L10_2 = L10_2.left
    L11_2 = L8_2.width
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = L8_2.absolutePosition
    L11_2 = L11_2.top
    L12_2 = L8_2.height
    L12_2 = L12_2 / 2
    L11_2 = L11_2 + L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = require
    L11_2 = "window.offers_shop.multy_chest_opening_modal"
    L10_2 = L10_2(L11_2)
    L11_2 = {}
    L11_2.scale = 0.3
    L11_2.chest_pos = L9_2
    L12_2 = L3_1.settings
    L12_2 = L12_2.daily_gift_chest
    L11_2.type = L12_2
    L12_2 = L2_2.model
    L12_2 = L12_2.user
    L12_2 = L12_2.pvp_arena
    L13_2 = L12_2
    L12_2 = L12_2.get_current_league
    L15_2 = L2_2
    L14_2 = L2_2.server_time
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L11_2.league = L12_2
    L12_2 = {}
    L13_2 = 1
    L14_2 = L3_2.chests
    L14_2 = #L14_2
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L12_2
      L19_2 = L11_2
      L17_2(L18_2, L19_2)
    end
    L13_2 = L10_2
    L14_2 = L12_2
    L15_2 = L3_2.chests
    L16_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L15_2 = L13_2
    L14_2 = L13_2.show
    L14_2(L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.setup_chest_block
    L14_2(L15_2)
  end
end

L16_1.on_chest_block_click = L20_1
return L16_1
