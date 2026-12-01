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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.update_panel
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "activate"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bank_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_1.setup_button_click
  L7_2 = L2_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_button_click
    L3_3 = A0_3
    L4_3 = L5_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.endless_bank_rewards
  L6_2 = L6_2.by_action_name
  L6_2 = L6_2.depths_chaos
  L7_2 = L6_1.prepear_reward_data
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = L8_1.get_reward_info
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L5_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L2_3 = L1_3
    L1_3 = L1_3.update_info
    L3_3 = L8_2
    L1_3(L2_3, L3_3)
    L1_3 = A0_2._window
    L1_3 = L1_3.reward_popup
    L1_3 = L1_3.root
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.setup_button_click
  L10_2 = L3_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L1_2.depths_chaos
    L2_3 = L1_3
    L1_3 = L1_3.get_model
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.get_pass
    L4_3 = L4_2
    L2_3 = L2_3(L3_3, L4_3)
    if not L2_3 then
      L3_3 = A0_2._window
      L4_3 = L3_3
      L3_3 = L3_3.show_pass_window
      L3_3(L4_3)
    end
  end
  
  L9_2(L10_2, L11_2)
end

L11_1.fill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.endless_bank_rewards
  L3_2 = L3_2.by_action_name
  L3_2 = L3_2.depths_chaos
  L4_2 = L6_1.prepear_reward_data
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.get_pass
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/depths_chaos/common/icon_pass_golden.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = ""
  L9_2 = 1
  if L6_2 then
    L10_2 = L4_1.depths_chaos_pass_levels
    L10_2 = L10_2.by_level
    L10_2 = L10_2[L6_2]
    L10_2 = L10_2.id
    if 1 < L10_2 then
      L11_2 = L4_1.depths_chaos_settings
      L12_2 = L6_2
      L13_2 = "_pass_endless_bank_multiplier"
      L12_2 = L12_2 .. L13_2
      L9_2 = L11_2[L12_2]
      L8_2 = "#67EF54"
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/depths_chaos/common/icon_pass_"
      L14_2 = L6_2
      L15_2 = ".nxi"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L11_2 = L11_2(L12_2, L13_2)
      L7_2.image = L11_2
    end
  end
  L10_2 = L4_2.amount
  L10_2 = L10_2 * L9_2
  L4_2.amount = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "reward"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "bank_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = application
  L12_2 = L12_2.resources
  L13_2 = L12_2
  L12_2 = L12_2.GetDelayedImage
  L14_2 = "gamedata/art/military_missions/endless_bank_reward.nxi"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.image = L12_2
  L12_2 = L6_1.fill_event_reward
  L13_2 = L10_2
  L14_2 = L4_2
  L15_2 = {}
  L15_2.is_mini = true
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
  if L12_2 then
    L15_2 = L12_2
    L14_2 = L12_2.findWidget
    L16_2 = "x_value"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.visible = true
    L15_2 = L8_2
    L16_2 = "x"
    L17_2 = L7_1.int_to_string
    L18_2 = L4_2.amount
    L17_2 = L17_2(L18_2)
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2.caption = L15_2
  end
  L14_2 = L10_1
  L15_2 = L14_2
  L14_2 = L14_2.get_chest_price
  L16_2 = L3_2
  L18_2 = L5_2
  L17_2 = L5_2.get_endless_chest_taken
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L17_2(L18_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "count_label"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.format
  L17_2 = TRSTR
  L17_2 = L17_2["endless_bank.to_reward_for_count"]
  L18_2 = {}
  L18_2.count = L14_2
  L19_2 = TRSTR
  L19_2 = L19_2.icon_depths_chaos_attack
  L18_2.icon = L19_2
  L16_2 = L16_2(L17_2, L18_2)
  L15_2.caption = L16_2
  L17_2 = L5_2
  L16_2 = L5_2.get_endless_bank_progress
  L18_2 = L2_2
  L16_2, L17_2 = L16_2(L17_2, L18_2)
  L18_2 = 0
  L19_2 = L10_1
  L20_2 = L19_2
  L19_2 = L19_2.get_progress_endless_bank
  L21_2 = L3_2
  L23_2 = L5_2
  L22_2 = L5_2.get_endless_chest_taken
  L22_2, L23_2, L24_2 = L22_2(L23_2)
  L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2)
  L20_2 = L17_2 - L16_2
  L18_2 = L20_2 - L19_2
  if L18_2 < 0 then
    L18_2 = 0
  end
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "to_reward_left"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L0_1.format
  L22_2 = TRSTR
  L22_2 = L22_2["endless_bank.current_count"]
  L23_2 = {}
  L23_2.count = L18_2
  L23_2.count_of = L14_2
  L24_2 = TRSTR
  L24_2 = L24_2.icon_depths_chaos_attack
  L23_2.icon = L24_2
  L21_2 = L21_2(L22_2, L23_2)
  L20_2.caption = L21_2
  L21_2 = A0_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "activate"
  L21_2 = L21_2(L22_2, L23_2)
  if L6_2 then
    if L14_2 > L18_2 then
      L23_2 = L21_2
      L22_2 = L21_2.changeWidgetSkin
      L24_2 = "nx_common_gray_button"
      L22_2(L23_2, L24_2)
    else
      L23_2 = L21_2
      L22_2 = L21_2.changeWidgetSkin
      L24_2 = "nx_common_green_button"
      L22_2(L23_2, L24_2)
    end
    L22_2 = TRSTR
    L22_2 = L22_2["month_bonus_chest.get"]
    L21_2.caption = L22_2
  else
    L23_2 = L21_2
    L22_2 = L21_2.changeWidgetSkin
    L24_2 = "nx_common_gold_button"
    L22_2(L23_2, L24_2)
    L22_2 = TRSTR
    L22_2 = L22_2["season_battle.button.unlock"]
    L21_2.caption = L22_2
  end
  L22_2 = A0_2._window
  L23_2 = L22_2
  L22_2 = L22_2.update_pass_icon
  L22_2(L23_2)
