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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_info_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.bank_panel_base"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.endless_bank_model"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L10_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.update_panel
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "activate"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1.setup_button_click
  L4_2 = L1_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_button_click
    L3_3 = A0_3
    L4_3 = L2_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.endless_bank_rewards
  L3_2 = L3_2.by_action_name
  L3_2 = L3_2.titans_story
  L4_2 = L7_1.prepear_reward_data
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.get_reward_info
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.setup_button_click
  L7_2 = L2_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L2_3 = L1_3
    L1_3 = L1_3.update_info
    L3_3 = L5_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L1_3 = L1_3.root
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "bank_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.instance
  L9_2 = L7_2
  L8_2 = L7_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L7_2.model
  L9_2 = L9_2.actions
  L9_2 = L9_2.titans_story
  L10_2 = L6_1.setup_button_click
  L11_2 = L6_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.has_donate_pass
    L3_3 = L8_2
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L2_3 = A0_2._window
      L3_3 = L2_3
      L2_3 = L2_3.show_pass_modal
      L2_3(L3_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L13_1.fill = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L5_2 = L3_2
  L4_2 = L3_2.has_donate_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.has_advance_donate_pass
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/titans_story/pass_icon.nxi"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L7_2 = L4_1.endless_bank_rewards
  L7_2 = L7_2.by_action_name
  L7_2 = L7_2.titans_story
  L8_2 = L7_1.prepear_reward_data
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = ""
  if L5_2 then
    L11_2 = L4_1.titans_story_settings
    L9_2 = L11_2.advanced_pass_endless_bank_multiplier
    L10_2 = "#67EF54"
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/titans_story/advanced_pass_icon.nxi"
    L11_2 = L11_2(L12_2, L13_2)
    L6_2.image = L11_2
  end
  L11_2 = L8_2.amount
  L11_2 = L11_2 * L9_2
  L8_2.amount = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "reward"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "bank_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = application
  L13_2 = L13_2.resources
  L14_2 = L13_2
  L13_2 = L13_2.GetDelayedImage
  L15_2 = "gamedata/art/military_missions/endless_bank_reward.nxi"
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.image = L13_2
  L13_2 = L7_1.fill_event_reward
  L14_2 = L11_2
  L15_2 = L8_2
  L16_2 = {}
  L16_2.is_mini = true
  L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2)
  if L13_2 then
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "x_value"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = true
    L16_2 = L10_2
    L17_2 = "x"
    L18_2 = L8_1.int_to_string
    L19_2 = L8_2.amount
    L18_2 = L18_2(L19_2)
    L16_2 = L16_2 .. L17_2 .. L18_2
    L15_2.caption = L16_2
  end
  L15_2 = L12_1
  L16_2 = L15_2
  L15_2 = L15_2.get_chest_price
  L17_2 = L7_2
  L18_2 = L3_2.endless_chest_taken
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "count_label"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L0_1.format
  L18_2 = TRSTR
  L18_2 = L18_2["endless_bank.to_reward_for_count"]
  L19_2 = {}
  L19_2.count = L15_2
  L20_2 = TRSTR
  L20_2 = L20_2.icon_synergy
  L19_2.icon = L20_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.caption = L17_2
  L18_2 = L3_2
  L17_2 = L3_2.get_endless_bank_progress
  L19_2 = L2_2
  L17_2, L18_2 = L17_2(L18_2, L19_2)
  L19_2 = 0
  L20_2 = L12_1
  L21_2 = L20_2
  L20_2 = L20_2.get_progress_endless_bank
  L22_2 = L7_2
  L23_2 = L3_2.endless_chest_taken
  L20_2 = L20_2(L21_2, L22_2, L23_2)
  L21_2 = L18_2 - L17_2
  L19_2 = L21_2 - L20_2
  if L19_2 < 0 then
    L19_2 = 0
  end
  L21_2 = A0_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "to_reward_left"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = L0_1.format
  L23_2 = TRSTR
  L23_2 = L23_2["endless_bank.current_count"]
  L24_2 = {}
  L24_2.count = L19_2
  L24_2.count_of = L15_2
  L25_2 = TRSTR
  L25_2 = L25_2.icon_synergy
  L24_2.icon = L25_2
  L22_2 = L22_2(L23_2, L24_2)
  L21_2.caption = L22_2
  L22_2 = A0_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "activate"
  L22_2 = L22_2(L23_2, L24_2)
  if L4_2 then
    if L15_2 > L19_2 then
      L24_2 = L22_2
      L23_2 = L22_2.changeWidgetSkin
      L25_2 = "nx_common_gray_button"
      L23_2(L24_2, L25_2)
    else
      L24_2 = L22_2
      L23_2 = L22_2.changeWidgetSkin
      L25_2 = "nx_common_green_button"
      L23_2(L24_2, L25_2)
    end
    L23_2 = TRSTR
    L23_2 = L23_2["month_bonus_chest.get"]
    L22_2.caption = L23_2
  else
    L24_2 = L3_2
    L23_2 = L3_2.get_pass_donate_id
    L23_2 = L23_2(L24_2)
    L24_2 = L4_1.donate
    L24_2 = L24_2.by_id
    L24_2 = L24_2[L23_2]
    L26_2 = L22_2
    L25_2 = L22_2.changeWidgetSkin
    L27_2 = "nx_common_gold_button"
    L25_2(L26_2, L27_2)
    L25_2 = TRSTR
    L25_2 = L25_2["season_battle.button.unlock"]
    L22_2.caption = L25_2
  end
