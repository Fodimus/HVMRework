local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_info_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.bank_panel_base"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.endless_bank_model"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L9_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.update_panel
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "activate"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = require
  L4_2 = "window.actions.bingo_titans.trophy_road_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2()
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bank_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "reward"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.setup_button_click
  L8_2 = L2_2
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_button_click
    L3_3 = A0_3
    L4_3 = L6_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L4_1.endless_bank_rewards
  L7_2 = L7_2.by_action_name
  L7_2 = L7_2.bingo_titans
  L8_2 = L6_1.prepear_reward_data
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L8_1.get_reward_info
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = L5_1.setup_button_click
  L11_2 = L6_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L2_3 = L1_3
    L1_3 = L1_3.update_info
    L3_3 = L9_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L1_3 = L1_3.root
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = L5_1.setup_button_click
  L11_2 = L4_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_2.model
    L1_3 = L1_3.actions
    L1_3 = L1_3.bingo_titans
    L2_3 = L1_3
    L1_3 = L1_3.get_pass
    L3_3 = L5_2
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.show_pass_modal
      L2_3(L3_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L11_1.fill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.endless_bank_rewards
  L3_2 = L3_2.by_action_name
  L3_2 = L3_2.bingo_titans
  L4_2 = L6_1.prepear_reward_data
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.bingo_titans
  L7_2 = L5_2
  L6_2 = L5_2.has_pass
  L8_2 = L2_2
  L9_2 = L4_1.bingo_titans_settings
  L9_2 = L9_2.advanced_pass_donate_id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_pass
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "pass_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/bingo_titans/icon_pass.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.image = L9_2
  L9_2 = ""
  L10_2 = 1
  if L6_2 then
    L11_2 = L4_1.bingo_titans_settings
    L10_2 = L11_2.advanced_pass_endless_bank_multiplier
    L9_2 = "#67EF54"
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/bingo_titans/icon_pass_advanced_mini.nxi"
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.image = L11_2
  end
  L11_2 = L4_2.amount
  L11_2 = L11_2 * L10_2
  L4_2.amount = L11_2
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
  L13_2 = L6_1.fill_event_reward
  L14_2 = L11_2
  L15_2 = L4_2
  L16_2 = {}
  L16_2.is_mini = true
  L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2)
  if L13_2 then
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "x_value"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = true
    L16_2 = L9_2
    L17_2 = "x"
    L18_2 = L7_1.int_to_string
    L19_2 = L4_2.amount
    L18_2 = L18_2(L19_2)
    L16_2 = L16_2 .. L17_2 .. L18_2
    L15_2.caption = L16_2
  end
  L15_2 = L10_1
  L16_2 = L15_2
  L15_2 = L15_2.get_chest_price
  L17_2 = L3_2
  L18_2 = L5_2.endless_chest_taken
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
  L20_2 = L20_2.icon_bingo_progress
  L19_2.icon = L20_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.caption = L17_2
  L18_2 = L5_2
  L17_2 = L5_2.get_endless_bank_progress
  L19_2 = L2_2
  L17_2, L18_2 = L17_2(L18_2, L19_2)
  L19_2 = 0
  L20_2 = L10_1
  L21_2 = L20_2
  L20_2 = L20_2.get_progress_endless_bank
  L22_2 = L3_2
  L23_2 = L5_2.endless_chest_taken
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
  L25_2 = L25_2.icon_bingo_progress
  L24_2.icon = L25_2
  L22_2 = L22_2(L23_2, L24_2)
  L21_2.caption = L22_2
  L22_2 = A0_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "activate"
  L22_2 = L22_2(L23_2, L24_2)
  if L7_2 then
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
    L23_2 = L4_1.donate
    L23_2 = L23_2.by_id
    L24_2 = L4_1.bingo_titans_settings
    L24_2 = L24_2.pass_donate_id
    L23_2 = L23_2[L24_2]
    L25_2 = L22_2
    L24_2 = L22_2.changeWidgetSkin
    L26_2 = "nx_common_gold_button"
    L24_2(L25_2, L26_2)
    L24_2 = TRSTR
    L24_2 = L24_2["season_battle.button.unlock"]
    L22_2.caption = L24_2
  end
end

L11_1.update_panel = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.endless_bank_rewards
  L5_2 = L5_2.by_action_name
  L5_2 = L5_2.bingo_titans
  L6_2 = L3_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.bingo_titans
  L7_2 = L6_2
  L6_2 = L6_2.get_pass
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_2.model
    L7_2 = L7_2.actions
    L7_2 = L7_2.bingo_titans
    L9_2 = L7_2
    L8_2 = L7_2.get_endless_bank_progress
    L10_2 = L4_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L10_1
    L11_2 = L10_2
    L10_2 = L10_2.get_chest_price
    L12_2 = L5_2
    L13_2 = L7_2.endless_chest_taken
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L10_1
    L12_2 = L11_2
    L11_2 = L11_2.get_progress_endless_bank
    L13_2 = L5_2
    L14_2 = L7_2.endless_chest_taken
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L9_2 - L8_2
    L12_2 = L12_2 - L11_2
    if L10_2 <= L12_2 then
      L13_2 = A0_2._window
      L14_2 = L13_2
      L13_2 = L13_2.start_thread
      
      function L15_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L3_1.take_action_endless_bank
        L1_3 = {}
        L1_3.action = "bingo_titans"
        L0_3 = L0_3(L1_3)
        L1_3 = L3_2
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "bingo_titans"
          L2_3[1] = L3_3
          L3_3 = L0_3.chests_rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.chests_rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "bingo_titans"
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
      
      L13_2(L14_2, L15_2)
    else
      L13_2 = L10_2 - L12_2
      L14_2 = L0_1.format
      L15_2 = TRSTR
      L15_2 = L15_2["endless_bank.needed"]
      L16_2 = {}
      L16_2.count = L13_2
      L17_2 = TRSTR
      L17_2 = L17_2.icon_bingo_progress
      L16_2.icon = L17_2
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = A0_2
      L15_2 = A0_2.show_popup
      L17_2 = A1_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L13_2 = A0_2._window
    if L13_2 then
      L13_2 = A0_2._window
      L13_2 = L13_2.check_trophy_road_reward
      if L13_2 then
        L13_2 = A0_2._window
        L14_2 = L13_2
        L13_2 = L13_2.check_trophy_road_reward
        L13_2(L14_2)
      end
    end
  else
    L7_2 = A0_2._window
    L8_2 = L7_2
    L7_2 = L7_2.show_pass_modal
    L7_2(L8_2)
  end
end

L11_1.on_button_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._window
  L4_2 = L3_2
  L3_2 = L3_2.show_notification_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L12_1
return L11_1