end

L11_1.update_panel = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.endless_bank_rewards
  L5_2 = L5_2.by_action_name
  L5_2 = L5_2.depths_chaos
  L6_2 = L3_2.depths_chaos
  L7_2 = L6_2
  L6_2 = L6_2.get_model
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.get_pass
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = L6_2
    L8_2 = L6_2.get_endless_bank_progress
    L10_2 = L4_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L11_2 = L6_2
    L10_2 = L6_2.get_endless_chest_taken
    L10_2 = L10_2(L11_2)
    L11_2 = L10_1
    L12_2 = L11_2
    L11_2 = L11_2.get_chest_price
    L13_2 = L5_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L10_1
    L13_2 = L12_2
    L12_2 = L12_2.get_progress_endless_bank
    L14_2 = L5_2
    L15_2 = L10_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L9_2 - L8_2
    L13_2 = L13_2 - L12_2
    if L11_2 <= L13_2 then
      L14_2 = A0_2._window
      L15_2 = L14_2
      L14_2 = L14_2.start_thread
      
      function L16_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L3_1.take_action_endless_bank
        L1_3 = {}
        L1_3.model = "depths_chaos"
        L0_3 = L0_3(L1_3)
        L1_3 = L3_2
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "depths_chaos_road"
          L2_3[1] = L3_3
          L3_3 = L0_3.rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.rewards
            L5_3 = L2_3
            L3_3(L4_3, L5_3)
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
      
      L14_2(L15_2, L16_2)
    else
      L14_2 = L11_2 - L13_2
      L15_2 = L0_1.format
      L16_2 = TRSTR
      L16_2 = L16_2["endless_bank.needed"]
      L17_2 = {}
      L17_2.count = L14_2
      L18_2 = TRSTR
      L18_2 = L18_2.icon_depths_chaos_attack
      L17_2.icon = L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = A0_2
      L16_2 = A0_2.show_popup
      L18_2 = A1_2
      L19_2 = L15_2
      L16_2(L17_2, L18_2, L19_2)
    end
    L14_2 = A0_2._window
    if L14_2 then
      L14_2 = A0_2._window
      L14_2 = L14_2.check_trophy_road_reward
      if L14_2 then
        L14_2 = A0_2._window
        L15_2 = L14_2
        L14_2 = L14_2.check_trophy_road_reward
        L14_2(L15_2)
      end
    end
  else
    L8_2 = A0_2._window
    L9_2 = L8_2
    L8_2 = L8_2.show_pass_window
    L8_2(L9_2)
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
