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
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "activate"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = require
  L4_2 = "window.titans_arena.trophy_road_modal"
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
  L7_2 = L6_1.setup_button_click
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
  L7_2 = L7_2.titan_arena
  L8_2 = L7_1.prepear_reward_data
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L9_1.get_reward_info
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = L6_1.setup_button_click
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
  L10_2 = L6_1.setup_button_click
  L11_2 = L4_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_2.model
    L1_3 = L1_3.titans_arena
    L2_3 = L1_3
    L1_3 = L1_3.get_pass
    L3_3 = L5_2
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.show_pass_window
      L2_3(L3_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L13_1.fill = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.endless_bank_rewards
  L3_2 = L3_2.by_action_name
  L3_2 = L3_2.titan_arena
  L4_2 = L7_1.prepear_reward_data
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.titans_arena
  L7_2 = L5_2
  L6_2 = L5_2.has_advance_donate_pass
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.has_legend_donate_pass
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_pass
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_2.model
  L10_2 = L10_2.titans_arena
  L11_2 = application
  L11_2 = L11_2.resources
  L12_2 = L11_2
  L11_2 = L11_2.GetDelayedImage
  L13_2 = "gamedata/art/titans_arena/icon_pass.nxi"
  L11_2 = L11_2(L12_2, L13_2)
  L9_2.image = L11_2
  L11_2 = ""
  L12_2 = 1
  if L7_2 then
    L13_2 = L4_1.titans_arena_settings
    L12_2 = L13_2.legend_pass_endless_bank_multiplier
    L11_2 = "#67EF54"
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetDelayedImage
    L15_2 = "gamedata/art/titans_arena/icon_pass_legend_mini.nxi"
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.image = L13_2
  elseif L6_2 then
    L13_2 = L4_1.titans_arena_settings
    L12_2 = L13_2.advanced_pass_endless_bank_multiplier
    L11_2 = "#67EF54"
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetDelayedImage
    L15_2 = "gamedata/art/titans_arena/icon_pass_advanced_mini.nxi"
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.image = L13_2
  end
  L13_2 = L4_2.amount
  L13_2 = L13_2 * L12_2
  L4_2.amount = L13_2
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
  L17_2 = L4_2
  L18_2 = {}
  L18_2.is_mini = true
  L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
  if L15_2 then
    L18_2 = L15_2
    L17_2 = L15_2.findWidget
    L19_2 = "x_value"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = true
    L18_2 = L11_2
    L19_2 = "x"
    L20_2 = L8_1.int_to_string
    L21_2 = L4_2.amount
    L20_2 = L20_2(L21_2)
    L18_2 = L18_2 .. L19_2 .. L20_2
    L17_2.caption = L18_2
  end
  L17_2 = L12_1
  L18_2 = L17_2
  L17_2 = L17_2.get_chest_price
  L19_2 = L3_2
  L20_2 = L10_2.trophy_road
  L20_2 = L20_2.endless_chest_taken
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
  L22_2 = L22_2.icon_titans_arena_road_progress
  L21_2.icon = L22_2
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.caption = L19_2
  L20_2 = L10_2
  L19_2 = L10_2.get_endless_bank_progress
  L21_2 = L2_2
  L19_2, L20_2 = L19_2(L20_2, L21_2)
  L21_2 = 0
  L22_2 = L12_1
  L23_2 = L22_2
  L22_2 = L22_2.get_progress_endless_bank
  L24_2 = L3_2
  L25_2 = L10_2.trophy_road
  L25_2 = L25_2.endless_chest_taken
  L22_2 = L22_2(L23_2, L24_2, L25_2)
  L23_2 = L20_2 - L19_2
  L21_2 = L23_2 - L22_2
  L23_2 = L21_2
  if L21_2 < 0 then
    L21_2 = 0
  end
  L24_2 = L21_2
  L25_2 = L17_2
  if L23_2 < 0 and 0 < L22_2 and L19_2 <= L20_2 then
    L24_2 = L20_2 - L19_2
    L25_2 = L22_2 + L17_2
    L26_2 = L0_1.format
    L27_2 = TRSTR
    L27_2 = L27_2["endless_bank.to_reward_for_count"]
    L28_2 = {}
    L28_2.count = L25_2
    L29_2 = TRSTR
    L29_2 = L29_2.icon_titans_arena_road_progress
    L28_2.icon = L29_2
    L26_2 = L26_2(L27_2, L28_2)
    L18_2.caption = L26_2
  end
  L26_2 = A0_2.root
  L27_2 = L26_2
  L26_2 = L26_2.findWidget
  L28_2 = "to_reward_left"
  L26_2 = L26_2(L27_2, L28_2)
  L27_2 = L0_1.format
  L28_2 = TRSTR
  L28_2 = L28_2["endless_bank.current_count"]
  L29_2 = {}
  L29_2.count = L24_2
  L29_2.count_of = L25_2
  L30_2 = TRSTR
  L30_2 = L30_2.icon_titans_arena_road_progress
  L29_2.icon = L30_2
  L27_2 = L27_2(L28_2, L29_2)
  L26_2.caption = L27_2
  L27_2 = A0_2.root
  L28_2 = L27_2
  L27_2 = L27_2.findWidget
  L29_2 = "activate"
  L27_2 = L27_2(L28_2, L29_2)
  if L8_2 then
    if L17_2 > L21_2 then
      L29_2 = L27_2
      L28_2 = L27_2.changeWidgetSkin
      L30_2 = "nx_common_gray_button"
      L28_2(L29_2, L30_2)
    else
      L29_2 = L27_2
      L28_2 = L27_2.changeWidgetSkin
      L30_2 = "nx_common_green_button"
      L28_2(L29_2, L30_2)
    end
    L28_2 = TRSTR
    L28_2 = L28_2["month_bonus_chest.get"]
    L27_2.caption = L28_2
  else
    L28_2 = L4_1.donate
    L28_2 = L28_2.by_id
    L29_2 = L4_1.titans_arena_settings
    L29_2 = L29_2.pass_donate_id
    L28_2 = L28_2[L29_2]
    L30_2 = L27_2
    L29_2 = L27_2.changeWidgetSkin
    L31_2 = "nx_common_gold_button"
    L29_2(L30_2, L31_2)
    L29_2 = TRSTR
    L29_2 = L29_2["season_battle.button.unlock"]
    L27_2.caption = L29_2
  end
end

L13_1.update_panel = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.endless_bank_rewards
  L5_2 = L5_2.by_action_name
  L5_2 = L5_2.titan_arena
  L6_2 = L3_2.model
  L6_2 = L6_2.titans_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_pass
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_2.model
    L7_2 = L7_2.titans_arena
    L9_2 = L7_2
    L8_2 = L7_2.get_endless_bank_progress
    L10_2 = L4_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L12_1
    L11_2 = L10_2
    L10_2 = L10_2.get_chest_price
    L12_2 = L5_2
    L13_2 = L7_2.trophy_road
    L13_2 = L13_2.endless_chest_taken
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L12_1
    L12_2 = L11_2
    L11_2 = L11_2.get_progress_endless_bank
    L13_2 = L5_2
    L14_2 = L7_2.trophy_road
    L14_2 = L14_2.endless_chest_taken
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
        L1_3.model = "titans_arena"
        L0_3 = L0_3(L1_3)
        L1_3 = L3_2
        L2_3 = L1_3
        L1_3 = L1_3.execute_drop
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = {}
          L3_3 = "endless_bank"
          L2_3.k1 = "titan_arena"
          L2_3[1] = L3_3
          L3_3 = L0_3.chests_rewards
          if L3_3 then
            L3_3 = L2_1.stat_rewards
            L4_3 = L0_3.chests_rewards
            L5_3 = L2_3
            L6_3 = {}
            L6_3.mechanics = "titan_arena"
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
      L17_2 = L17_2.icon_titans_arena_road_progress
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
    L7_2 = L7_2.show_pass_window
    L7_2(L8_2)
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
