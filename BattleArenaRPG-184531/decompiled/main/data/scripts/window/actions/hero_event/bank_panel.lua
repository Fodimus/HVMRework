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

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._window
  L2_2 = L2_2._reskin
  A0_2._reskin = L2_2
end

L13_1._init = L14_1

function L14_1(A0_2)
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
  L6_2 = L6_1.setup_button_click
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
  L6_2 = L6_2.hero_event
  L7_2 = L1_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.path_endless_bank_reward
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_1.prepear_reward_data
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L9_1.get_reward_info
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = L6_1.setup_button_click
  L11_2 = L5_2
  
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
  L10_2 = L6_1.setup_button_click
  L11_2 = L3_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_2.model
    L1_3 = L1_3.actions
    L1_3 = L1_3.hero_event
    L2_3 = L1_3
    L1_3 = L1_3.get_pass
    L3_3 = L4_2
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L2_3 = A0_2._window
      L3_3 = L2_3
      L2_3 = L2_3.show_pass_window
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
  L3_2 = L3_2.hero_event
  L4_2 = L4_1.endless_bank_rewards
  L4_2 = L4_2.by_action_name
  L4_2 = L4_2.hero_event
  L6_2 = L3_2
  L5_2 = L3_2.path_endless_bank_reward
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1.prepear_reward_data
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L8_2 = L3_2
  L7_2 = L3_2.has_pass
  L9_2 = L2_2
  L10_2 = L4_1.hero_event_settings
  L10_2 = L10_2.advanced_pass_donate_id
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_pass
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = application
  L10_2 = L10_2.resources
  L11_2 = L10_2
  L10_2 = L10_2.GetDelayedImage
  L12_2 = "gamedata/art/hero_event/"
  L13_2 = A0_2._reskin
  L14_2 = "/icon_pass.nxi"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.image = L10_2
  L10_2 = ""
  L11_2 = 1
  if L7_2 then
    L12_2 = L4_1.hero_event_settings
    L11_2 = L12_2.advanced_pass_endless_bank_multiplier
    L10_2 = "#67EF54"
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/hero_event/"
    L15_2 = A0_2._reskin
    L16_2 = "/icon_pass_advanced.nxi"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2 = L12_2(L13_2, L14_2)
    L9_2.image = L12_2
  end
  L12_2 = L6_2.amount
  L12_2 = L12_2 * L11_2
  L6_2.amount = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "reward"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "bank_icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = "gamedata/art/military_missions/endless_bank_reward.nxi"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.image = L14_2
  L14_2 = L7_1.fill_event_reward
  L15_2 = L12_2
  L16_2 = L6_2
  L17_2 = {}
  L17_2.is_mini = true
  L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
  if L14_2 then
    L17_2 = L14_2
    L16_2 = L14_2.findWidget
    L18_2 = "x_value"
    L16_2 = L16_2(L17_2, L18_2)
    L16_2.visible = true
    L17_2 = L10_2
    L18_2 = "x"
    L19_2 = L8_1.int_to_string
    L20_2 = L6_2.amount
    L19_2 = L19_2(L20_2)
    L17_2 = L17_2 .. L18_2 .. L19_2
    L16_2.caption = L17_2
  end
  L16_2 = L12_1
  L17_2 = L16_2
  L16_2 = L16_2.get_chest_price
  L18_2 = L5_2
  L19_2 = L3_2.endless_chest_taken
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "count_label"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L0_1.format
  L19_2 = TRSTR
  L19_2 = L19_2["endless_bank.to_reward_for_count"]
  L20_2 = {}
  L20_2.count = L16_2
  L21_2 = TRSTR
  L21_2 = L21_2.icon_he_attack
  L20_2.icon = L21_2
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.caption = L18_2
  L19_2 = L3_2
  L18_2 = L3_2.get_endless_bank_progress
  L20_2 = L2_2
  L18_2, L19_2 = L18_2(L19_2, L20_2)
  L20_2 = 0
  L21_2 = L12_1
  L22_2 = L21_2
  L21_2 = L21_2.get_progress_endless_bank
  L23_2 = L5_2
  L24_2 = L3_2.endless_chest_taken
  L21_2 = L21_2(L22_2, L23_2, L24_2)
  L22_2 = L19_2 - L18_2
  L20_2 = L22_2 - L21_2
  if L20_2 < 0 then
    L20_2 = 0
  end
  L22_2 = A0_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "to_reward_left"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = L0_1.format
  L24_2 = TRSTR
  L24_2 = L24_2["endless_bank.current_count"]
  L25_2 = {}
  L25_2.count = L20_2
  L25_2.count_of = L16_2
  L26_2 = TRSTR
  L26_2 = L26_2.icon_he_attack
  L25_2.icon = L26_2
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.caption = L23_2
  L23_2 = A0_2.root
  L24_2 = L23_2
  L23_2 = L23_2.findWidget
  L25_2 = "activate"
  L23_2 = L23_2(L24_2, L25_2)
  if L8_2 then
    if L16_2 > L20_2 then
      L25_2 = L23_2
      L24_2 = L23_2.changeWidgetSkin
      L26_2 = "nx_common_gray_button"
      L24_2(L25_2, L26_2)
    else
      L25_2 = L23_2
      L24_2 = L23_2.changeWidgetSkin
      L26_2 = "nx_common_green_button"
      L24_2(L25_2, L26_2)
    end
    L24_2 = TRSTR
    L24_2 = L24_2["month_bonus_chest.get"]
    L23_2.caption = L24_2
  else
    L24_2 = L4_1.donate
    L24_2 = L24_2.by_id
    L25_2 = L4_1.hero_event_settings
    L25_2 = L25_2.pass_donate_id
    L24_2 = L24_2[L25_2]
    L26_2 = L23_2
    L25_2 = L23_2.changeWidgetSkin
    L27_2 = "nx_common_gold_button"
    L25_2(L26_2, L27_2)
    L25_2 = TRSTR
    L25_2 = L25_2["season_battle.button.unlock"]
    L23_2.caption = L25_2
  end
