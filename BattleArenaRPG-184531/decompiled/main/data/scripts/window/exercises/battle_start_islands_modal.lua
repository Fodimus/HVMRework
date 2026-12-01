local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.battle_start_base_modal1"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.recommended_squads_islands_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.exercises.islands_raid_reward_modal"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)
L11_1.name = "island_battle_start"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.stage_id
  L3_2 = L2_1.special_stages
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  A0_2.stage_def = L3_2
  L3_2 = L2_1.exercises
  L3_2 = L3_2.by_id
  L4_2 = A0_2.stage_def
  L4_2 = L4_2.exercise_id
  L3_2 = L3_2[L4_2]
  A0_2.exercise_def = L3_2
  A0_2.type = "islands"
  A0_2.raid_cmd = "start_exercise_raid"
  A0_2.layout = "ui/battle_start/portal_window.layout"
  L3_2 = require
  L4_2 = "scenes.exercise_battle_scene"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.get_stat_mechanics
  L4_2 = A0_2.stage_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  A0_2.stat_mechanics = L3_2
  A0_2._fill_info_first_time = true
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.special_stages
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_stage_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.stage_def
  L2_2 = L1_2.exercise_id
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "Caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "add_chances"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.visible
  if L5_2 then
    L5_2 = L4_2.size
    L5_2 = L5_2.width
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = 0
  ::lbl_19::
  L6_2 = {}
  L7_2 = L4_2.position
  L7_2 = L7_2.left
  L7_2 = L7_2 + L5_2
  L7_2 = L7_2 + 5
  L8_2 = L3_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L3_2.position = L6_2
  L6_2 = {}
  L7_2 = A0_2.root
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L8_2 = L3_2.position
  L8_2 = L8_2.left
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 - 30
  L8_2 = L3_2.size
  L8_2 = L8_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L3_2.size = L6_2
  L6_2 = A0_2.root
  L7_2 = TRSTR
  L8_2 = "exercise."
  L9_2 = L2_2
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "descr_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "exercise."
  L11_2 = L2_2
  L12_2 = ".descr"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L11_1.fill_captions = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "enemies_cont_text"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L11_1.only_boss = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_info
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.fill_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.special_stages
  L3_2 = L2_2
  L2_2 = L2_2.get_day_starts
  L4_2 = L1_2
  L5_2 = A0_2.exercise_def
  L5_2 = L5_2.id
  return L2_2(L3_2, L4_2, L5_2)
end

L11_1.get_attempts_used = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_attempts_used
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L11_1.get_attempts_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_raid_info
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_attempts_info
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L2_2 - L1_2
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.raid_count = L3_2
  L3_2 = A0_2.raid_count
  L3_2 = L2_2 or L3_2
  if L3_2 ~= 0 or not L2_2 then
    L3_2 = A0_2.raid_count
  end
  A0_2.max_raid = L3_2
  A0_2.min_raid = 1
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level_settings
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "raid_number_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.changeWidgetSkin
  L6_2 = L3_2.raid_multiple
  if L6_2 then
    L6_2 = "nx_common_green_button"
    if L6_2 then
      goto lbl_38
    end
  end
  L6_2 = "nx_common_gray_button"
  ::lbl_38::
  L4_2(L5_2, L6_2)
end

L11_1.update_raid_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_chances
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.raid_count
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_attempts_info
    L2_2, L3_2 = L2_2(L3_2)
    L1_2 = L3_2 or L1_2
    if not L3_2 then
      L1_2 = 0
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_chances"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bottom_cont"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy_exercises"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2 == 0
  L2_2.visible = L5_2
  L5_2 = L1_2 == 0
  L4_2.visible = L5_2
  L5_2 = L1_2 ~= 0
  L3_2.visible = L5_2
  L5_2 = L4_1.instance
  L7_2 = A0_2
  L6_2 = A0_2.get_attempts_info
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = L5_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gems
  L10_2 = A0_2
  L9_2 = A0_2.get_limit_price
  L9_2 = L9_2(L10_2)
  if L8_2 >= L9_2 then
    L10_2 = ""
    if L10_2 then
      goto lbl_56
    end
  end
  L10_2 = L5_1.colors
  L10_2 = L10_2.insufficient
  ::lbl_56::
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["battle_start.buy_exercises"]
  L12_2.amount = L7_2
  L14_2 = L10_2
  L15_2 = L9_2
  L16_2 = "#ffffff"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L12_2.price = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L4_2.caption = L11_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "raid_number_button"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = tostring
  L13_2 = A0_2.raid_count
  L12_2 = L12_2(L13_2)
  L13_2 = "x "
  L14_2 = TRSTR
  L14_2 = L14_2["battle.start.single_raid"]
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.caption = L12_2
end

L11_1.update_chances = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_msg_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["battle.start.exercise_raid_popup_text"]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_collect_stars_MouseButtonPressed = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.check_chances
  L4_2, L5_2 = L4_2(L5_2)
  if not L4_2 and L5_2 == 0 then
    if A2_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_msg_popup
      L8_2 = A2_2
      L9_2 = TRSTR
      L9_2 = L9_2["exercises.no_chance"]
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = false
    return L6_2
  end
  L6_2 = L11_1.baseclass
  L6_2 = L6_2.check_raid
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  return L6_2(L7_2, L8_2, L9_2, L10_2)
end

L11_1.check_raid = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.special_stages
  L4_2 = L3_2
  L3_2 = L3_2.get_exercises_reset_times
  L5_2 = L2_2
  L6_2 = A0_2.stage_def
  L6_2 = L6_2.id
  return L3_2(L4_2, L5_2, L6_2)