end

L13_1.update_panel = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.titans_story
  L7_2 = L5_2
  L6_2 = L5_2.has_donate_pass
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_2.ds
    L7_2 = L7_2.actions
    L8_2 = L7_2
    L7_2 = L7_2.get
    L9_2 = "titans_story"
    L10_2 = L3_2.exec_time
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L7_2.active
    if not L8_2 then
      return
    end
    L8_2 = L3_2.ds
    L8_2 = L8_2.actions
    L8_2 = L8_2.titans_story
    L10_2 = L8_2
    L9_2 = L8_2.get_endless_bank_progress
    L11_2 = L4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    L11_2 = L4_1.endless_bank_rewards
    L11_2 = L11_2.by_action_name
    L11_2 = L11_2.titans_story
    L12_2 = L12_1
    L13_2 = L12_2
    L12_2 = L12_2.get_chest_price
    L14_2 = L11_2
    L15_2 = L5_2.endless_chest_taken
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L12_1
    L14_2 = L13_2
    L13_2 = L13_2.get_progress_endless_bank
    L15_2 = L11_2
    L16_2 = L5_2.endless_chest_taken
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L10_2 - L9_2
    L14_2 = L14_2 - L13_2
    if L12_2 <= L14_2 then
      L15_2 = A0_2._window
      L16_2 = L15_2
      L15_2 = L15_2.start_thread
      
      function L17_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L3_1.take_action_endless_bank
        L1_3 = {}
        L1_3.action = "titans_story"
        L0_3 = L0_3(L1_3)
        L1_3 = L1_1.instance
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "titans_story"
          L2_3[1] = L3_3
          L3_3 = L0_3.rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "titans_story"
            L3_3(L4_3, L5_3, L6_3)
          end
          L3_3 = L0_3.chests_rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.chests_rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "titans_story"
            L3_3(L4_3, L5_3, L6_3)
          end
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.drop_reward
          L5_3 = A2_2
          L6_3 = L1_3
          L7_3 = L0_3
          L3_3(L4_3, L5_3, L6_3, L7_3)
          L3_3 = ui_event_sound
          L4_3 = "tap_gui"
          L3_3(L4_3)
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.update_panel
          L3_3(L4_3)
        end
      end
      
      L15_2(L16_2, L17_2)
    else
      L15_2 = L12_2 - L14_2
      L16_2 = L0_1.format
      L17_2 = TRSTR
      L17_2 = L17_2["endless_bank.needed"]
      L18_2 = {}
      L18_2.count = L15_2
      L19_2 = TRSTR
      L19_2 = L19_2.icon_synergy
      L18_2.icon = L19_2
      L16_2 = L16_2(L17_2, L18_2)
      L18_2 = A0_2
      L17_2 = A0_2.show_popup
      L19_2 = A1_2
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    end
  else
    L7_2 = A0_2._window
    L8_2 = L7_2
    L7_2 = L7_2.show_pass_modal
    L7_2(L8_2)
  end
end

L13_1.on_button_click = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L6_2 = {}
  L7_2 = L11_1.reward_type
  L7_2 = L7_2.gems
  L6_2[1] = L7_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    if A1_2 and A2_2 then
      L12_2 = L11_1.reward_type
      L12_2 = L12_2._tostring
      L12_2 = L12_2[L11_2]
      L14_2 = A2_2
      L13_2 = A2_2.get_locker
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L15_2 = L13_2
        L14_2 = L13_2.get_diff
        L14_2 = L14_2(L15_2)
        if L14_2 then
          goto lbl_26
        end
      end
      L14_2 = 0
      ::lbl_26::
      if 0 < L14_2 then
        L15_2 = require
        L16_2 = "ui.scene_manager"
        L15_2 = L15_2(L16_2)
        L16_2 = {}
        L17_2 = A1_2.absolutePosition
        L17_2 = L17_2.left
        L18_2 = A1_2.size
        L18_2 = L18_2.width
        L18_2 = L18_2 / 2
        L17_2 = L17_2 + L18_2
        L18_2 = A1_2.absolutePosition
        L18_2 = L18_2.top
        L19_2 = A1_2.size
        L19_2 = L19_2.height
        L19_2 = L19_2 / 2
        L18_2 = L18_2 + L19_2
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L17_2 = L15_2.current_scene
        L18_2 = L17_2
        L17_2 = L17_2.drop_resource
        L19_2 = {}
        L19_2.locker = L13_2
        L19_2.start_pos = L16_2
        L19_2.count = L14_2
        L17_2(L18_2, L19_2)
        L18_2 = A2_2
        L17_2 = A2_2.remove_locker
        L19_2 = L13_2
        L17_2(L18_2, L19_2)
      end
    end
  end
end

L13_1.pass_drop_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._window
  L4_2 = L3_2
  L3_2 = L3_2.show_notification_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_popup = L14_1
return L13_1