end

L13_1.update_panel = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hero_event
  L6_2 = L4_1.endless_bank_rewards
  L6_2 = L6_2.by_action_name
  L6_2 = L6_2.hero_event
  L8_2 = L5_2
  L7_2 = L5_2.path_endless_bank_reward
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_pass
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L10_2 = L5_2
    L9_2 = L5_2.get_endless_bank_progress
    L11_2 = L4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    L11_2 = L12_1
    L12_2 = L11_2
    L11_2 = L11_2.get_chest_price
    L13_2 = L7_2
    L14_2 = L5_2.endless_chest_taken
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L12_1
    L13_2 = L12_2
    L12_2 = L12_2.get_progress_endless_bank
    L14_2 = L7_2
    L15_2 = L5_2.endless_chest_taken
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L10_2 - L9_2
    L13_2 = L13_2 - L12_2
    if L11_2 <= L13_2 then
      L14_2 = A0_2._window
      L15_2 = L14_2
      L14_2 = L14_2.start_thread
      
      function L16_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L3_1.take_action_endless_bank
        L1_3 = {}
        L1_3.action = "hero_event"
        L0_3 = L0_3(L1_3)
        L1_3 = L3_2
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "hero_event_road"
          L2_3[1] = L3_3
          L3_3 = L0_3.chests_rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.chests_rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "hero_event_road"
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
      
      L14_2(L15_2, L16_2)
    else
      L14_2 = L11_2 - L13_2
      L15_2 = L0_1.format
      L16_2 = TRSTR
      L16_2 = L16_2["endless_bank.needed"]
      L17_2 = {}
      L17_2.count = L14_2
      L18_2 = TRSTR
      L18_2 = L18_2.icon_he_attack
      L17_2.icon = L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = A0_2
      L16_2 = A0_2.show_popup
      L18_2 = A1_2
      L19_2 = L15_2
      L16_2(L17_2, L18_2, L19_2)
    end
  else
    L9_2 = A0_2._window
    L10_2 = L9_2
    L9_2 = L9_2.show_pass_window
    L9_2(L10_2)
  end
end

L13_1.on_button_click = L14_1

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