end

L11_1.get_portal_reset_times = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_portal_reset_times
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.pricing_system
  L2_2 = L2_2.by_times
  L3_2 = L1_2 + 1
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.exercises_daily_limit
  return L2_2
end

L11_1.get_limit_price = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.reset_cooldown
  L2_2 = {}
  L2_2.category = "exercises"
  L2_2.type = "limits"
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.exercise_id
  L2_2.exercise_id = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.stat
    L3_2 = L2_2
    L2_2 = L2_2.spent
    L4_2 = {}
    L5_2 = L3_1.currency
    L5_2 = L5_2._tostring
    L6_2 = L1_2.currency
    L5_2 = L5_2[L6_2]
    L4_2.currency = L5_2
    L5_2 = L1_2.spent_currency
    L4_2.amount = L5_2
    L5_2 = {}
    L6_2 = "reset_exercises_limits"
    L5_2[1] = L6_2
    L4_2.mechanics = L5_2
    L5_2 = L4_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L6_2 = L3_1.currency
    L6_2 = L6_2._tostring
    L7_2 = L1_2.currency
    L6_2 = L6_2[L7_2]
    L5_2 = L5_2[L6_2]
    L4_2.value = L5_2
    L2_2(L3_2, L4_2)
  end
end

L11_1.reset_exercises_limits = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_chances
  L4_2 = 1
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    if A1_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_msg_popup
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["exercises.no_chance"]
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = false
    return L2_2
  end
  A0_2.accepted = true
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.go_next = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1
  L2_2 = A0_2.stage_def
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L11_1.on_squads_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L3_2 = L2_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L5_2 = A0_2
  L4_2 = A0_2.get_limit_price
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_portal_reset_times
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.buy_exercises_daily_limit
  if L6_2 >= L7_2 then
    L7_2 = L5_2.is_last
    if not L7_2 then
      L7_2 = L5_2.level
      if L7_2 == 0 then
        L7_2 = require
        L8_2 = "window.vip_offer.vip_offer_modal"
        L7_2 = L7_2(L8_2)
        L7_2 = L7_2()
        L9_2 = L7_2
        L8_2 = L7_2.show
        L8_2(L9_2)
      else
        L7_2 = L7_1.need_vip_level
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["actions.need_more_vip_level"]
        L8_2.text = L9_2
        
        function L9_2()
          local L0_3, L1_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.fill_info
          L0_3(L1_3)
        end
        
        L8_2.wait_callback = L9_2
        L7_2(L8_2)
      end
    else
      L7_2 = L6_1.show
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["vip.no_more_attempts"]
      L8_2.text = L9_2
      L7_2(L8_2)
    end
  elseif L3_2 < L4_2 then
    L7_2 = L7_1.need_more_gems
    L8_2 = {}
    
    function L9_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_info
      L0_3(L1_3)
    end
    
    L8_2.wait_callback = L9_2
    L7_2(L8_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.reset_exercises_limits
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.fill_info
    L7_2(L8_2)
  end
end

L11_1.buy_exercises_daily_limit = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.buy_exercises_daily_limit
  L1_2(L2_2)
end

L11_1.on_buy_exercises_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_attempts_info
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L6_1.show
  L4_2 = {}
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["battle_start.buy_exercises.confirmation"]
  L6_2.amount = L2_2
  L8_2 = TRSTR
  L9_2 = "exercise."
  L10_2 = A0_2.stage_def
  L10_2 = L10_2.exercise_id
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L6_2.portal = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.get_limit_price
  L8_2 = L8_2(L9_2)
  L6_2.price = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.text = L5_2
  L5_2 = {}
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_exercises_daily_limit
    L0_3(L1_3)
  end
  
  L5_2.on = L6_2
  L4_2.ok = L5_2
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2.NO
  L5_2.text = L6_2
  L5_2.red = true
  L4_2.cancel = L5_2
  L3_2(L4_2)
end

L11_1.on_add_chances_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L10_1
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2.search_item
  L7_2 = {}
  L8_2 = A0_2.type
  L7_2.type = L8_2
  L8_2 = A0_2.stage_def
  L7_2.stage_def = L8_2
  L8_2 = A0_2.stat_mechanics
  L7_2.stat_mechanics = L8_2
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L11_1.get_raid_rewards_modal = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L4_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.ds
  L6_2 = L6_2.special_stages
  L7_2 = A0_2.data
  L7_2 = L7_2.stage_id
  L6_2 = L6_2[L7_2]
  L8_2 = L6_2
  L7_2 = L6_2.is_active_today
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L11_1.baseclass
    L8_2 = L8_2.do_raid
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = A3_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  else
    L8_2 = assert
    L9_2 = L2_1.special_stages
    L9_2 = L9_2.by_id
    L10_2 = A0_2.data
    L10_2 = L10_2.stage_id
    L9_2 = L9_2[L10_2]
    L8_2 = L8_2(L9_2)
    L9_2 = L6_1.show
    L10_2 = {}
    L11_2 = L5_1.get_exercise_days_string
    L12_2 = L8_2.exercise_id
    L11_2 = L11_2(L12_2)
    L10_2.text = L11_2
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2.OK
    L11_2.text = L12_2
    
    function L12_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L11_2.on = L12_2
    L10_2.ok = L11_2
    L9_2 = L9_2(L10_2)
    A0_2._mb = L9_2
  end
end

L11_1.do_raid = L12_1
return L11_1
