local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_info_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_pass_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window.layout"
  A0_2._time = 0
  A0_2._action_end_time = 0
  A0_2._lock_close = false
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_action_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._action_end_time
  if L2_2 then
    L2_2 = A0_2._time
    if L2_2 <= 0 then
      A0_2._time = 1
      L2_2 = L3_1.instance
      L4_2 = L2_2
      L3_2 = L2_2.server_time
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._action_end_time
      L4_2 = L4_2 - L3_2
      if L4_2 < 0 then
        L4_2 = A0_2._lock_close
        if not L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.close
          L4_2(L5_2)
        end
      end
    end
  end
end

L10_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.advance_pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffea70"
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L10_1.fill_data = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "pass_icon"
    L7_2 = L7_2(L8_2, L9_2)
    if L5_2 and L6_2 then
      L6_2.image = L4_2
    else
      L7_2.image = L4_2
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_pass_rewards
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "rewards_text"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "chest_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ""
  L10_2 = nil
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L6_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.amount
    if L17_2 then
      L17_2 = L9_2
      L18_2 = A3_2
      L19_2 = "  +"
      L20_2 = L8_1.int_to_string
      L21_2 = L16_2.amount
      L20_2 = L20_2(L21_2)
      L9_2 = L17_2 .. L18_2 .. L19_2 .. L20_2
    end
    L17_2 = L16_2.type
    L18_2 = L4_1.extra_reward_type
    L18_2 = L18_2.none
    if L17_2 == L18_2 then
      L17_2 = L16_2.chest
      if L17_2 ~= "" then
        L17_2 = images
        L17_2 = L17_2.icons
        L18_2 = "icon_chest_"
        L19_2 = L16_2.chest
        L18_2 = L18_2 .. L19_2
        L10_2 = L17_2[L18_2]
    end
    else
      L17_2 = L16_2.type
      L18_2 = L4_1.extra_reward_type
      L18_2 = L18_2.none
      if L17_2 == L18_2 then
        L17_2 = L16_2.tag
        if L17_2 == "perk" then
          L17_2 = TRSTR
          L9_2 = L17_2["guild_bp.pass.descr_3"]
      end
      else
        L17_2 = L9_2
        L18_2 = "#ffffff"
        L20_2 = A0_2
        L19_2 = A0_2.get_reward_icon
        L21_2 = L16_2.type
        L19_2 = L19_2(L20_2, L21_2)
        L9_2 = L17_2 .. L18_2 .. L19_2
        L17_2 = A0_2.clickable_pass_rewards
        if L17_2 then
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L11_2
          L19_2 = {}
          L20_2 = L16_2.id
          L19_2.id = L20_2
          L20_2 = L16_2.type
          L19_2.type = L20_2
          L20_2 = L16_2.type
          L19_2.reward_type = L20_2
          L20_2 = L4_1.extra_reward_type
          L20_2 = L20_2._tostring
          L21_2 = L16_2.type
          L20_2 = L20_2[L21_2]
          L19_2.string_type = L20_2
          L20_2 = L16_2.amount
          L19_2.amount = L20_2
          L20_2 = L16_2.tag
          if not L20_2 then
            L20_2 = ""
          end
          L19_2.tag = L20_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
  L7_2.caption = L9_2
  L12_2 = A0_2.clickable_pass_rewards
  if L12_2 then
    L13_2 = A0_2
    L12_2 = A0_2.setup_rewards_text_click
    L14_2 = L7_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if L10_2 then
    L8_2.image = L10_2
    L8_2.visible = true
    L12_2 = L7_2.textSize
    L12_2 = L12_2.width
    L12_2 = L12_2 + 2
    L13_2 = L7_2.width
    if L12_2 < L13_2 then
      L13_2 = {}
      L14_2 = L12_2
      L15_2 = L7_2.height
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L7_2.size = L13_2
    end
    L13_2 = {}
    L14_2 = 101 - L12_2
    L14_2 = L14_2 / 2
    L15_2 = L7_2.top
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L7_2.position = L13_2
    L13_2 = {}
    L14_2 = L7_2.right
    L15_2 = L8_2.top
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L8_2.position = L13_2
  else
    L8_2.visible = false
  end
  L13_2 = A0_2
  L12_2 = A0_2.setup_buy_button
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
end

