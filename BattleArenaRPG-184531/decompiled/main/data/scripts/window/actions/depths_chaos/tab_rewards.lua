local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.tab_page_base"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.depths_chaos.quest_pass_panel"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "window.actions.military_missions.tab_rewards"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.pass_info_block
  if not L1_2 then
    L1_2 = L10_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.pass_info_block = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "area"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.scrollBegin
    
    function L3_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2._animate_scroll_thread
      if L0_3 then
        L0_3 = A0_2.window
        L0_3 = L0_3.thread
        L1_3 = L0_3
        L0_3 = L0_3.RemoveThread
        L2_3 = A0_2._animate_scroll_thread
        L0_3(L1_3, L2_3)
        A0_2._animate_scroll_thread = nil
      end
    end
    
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2.reward_popup
  if not L1_2 then
    L1_2 = L8_1
    L2_2 = A0_2.root
    L3_2 = "depths_chaos_quests_trophy_road"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.reward_popup = L1_2
  end
  L1_2 = A0_2._containers
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_rewards
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.fill_data
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.draw_rewards
    L1_2(L2_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "first_point_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_current
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.setup_container
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pass_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L5_2 = L5_2 - 4
  L6_2 = L3_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "stars"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "star_count"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 13
  L8_2 = 34
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L5_2 = L6_1.create_image_widget
  L6_2 = L4_2
  L7_2 = {}
  L7_2.w = 16
  L7_2.h = 16
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = 17
  L8_2 = 9
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
end

L12_1.setup_container = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.update_container
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._rewards
  L3_2 = L3_2.free
  L3_2 = L3_2[A2_2]
  L4_2 = A0_2._rewards
  L4_2 = L4_2.donate
  L4_2 = L4_2[A2_2]
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "pass_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.pass_info_block
  L7_2 = L6_2
  L6_2 = L6_2.get_pass_icon
  L8_2 = tonumber
  L9_2 = L4_2.pass_level
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "stars"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "star_count"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.is_trophy_reward_taken
  L12_2 = L4_2.id
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L7_2
  L11_2 = L7_2.is_trophy_reward_taken
  L13_2 = L3_2.id
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2 or L12_2
  if not L10_2 then
    L12_2 = L11_2
  end
  L14_2 = L8_2
  L13_2 = L8_2.findWidget
  L15_2 = "icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = not L12_2
  L13_2.visible = L14_2
  if not L12_2 then
    L13_2 = L11_1.int_to_string
    L14_2 = L3_2.progress_target
    L13_2 = L13_2(L14_2)
    L9_2.caption = L13_2
  end
end

L12_1.update_container = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L1_2.free = L2_2
  L2_2 = {}
  L1_2.donate = L2_2
  A0_2._rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_trophy_rewards
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  if L3_2 then
    L5_2 = L3_2.by_id_sorted
    if L5_2 then
      goto lbl_22
    end
  end
  L5_2 = {}
  ::lbl_22::
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L8_2.pass_level
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._rewards
      L10_2 = L10_2.donate
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._rewards
      L10_2 = L10_2.free
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L12_1.fill_data = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "taken"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = A3_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "take_button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_trophy_reward_available
  L10_2 = A2_2.id
  L11_2 = L6_2
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L10_2 = not A3_2
    L5_2.visible = L10_2
    L11_2 = L5_2
    L10_2 = L5_2.changeWidgetSkin
    L12_2 = "nx_common_green_button"
    L10_2(L11_2, L12_2)
    L10_2 = TRSTR
    L10_2 = L10_2["month_bonus_chest.get"]
    L5_2.caption = L10_2
  elseif L9_2 == "need pass" then
    L11_2 = L7_2
    L10_2 = L7_2.get_pass_to_buy
    L12_2 = L6_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = tonumber
      L12_2 = A2_2.pass_level
      L11_2 = L11_2(L12_2)
      L12_2 = L10_2.donate_id
      if L11_2 == L12_2 then
        L5_2.visible = true
        L12_2 = L5_2
        L11_2 = L5_2.changeWidgetSkin
        L13_2 = "nx_common_gold_button"
        L11_2(L12_2, L13_2)
        L11_2 = TRSTR
        L11_2 = L11_2["season_battle.button.unlock"]
        L5_2.caption = L11_2
    end
    else
      L5_2.visible = false
    end
  else
    L5_2.visible = false
  end
  L10_2 = L6_1.prepear_reward_data
  L11_2 = A2_2
  L10_2 = L10_2(L11_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "reward"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L6_1.fill_event_reward
  L13_2 = L11_2
  L14_2 = L10_2
  L15_2 = {}
  L15_2.is_small = true
  L15_2.disabled = A3_2
  L15_2.hide_tick = true
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
  L11_2.inheritsPick = true
  L12_2.inheritsPick = true
  L13_2.inheritsPick = true
end

L12_1.update_reward = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.pass_info_block
  L4_2 = L3_2
  L3_2 = L3_2.get_offset
  L3_2 = L3_2(L4_2)
  L3_2 = 52 + L3_2
  L4_2 = 80
  L5_2 = A0_2._rewards
  L5_2 = L5_2.free
  L5_2 = #L5_2
  L5_2 = L5_2 * L4_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L3_2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.position = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L5_2
  L8_2 = 216
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L1_2.width
  L9_2 = L3_2 + L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L1_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.canvasSize = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A0_2.pass_info_block
  L9_2 = L8_2
  L8_2 = L8_2.get_offset
  L8_2 = L8_2(L9_2)
  L8_2 = L5_2 + L8_2
  L9_2 = L6_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L7_2 = L7_2.get_current_progress
  L7_2 = L7_2(L8_2)
  L8_2 = nil
  L9_2 = nil
  L10_2 = 70
  L11_2 = ipairs
  L12_2 = A0_2._rewards
  L12_2 = L12_2.free
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.progress_target
    if L7_2 <= L16_2 then
      L16_2 = L14_2 - 1
      L8_2 = L16_2 * L4_2
      if L9_2 then
        L16_2 = L15_2.progress_target
        L17_2 = L9_2.progress_target
        L16_2 = L16_2 - L17_2
        L17_2 = L9_2.progress_target
        L17_2 = L7_2 - L17_2
        L18_2 = L17_2 * L4_2
        L19_2 = math
        L19_2 = L19_2.max
        L20_2 = 1
        L21_2 = L16_2
        L19_2 = L19_2(L20_2, L21_2)
        L18_2 = L18_2 / L19_2
        L19_2 = L15_2.progress_target
        if L19_2 == L7_2 then
          L8_2 = L8_2 + L4_2
        else
          L8_2 = L8_2 + L18_2
        end
        L8_2 = L8_2 - 10
        break
      end
      L16_2 = L10_2 * L7_2
      L17_2 = math
      L17_2 = L17_2.max
      L18_2 = 1
      L19_2 = L15_2.progress_target
      L17_2 = L17_2(L18_2, L19_2)
      L16_2 = L16_2 / L17_2
      L8_2 = L8_2 + L16_2
      break
    end
    L9_2 = L15_2
  end
  if not L8_2 then
    L8_2 = L5_2
  end
  if 0 < L8_2 then
    L11_2 = A0_2.pass_info_block
    L12_2 = L11_2
    L11_2 = L11_2.get_offset
    L11_2 = L11_2(L12_2)
    L8_2 = L8_2 + L11_2
  end
  L12_2 = L6_2
  L11_2 = L6_2.findWidget
  L13_2 = "track"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = L8_2
  L13_2 = L13_2(L14_2)
  L14_2 = L6_2.height
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.size = L12_2
end

L12_1.setup_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L12_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L12_1.on_buy_pass = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.has_avail_trophy_reward
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L12_1.get_need_notification = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos_quests.scores_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_first_point_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.window
  L3_2 = L3_2._lock_close
  if L3_2 then
    return
  end
  L3_2 = L1_1.instance
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.is_trophy_reward_available
  L8_2 = A2_2.id
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = L3_1.event_take_trophy_reward
    L7_2 = {}
    L7_2.road = "depths_chaos_quests_trophy_road"
    L8_2 = A2_2.id
    L7_2.reward_id = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L3_2
    L7_2 = L3_2.execute_drop
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      goto lbl_180
    end
    L8_2 = tonumber
    L9_2 = A2_2.pass_level
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = "depths_chaos_quest_road"
    L11_2 = A2_2.id
    L9_2.k1 = L11_2
    if L8_2 then
      L11_2 = A0_2.pass_info_block
      L12_2 = L11_2
      L11_2 = L11_2.get_pass_index
      L13_2 = L8_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        goto lbl_44
      end
    end
    L11_2 = "free"
    ::lbl_44::
    L9_2.k2 = L11_2
    L9_2[1] = L10_2
    L10_2 = L2_1.stat_rewards
    L11_2 = L6_2.rewards
    if not L11_2 then
      L11_2 = {}
    end
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L6_2.chests
    if L10_2 then
      L10_2 = L6_2.chests
      L10_2 = L10_2[1]
      if L10_2 then
        L10_2 = A0_2.window
        L11_2 = L10_2
        L10_2 = L10_2.show_chest_open
        L12_2 = A1_2
        L13_2 = L7_2
        L14_2 = L6_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    else
      L10_2 = A2_2.reward_type
      L11_2 = L4_1.extra_reward_type
      L11_2 = L11_2.rune_rnd
      if L10_2 == L11_2 then
        L10_2 = L6_2.drop_rune_rnd
        if L10_2 then
          L10_2 = L6_2.drop_rune_rnd
          L10_2 = #L10_2
          if 0 < L10_2 then
            L10_2 = require
            L11_2 = "window.rune.random_rune_modal"
            L10_2 = L10_2(L11_2)
            L11_2 = L10_2
            L12_2 = L6_2.drop_rune_rnd
            L13_2 = L7_2
            L11_2 = L11_2(L12_2, L13_2)
            L12_2 = L11_2
            L11_2 = L11_2.show
            L11_2(L12_2)
        end
      end
      else
        L10_2 = A2_2.reward_type
        L11_2 = L4_1.extra_reward_type
        L11_2 = L11_2.titans_rune_rnd
        if L10_2 == L11_2 then
          L10_2 = L6_2.drop_rune_rnd
          if L10_2 then
            L10_2 = L6_2.drop_rune_rnd
            L10_2 = #L10_2
            if 0 < L10_2 then
              L10_2 = require
              L11_2 = "window.titans.rune.random_rune_modal"
              L10_2 = L10_2(L11_2)
              L11_2 = L10_2
              L12_2 = L6_2.drop_rune_rnd
              L13_2 = L7_2
              L11_2 = L11_2(L12_2, L13_2)
              L12_2 = L11_2
              L11_2 = L11_2.show
              L11_2(L12_2)
          end
        end
        else
          L10_2 = A2_2.reward_type
          L11_2 = L4_1.extra_reward_type
          L11_2 = L11_2.titan_fragment_rnd
          if L10_2 == L11_2 then
            L10_2 = L6_2.drop_titan_fragment_rnd
            if L10_2 then
              L10_2 = {}
              L10_2.scale = 0.3
              L11_2 = L3_2.model
              L11_2 = L11_2.user
              L12_2 = L11_2
              L11_2 = L11_2.get_chest_level
              L13_2 = L3_2
              L11_2 = L11_2(L12_2, L13_2)
              L10_2.league = L11_2
              L10_2.type = "titans_advanced"
              L11_2 = require
              L12_2 = "window.titans.chest_opening_modal"
              L11_2 = L11_2(L12_2)
              L12_2 = L11_2
              L13_2 = L10_2
              L14_2 = {}
              L15_2 = L6_2.drop_titan_fragment_rnd
              L14_2[1] = L15_2
              L15_2 = L7_2
              L12_2 = L12_2(L13_2, L14_2, L15_2)
              L13_2 = L12_2
              L12_2 = L12_2.show
              L12_2(L13_2)
          end
          else
            L10_2 = L5_1.drop_rewards_widget
            L11_2 = A1_2
            L12_2 = L7_2
            L10_2(L11_2, L12_2)
            L11_2 = L7_2
            L10_2 = L7_2.free
            L10_2(L11_2)
          end
        end
      end
    end
    L10_2 = L6_2.force_checker
    if L10_2 then
      L10_2 = A0_2.window
      L10_2 = L10_2.thread
      L11_2 = L10_2
      L10_2 = L10_2.AddThread
      
      function L12_2()
        local L0_3, L1_3, L2_3
        L0_3 = L3_2
        L1_3 = L0_3
        L0_3 = L0_3.force_checker
        L2_3 = L6_2.force_checker
        L0_3(L1_3, L2_3)
      end
      
      L10_2(L11_2, L12_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.update_rewards
    L10_2(L11_2)
    L10_2 = A0_2.window
    L11_2 = L10_2
    L10_2 = L10_2.update_dots
    L10_2(L11_2)
  else
    L6_2 = tonumber
    L7_2 = A2_2.pass_level
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.has_pass
      L8_2 = L5_2
      L9_2 = A2_2.pass_level
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if not L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_pass_modal
        L6_2(L7_2)
    end
    else
      L7_2 = A0_2
      L6_2 = A0_2.on_reward_icon_click
      L8_2 = A1_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  ::lbl_180::
end

L12_1.try_take_item = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to
  L3_2 = 0
  L1_2(L2_2, L3_2)
end

L12_1.show_pass_modal = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2.window
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.RemoveThread
    L4_2 = A0_2._animate_scroll_thread
    L2_2(L3_2, L4_2)
    A0_2._animate_scroll_thread = nil
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.scrollPos
  L4_2 = L3_2.left
  L4_2 = -L4_2
  L5_2 = L3_2.top
  L5_2 = -L5_2
  if L4_2 == A1_2 then
    return
  end
  L6_2 = Sandbox
  L6_2 = L6_2.LuaThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 0
    L1_3 = 0.4
    while L0_3 < L1_3 do
      L2_3 = math
      L2_3 = L2_3.min
      L3_3 = L1_3
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3 = L4_3()
      L4_3 = L0_3 + L4_3
      L2_3 = L2_3(L3_3, L4_3)
      L0_3 = L2_3
      L2_3 = L0_3 / L1_3
      L3_3 = 1 - L2_3
      L3_3 = L3_3 ^ 3
      L3_3 = 1 - L3_3
      L4_3 = L4_2
      L5_3 = A1_2
      L6_3 = L4_2
      L5_3 = L5_3 - L6_3
      L5_3 = L5_3 * L3_3
      L4_3 = L4_3 + L5_3
      L5_3 = MyGUI
      L5_3 = L5_3.IntPoint
      L6_3 = math
      L6_3 = L6_3.floor
      L7_3 = L4_3 + 0.5
      L6_3 = L6_3(L7_3)
      L7_3 = L5_2
      L5_3 = L5_3(L6_3, L7_3)
      L2_2.scrollPos = L5_3
    end
    L2_3 = MyGUI
    L2_3 = L2_3.IntPoint
    L3_3 = A1_2
    L4_3 = L5_2
    L2_3 = L2_3(L3_3, L4_3)
    L2_2.scrollPos = L2_3
    A0_2._animate_scroll_thread = nil
  end
  
  L6_2 = L6_2(L7_2)
  A0_2._animate_scroll_thread = L6_2
  L6_2 = A0_2.window
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = A0_2._animate_scroll_thread
  L6_2(L7_2, L8_2)
end

L12_1.scroll_to = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_hide = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L7_1.get_reward_info
  L4_2 = L6_1.prepear_reward_data
  L5_2 = A2_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 0
  L7_2 = A2_2.progress_target
  L9_2 = L4_2
  L8_2 = L4_2.get_current_progress
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 - L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos_quests.remaining"]
  L7_2.count = L5_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L3_2.status = L6_2
  L6_2 = tonumber
  L7_2 = A2_2.pass_level
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.has_pass
    L8_2 = L1_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = A2_2.pass_level
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if not L6_2 then
      L6_2 = L3_2.status
      L7_2 = "\n"
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["season_reward.need_pass"]
      L11_2 = A0_2.pass_info_block
      L12_2 = L11_2
      L11_2 = L11_2.get_pass_name
      L13_2 = tonumber
      L14_2 = A2_2.pass_level
      L13_2, L14_2 = L13_2(L14_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L9_2.pass = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L6_2 = L6_2 .. L7_2 .. L8_2
      L3_2.status = L6_2
    end
  end
  L6_2 = A0_2.reward_popup
  L7_2 = L6_2
  L6_2 = L6_2.update_info
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.reward_popup
  L6_2 = L6_2.root
  L7_2 = L6_2
  L6_2 = L6_2.show_on_widget
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L12_1.on_reward_icon_click = L13_1
return L12_1
