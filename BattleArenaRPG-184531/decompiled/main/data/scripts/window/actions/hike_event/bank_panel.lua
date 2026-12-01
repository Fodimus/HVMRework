local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L12_1 = "model.endless_bank_model"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L10_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2)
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
  L3_2 = L3_2.hike_event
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
  L9_2 = L9_2.hike_event
  L10_2 = L6_1.setup_button_click
  L11_2 = L6_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.has_pass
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

L12_1.fill = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L5_2 = L3_2
  L4_2 = L3_2.has_pass
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.has_advance_donate_pass
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_info
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/hike_event/common/icon_pass_mini.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.image = L9_2
  L9_2 = L4_1.endless_bank_rewards
  L9_2 = L9_2.by_action_name
  L9_2 = L9_2.hike_event
  L10_2 = L7_1.prepear_reward_data
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  L11_2 = 1
  L12_2 = ""
  if L6_2 then
    L13_2 = L4_1.hike_event_settings
    L11_2 = L13_2.advanced_pass_endless_bank_multiplier
    L12_2 = "#67EF54"
  end
  L13_2 = L10_2.amount
  L13_2 = L13_2 * L11_2
  L10_2.amount = L13_2
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "reward"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "bank_icon"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = application
  L15_2 = L15_2.resources
  L16_2 = L15_2
  L15_2 = L15_2.GetDelayedImage
  L17_2 = "gamedata/art/military_missions/endless_bank_reward.nxi"
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.image = L15_2
  L15_2 = L7_1.fill_event_reward
  L16_2 = L13_2
  L17_2 = L10_2
  L18_2 = {}
  L18_2.is_mini = true
  L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
  if L15_2 then
    L18_2 = L15_2
    L17_2 = L15_2.findWidget
    L19_2 = "x_value"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = true
    L18_2 = L12_2
    L19_2 = "x"
    L20_2 = L8_1.int_to_string
    L21_2 = L10_2.amount
    L20_2 = L20_2(L21_2)
    L18_2 = L18_2 .. L19_2 .. L20_2
    L17_2.caption = L18_2
  end
  L17_2 = L11_1
  L18_2 = L17_2
  L17_2 = L17_2.get_chest_price
  L19_2 = L9_2
  L20_2 = L3_2.endless_chest_taken
  L17_2 = L17_2(L18_2, L19_2, L20_2)
  L18_2 = A0_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "count_label"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L0_1.format
  L20_2 = TRSTR
  L20_2 = L20_2["endless_bank.to_reward_for_count"]
  L21_2 = {}
  L21_2.count = L17_2
  L22_2 = TRSTR
  L23_2 = "icon_hike_points_"
  L24_2 = L8_2.def
  L24_2 = L24_2.reskin
  L23_2 = L23_2 .. L24_2
  L22_2 = L22_2[L23_2]
  L21_2.icon = L22_2
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.caption = L19_2
  L20_2 = L3_2
  L19_2 = L3_2.get_endless_bank_progress
  L21_2 = L2_2
  L19_2, L20_2 = L19_2(L20_2, L21_2)
  L21_2 = 0
  L22_2 = L11_1
  L23_2 = L22_2
  L22_2 = L22_2.get_progress_endless_bank
  L24_2 = L9_2
  L25_2 = L3_2.endless_chest_taken
  L22_2 = L22_2(L23_2, L24_2, L25_2)
  L23_2 = L20_2 - L19_2
  L21_2 = L23_2 - L22_2
  if L21_2 < 0 then
    L21_2 = 0
  end
  L23_2 = A0_2.root
  L24_2 = L23_2
  L23_2 = L23_2.findWidget
  L25_2 = "to_reward_left"
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = L0_1.format
  L25_2 = TRSTR
  L25_2 = L25_2["endless_bank.current_count"]
  L26_2 = {}
  L26_2.count = L21_2
  L26_2.count_of = L17_2
  L27_2 = TRSTR
  L28_2 = "icon_hike_points_"
  L29_2 = L8_2.def
  L29_2 = L29_2.reskin
  L28_2 = L28_2 .. L29_2
  L27_2 = L27_2[L28_2]
  L26_2.icon = L27_2
  L24_2 = L24_2(L25_2, L26_2)
  L23_2.caption = L24_2
  L24_2 = A0_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "activate"
  L24_2 = L24_2(L25_2, L26_2)
  if L4_2 then
    if L17_2 > L21_2 then
      L26_2 = L24_2
      L25_2 = L24_2.changeWidgetSkin
      L27_2 = "nx_common_gray_button"
      L25_2(L26_2, L27_2)
    else
      L26_2 = L24_2
      L25_2 = L24_2.changeWidgetSkin
      L27_2 = "nx_common_green_button"
      L25_2(L26_2, L27_2)
    end
    L25_2 = TRSTR
    L25_2 = L25_2["month_bonus_chest.get"]
    L24_2.caption = L25_2
  else
    L26_2 = L3_2
    L25_2 = L3_2.get_pass_donate_id
    L25_2 = L25_2(L26_2)
    L26_2 = L4_1.donate
    L26_2 = L26_2.by_id
    L26_2 = L26_2[L25_2]
    L28_2 = L24_2
    L27_2 = L24_2.changeWidgetSkin
    L29_2 = "nx_common_gold_button"
    L27_2(L28_2, L29_2)
    L27_2 = L5_1
    L28_2 = L27_2
    L27_2 = L27_2.get_localized_price
    L29_2 = L26_2
    L27_2 = L27_2(L28_2, L29_2)
    L24_2.caption = L27_2
  end