L10_1.fill_pass = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A1_2.needMouse = true
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseButtonReleased
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L4_3 = A2_2
    L4_3 = #L4_3
    if L4_3 ~= 0 then
      L5_3 = A0_2.reward_popup
      if L5_3 then
        goto lbl_9
      end
    end
    do return end
    ::lbl_9::
    L5_3 = A0_3.width
    L5_3 = L5_3 / L4_3
    L6_3 = math
    L6_3 = L6_3.floor
    L7_3 = A0_3.absolutePosition
    L7_3 = L7_3.left
    L7_3 = A1_3 - L7_3
    L7_3 = L7_3 / L5_3
    L6_3 = L6_3(L7_3)
    L6_3 = L6_3 + 1
    L7_3 = math
    L7_3 = L7_3.max
    L8_3 = 1
    L9_3 = math
    L9_3 = L9_3.min
    L10_3 = L6_3
    L11_3 = L4_3
    L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L9_3(L10_3, L11_3)
    L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
    L6_3 = L7_3
    L7_3 = A2_2[L6_3]
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.get_pass_reward_info
    L10_3 = L7_3
    L8_3 = L8_3(L9_3, L10_3)
    if L8_3 then
      L9_3 = L8_3.title
      if L9_3 then
        L9_3 = A0_2.reward_popup
        L10_3 = L9_3
        L9_3 = L9_3.update_info
        L11_3 = L8_3
        L9_3(L10_3, L11_3)
        L9_3 = A0_3.absolutePosition
        L9_3 = L9_3.left
        L10_3 = L6_3 - 1
        L10_3 = L5_3 * L10_3
        L9_3 = L9_3 + L10_3
        L10_3 = MyGUI
        L10_3 = L10_3.IntRect
        L11_3 = L9_3
        L12_3 = A0_3.absolutePosition
        L12_3 = L12_3.top
        L13_3 = L9_3 + L5_3
        L14_3 = A0_3.absolutePosition
        L14_3 = L14_3.top
        L15_3 = A0_3.height
        L14_3 = L14_3 + L15_3
        L10_3 = L10_3(L11_3, L12_3, L13_3, L14_3)
        L11_3 = A0_2.reward_popup
        L11_3 = L11_3.root
        L12_3 = L11_3
        L11_3 = L11_3.get_baloon_pos
        L13_3 = L10_3
        L11_3 = L11_3(L12_3, L13_3)
        L12_3 = A0_2.reward_popup
        L12_3 = L12_3.root
        L13_3 = L12_3
        L12_3 = L12_3.show
        L14_3 = L11_3
        L12_3(L13_3, L14_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L10_1.setup_rewards_text_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.get_reward_info
  L3_2 = A1_2
  return L2_2(L3_2)
end

L10_1.get_pass_reward_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = L5_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.gems
  if L4_2 then
    L4_2 = L3_2.gems
    if 0 < L4_2 then
      L4_2 = L3_1.instance
      L5_2 = L4_2
      L4_2 = L4_2.server_time
      L4_2 = L4_2(L5_2)
      L5_2 = L3_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.donate
      L5_2 = L5_2[A1_2]
      L6_2 = L5_2
      L5_2 = L5_2.gems_all
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L8_2 = {}
      L9_2 = L4_1.extra_reward_type
      L9_2 = L9_2.gems
      L8_2.type = L9_2
      L8_2.amount = L5_2
      L8_2.priority = 1
      L6_2(L7_2, L8_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.pass_rewards
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.rewards
    if L5_2 then
      L5_2 = ipairs
      L6_2 = L4_2.rewards
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = 2
        L11_2 = L9_2.type
        L12_2 = L4_1.extra_reward_type
        L12_2 = L12_2.none
        if L11_2 == L12_2 then
          L11_2 = L9_2.chest
          if L11_2 ~= "" then
            L10_2 = 4
        end
        else
          L11_2 = L9_2.type
          L12_2 = L4_1.extra_reward_type
          L12_2 = L12_2.item
          if L11_2 == L12_2 then
            L10_2 = 3
          end
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = {}
        L14_2 = L9_2.type
        L13_2.type = L14_2
        L14_2 = L9_2.id
        L13_2.id = L14_2
        L14_2 = L9_2.tag
        L13_2.tag = L14_2
        L14_2 = L9_2.amount
        L13_2.amount = L14_2
        L14_2 = L9_2.chest
        L13_2.chest = L14_2
        L13_2.priority = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L2_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    if L2_3 == L3_3 then
      L2_3 = A0_3.type
      L3_3 = A1_3.type
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  return L2_2
end

L10_1.get_pass_rewards = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = TRSTR
  L3_2 = "icon_"
  L4_2 = L4_1.extra_reward_type
  L4_2 = L4_2._tostring
  L4_2 = L4_2[A1_2]
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.get_reward_icon = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L10_1.is_buy_available = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.set_action_time = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.advance_pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.pass_rewards = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.pass_icon = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      A0_2._lock_close = true
      L0_3 = L5_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A2_2
      L0_3 = L0_3[L1_3]
      L1_3 = L7_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A1_2
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        A0_2.accepted = true
      end
      A0_2._lock_close = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
end

L10_1.buy_pass = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.resources_for_drop
  if not L7_2 then
    L7_2 = {}
    L8_2 = "gems"
    L9_2 = "fortune_coins"
    L10_2 = "tournament_tickets"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A2_2
      L13_2 = A2_2.get_locker
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = {}
        L14_2.locker = L13_2
        L15_2 = L6_1.absolute_center
        L16_2 = L6_2
        L15_2 = L15_2(L16_2)
        L14_2.start_pos = L15_2
        L16_2 = L13_2
        L15_2 = L13_2.get_diff
        L15_2 = L15_2(L16_2)
        L14_2.count = L15_2
        L15_2 = A0_2.scene
        L16_2 = L15_2
        L15_2 = L15_2.drop_resource
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
        L16_2 = A2_2
        L15_2 = A2_2.remove_locker
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  if A5_2 then
    L8_2 = A5_2.chests
    if L8_2 then
      L8_2 = L3_1.instance
      L8_2 = L8_2.checkers_queue
      L9_2 = L8_2
      L8_2 = L8_2.lock
      L8_2(L9_2)
      L8_2 = {}
      L9_2 = {}
      L10_2 = {}
      L11_2 = L6_2.absolutePosition
      L11_2 = L11_2.left
      L12_2 = L6_2.absolutePosition
      L12_2 = L12_2.top
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L11_2 = ipairs
      L12_2 = A5_2.chests
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.rewards
        L17_2 = {}
        L17_2.scale = 0.18
        L17_2.chest_pos = L10_2
        L18_2 = L15_2.type
        L17_2.type = L18_2
        L18_2 = L15_2.level
        L17_2.league = L18_2
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L8_2
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L9_2
        L20_2 = L16_2
        L18_2(L19_2, L20_2)
      end
      L12_2 = A0_2
      L11_2 = A0_2.multi_animate_open
      L13_2 = L9_2
      L14_2 = A2_2
      L15_2 = L8_2
      L11_2(L12_2, L13_2, L14_2, L15_2)
      L11_2 = L3_1.instance
      L11_2 = L11_2.checkers_queue
      L12_2 = L11_2
      L11_2 = L11_2.unlock
      L11_2(L12_2)
    end
    L8_2 = A5_2.cards
    if L8_2 then
      L8_2 = require
      L9_2 = "window.collection.card_opening_modal"
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L10_2 = A5_2.cards
      L11_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.show
      L10_2(L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.wait_close
      L10_2(L11_2)
    end
    L8_2 = A5_2.chips
    if L8_2 then
      L8_2 = require
      L9_2 = "window.cyber.chip_opening_modal"
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L10_2 = A5_2.chips
      L11_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.show
      L10_2(L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.wait_close
      L10_2(L11_2)
    end
    L8_2 = A5_2.season_battle_progress
    if L8_2 then
      L8_2 = {}
      L8_2.origin = A1_2
      L9_2 = A5_2.season_battle_progress
      L8_2.progress = L9_2
      A0_2.drop_progress = L8_2
    end
    L8_2 = A5_2.drop_rune_rnd
    if L8_2 then
      L8_2 = A5_2.drop_rune_rnd
      L8_2 = L8_2[1]
      if L8_2 then
        L8_2 = require
        L9_2 = "window.rune.random_rune_modal"
        L8_2 = L8_2(L9_2)
        L9_2 = L8_2
        L10_2 = A5_2.drop_rune_rnd
        L11_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2)
        L11_2 = L9_2
        L10_2 = L9_2.show
        L10_2(L11_2)
        L11_2 = L9_2
        L10_2 = L9_2.wait_close
        L10_2(L11_2)
      end
    end
  end
  L9_2 = A2_2
  L8_2 = A2_2.free
  L8_2(L9_2)
end

L10_1.drop_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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

L10_1.multi_animate_open = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_close_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L5_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "vip_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L8_1.int_to_string
  L10_2 = L3_2.vip_points
  L9_2 = L9_2(L10_2)
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = L2_1
  L6_2 = L5_2
  L5_2 = L5_2.get_localized_price
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.caption = L5_2
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
end

L10_1.setup_buy_button = L11_1
return L10_1