end

L12_1.update_panel = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hike_event
  L7_2 = L5_2
  L6_2 = L5_2.has_pass
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_2.ds
    L7_2 = L7_2.actions
    L8_2 = L7_2
    L7_2 = L7_2.get
    L9_2 = "hike_event"
    L10_2 = L3_2.exec_time
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L7_2.active
    if not L8_2 then
      return
    end
    L9_2 = L5_2
    L8_2 = L5_2.get_endless_bank_progress
    L10_2 = L4_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L4_1.endless_bank_rewards
    L10_2 = L10_2.by_action_name
    L10_2 = L10_2.hike_event
    L11_2 = L11_1
    L12_2 = L11_2
    L11_2 = L11_2.get_chest_price
    L13_2 = L10_2
    L14_2 = L5_2.endless_chest_taken
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L11_1
    L13_2 = L12_2
    L12_2 = L12_2.get_progress_endless_bank
    L14_2 = L10_2
    L15_2 = L5_2.endless_chest_taken
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L9_2 - L8_2
    L13_2 = L13_2 - L12_2
    if L11_2 <= L13_2 then
      L14_2 = A0_2._window
      L14_2 = L14_2.window
      L15_2 = L14_2
      L14_2 = L14_2.start_thread
      
      function L16_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L3_1.take_action_endless_bank
        L1_3 = {}
        L1_3.action = "hike_event"
        L0_3 = L0_3(L1_3)
        L1_3 = L1_1.instance
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "hike_event"
          L2_3[1] = L3_3
          L3_3 = L0_3.rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "hike_event"
            L3_3(L4_3, L5_3, L6_3)
          end
          L3_3 = L0_3.chests_rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.chests_rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "hike_event"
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
          L3_3 = A0_2._window
          L3_3 = L3_3.window
          L4_3 = L3_3
          L3_3 = L3_3.setup_trophy_road_panel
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
      L19_2 = "icon_hike_points_"
      L20_2 = L7_2.def
      L20_2 = L20_2.reskin
      L19_2 = L19_2 .. L20_2
      L18_2 = L18_2[L19_2]
      L17_2.icon = L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = A0_2
      L16_2 = A0_2.show_popup
      L18_2 = A1_2
      L19_2 = L15_2
      L16_2(L17_2, L18_2, L19_2)
    end
  else
    L8_2 = L5_2
    L7_2 = L5_2.get_pass_donate_id
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2._window
    L9_2 = L8_2
    L8_2 = L8_2.buy_pass
    L10_2 = A0_2.root
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L12_1.on_button_click = L13_1
return L12_1
