local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.portals_map"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.context"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.exercises.battle_start_islands_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.exercises.exercises_hero_choose_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.inventory.modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.quests.quests_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "scenes.exercise_battle_scene"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "platform.social"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.exercises.exercises_select_level_popup"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L1_1
L19_1 = L19_1(L20_1)
L19_1.is_static_scene = true

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.layers = L2_2
  A0_2.top_layer = nil
  L2_2 = {}
  A0_2.scene_state = L2_2
  A0_2.start_x = 0
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L19_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
end

L19_1._init = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L2_2.name = "ui/portals/scene_gui.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.name = "select_stage_layout"
  L6_2.layout = "ui/portals/portal_stages_popup.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L9_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L2_2 = L2_1
  L3_2 = A0_2.map_defs
  L4_2 = A0_2.map_background
  L5_2 = A0_2.map_image_prefix
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.map = L2_2
  L2_2 = A0_2.map
  L2_2.delegate = A0_2
  A0_2.time = 0
  L3_2 = A0_2
  L2_2 = A0_2.get_day
  L2_2 = L2_2(L3_2)
  A0_2.day = L2_2
  L2_2 = A0_2.map
  L3_2 = A0_2.root_container
  L2_2.root_container = L3_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.present
  L2_2(L3_2)
  L2_2 = L10_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = A0_2.scene_state
  L2_2 = L2_2.is_empty
  if L2_2 then
    L2_2 = ui_event_sound
    L3_2 = "tap_portal"
    L2_2(L3_2)
  end
  L2_2 = L18_1
  L3_2 = A0_2.gui_subitems
  L3_2 = L3_2.select_stage_layout
  L2_2 = L2_2(L3_2)
  A0_2.select_level_gui = L2_2
  L2_2 = A0_2.select_level_gui
  L2_2.scene = A0_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.restore_state
    L2_2(L3_2)
    L2_2 = A1_2.battle_type
    if L2_2 then
      L2_2 = A1_2.battle_type
      if L2_2 == "portals" then
        L3_2 = A0_2
        L2_2 = A0_2.animate_stage_end
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.save_profile_info
  L2_2(L3_2)
end

L19_1.present = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "last_portal_view_time"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = {}
    L2_2 = L3_2
  end
  L3_2 = A0_2.name
  L4_2 = L8_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L2_2[L3_2] = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.set_user_profile_data
  L5_2 = "last_portal_view_time"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L19_1.save_profile_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = L2_2 + L3_2
  L4_2 = L1_2.model
  L4_2 = L4_2.special_stages
  L4_2 = L4_2.day_reset_time
  L4_2 = L4_2()
  L3_2 = L3_2 - L4_2
  L4_2 = L5_1.day_of_time
  L5_2 = L3_2
  return L4_2(L5_2)
end

L19_1.get_day = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.save_profile_info
  L1_2(L2_2)
end

L19_1.discard = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._btns_notification
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L1_2(L2_2)
end

L19_1.update_new = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.heroes_info.heroes_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L19_1.on_heroes_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L19_1.on_items_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L19_1.on_quests_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.guild.guild_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.check_and_show_window
  L2_2()
end

L19_1.on_chat_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reset_selected
  L1_2(L2_2)
end

L19_1.on_select_stage_gui_closed = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L19_1.on_close_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L19_1.on_back_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_level_gui
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_day
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.day
  if L3_2 ~= L2_2 then
    A0_2.day = L2_2
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.update_map
    L3_2(L4_2)
    L3_2 = A0_2.select_level_gui
    L3_2 = L3_2.closed
    if not L3_2 then
      L3_2 = A0_2.select_level_gui
      L4_2 = L3_2
      L3_2 = L3_2.close
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2.time
  L3_2 = L3_2 + A1_2
  A0_2.time = L3_2
  L3_2 = A0_2.time
  if 1 < L3_2 then
    L3_2 = A0_2.time
    L3_2 = L3_2 - 1
    A0_2.time = L3_2
    L3_2 = A0_2._btns_notification
    L4_2 = L3_2
    L3_2 = L3_2.on_update
    L3_2(L4_2)
  end
end

L19_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L16_1.get_stat_data
  L6_2 = A0_2.args
  L6_2 = L6_2.stage_id
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L7_2 = #L7_2
  L6_2.count = L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.spent_energy
  if L1_2 then
    L1_2 = A0_2.spent_energy
    if 0 < L1_2 then
      L1_2 = application
      L1_2 = L1_2.stat
      L2_2 = L1_2
      L1_2 = L1_2.spent
      L3_2 = {}
      L3_2.currency = "energy"
      L4_2 = A0_2.spent_energy
      L3_2.amount = L4_2
      L4_2 = L16_1.get_stat_mechanics
      L5_2 = A0_2.args
      L5_2 = L5_2.stage_id
      L4_2 = L4_2(L5_2)
      L3_2.mechanics = L4_2
      L4_2 = L8_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.resources
      L4_2 = L4_2.energy
      L3_2.value = L4_2
      L1_2(L2_2, L3_2)
    end
  end
end

L19_1.send_start_stat = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.select_level_gui
  L3_2 = L2_2
  L2_2 = L2_2.show_exercise
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L19_1.show_stage_select = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = true
  while L2_2 do
    L2_2 = false
    L3_2 = "islands"
    L4_2 = L12_1
    L5_2 = {}
    L5_2.stage_id = A0_2
    L5_2.search_item = A1_2
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.wait_close
    L5_2(L6_2)
    L5_2 = L4_2.accepted
    if L5_2 then
      L5_2 = L13_1
      L6_2 = L3_2
      L7_2 = {}
      L7_2.stage_id = A0_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.wait_close
      L6_2(L7_2)
      L6_2 = L5_2.accepted
      if L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.get_selected_list
        L6_2 = L6_2(L7_2)
        L7_2 = L7_1.start_exercise_battle
        L8_2 = {}
        L8_2.stage_id = A0_2
        L8_2.heroes = L6_2
        L7_2 = L7_2(L8_2)
        L8_2 = L8_1.instance
        L9_2 = L8_2
        L8_2 = L8_2.execute
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = L19_1.send_start_stat
          L9_2 = L7_2
          L8_2(L9_2)
          L8_2 = L17_1.send_gameplay_event
          if L8_2 then
            L8_2 = L17_1.send_gameplay_event
            L9_2 = "start"
            L8_2(L9_2)
          end
          L8_2 = L6_1
          L9_2 = L8_2
          L8_2 = L8_2.present
          L10_2 = L16_1.name
          L11_2 = {}
          L11_2.stage_id = A0_2
          L11_2.heroes = L6_2
          L11_2.type = L3_2
          L11_2.search_item = A1_2
          L8_2(L9_2, L10_2, L11_2)
          return
        else
          L8_2 = log
          L8_2 = L8_2.info
          L9_2 = "failed start stage"
          L8_2(L9_2)
        end
      else
        L6_2 = L5_2.back_pressed
        if L6_2 then
          L2_2 = true
        end
      end
    else
      return
    end
  end
end

L19_1.start_battle = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.store_state
  L3_2(L4_2)
  L3_2 = L3_1.exercises
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L4_2.id = A1_2
  L5_2 = L3_2.ui_rewards
  L4_2.ui_rewards = L5_2
  L5_2 = L4_1.exercises_group
  L5_2 = L5_2._tostring
  L6_2 = L3_2.group
  L5_2 = L5_2[L6_2]
  L4_2.exercises_group = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.start_battle
    L1_3 = A2_2
    L2_3 = nil
    L0_3(L1_3, L2_3)
    L0_3 = L8_1.instance
    L2_3 = L0_3
    L1_3 = L0_3.server_time
    L1_3 = L1_3(L2_3)
    L2_3 = L0_3.model
    L2_3 = L2_3.special_stages
    L3_3 = A2_2
    L2_3 = L2_3[L3_3]
    L3_3 = A0_2.select_level_gui
    L3_3 = L3_3.closed
    if not L3_3 then
      L4_3 = L2_3
      L3_3 = L2_3.is_active_today
      L5_3 = L1_3
      L3_3 = L3_3(L4_3, L5_3)
      if not L3_3 then
        L3_3 = A0_2.select_level_gui
        L4_3 = L3_3
        L3_3 = L3_3.close
        L3_3(L4_3)
      else
        L4_3 = L2_3
        L3_3 = L2_3.get_lost_chances
        L5_3 = L1_3
        L3_3 = L3_3(L4_3, L5_3)
        if L3_3 == 0 then
          L3_3 = A0_2.select_level_gui
          L4_3 = L3_3
          L3_3 = L3_3.update_current
          L3_3(L4_3)
        end
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L19_1.on_level_selected = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.rewards
  if L2_2 then
    L2_2 = L10_1.drop_items
    L3_2 = A1_2.rewards
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.select_level_gui
  L2_2 = L2_2.closed
  if L2_2 then
    return
  end
  L2_2 = A1_2.stars
  if not L2_2 then
    L2_2 = A0_2.select_level_gui
    L3_2 = L2_2
    L2_2 = L2_2.update_current
    L4_2 = A1_2.stage_id
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.select_level_gui
  L3_2 = L2_2
  L2_2 = L2_2.get_stage_stars
  L4_2 = A1_2.stage_id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2.select_level_gui
    L4_2 = L3_2
    L3_2 = L3_2.update_current
    L5_2 = A1_2.stage_id
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2.stars
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.new
    L11_2 = {}
    L12_2 = Sandbox
    L12_2 = L12_2.Sprite
    L12_2 = L12_2()
    L13_2 = images
    L13_2 = L13_2.icons
    L13_2 = L13_2.star
    L11_2.Image = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_2[L8_2]
    L12_2 = L2_2[L8_2]
    if not L12_2 then
      return
    end
    L12_2 = L11_2.enabled
    if not L12_2 then
      L12_2 = L11_1.play
      L13_2 = {}
      L13_2.modal = A0_2
      L13_2.count = 1
      L13_2.highligt_show = true
      L13_2.delay = L4_2
      L13_2.object = L10_2
      L13_2.start_scale = 2
      L13_2.start_pos = L9_2
      L14_2 = L10_1.absolute_center
      L15_2 = L11_2
      L14_2 = L14_2(L15_2)
      L13_2.end_pos = L14_2
      L14_2 = {}
      L15_2 = -100
      L16_2 = 100
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.delta = L14_2
      L13_2.time = 1
      L13_2.hide_time = 0.1
      
      function L14_2()
        local L0_3, L1_3
        L0_3 = L3_2
        L0_3 = L0_3 - 1
        L3_2 = L0_3
        L11_2.enabled = true
        L0_3 = ui_event_sound
        L1_3 = "snd_hit_punch_2"
        L0_3(L1_3)
      end
      
      L13_2.on_end = L14_2
      L12_2(L13_2)
      L4_2 = L4_2 + 0.2
      L3_2 = L3_2 + 1
    end
  end
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L3_2
      if L0_3 == 0 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.select_level_gui
    L1_3 = L0_3
    L0_3 = L0_3.update_current
    L2_3 = A1_2.stage_id
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
end

L19_1.animate_stage_end = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene_state
  L1_2.popup = nil
  L1_2 = A0_2.select_level_gui
  L1_2 = L1_2.closed
  if not L1_2 then
    L1_2 = A0_2.scene_state
    L2_2 = {}
    L1_2.popup = L2_2
    L1_2 = A0_2.select_level_gui
    L2_2 = L1_2
    L1_2 = L1_2.store_state
    L3_2 = A0_2.scene_state
    L3_2 = L3_2.popup
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.scene_state
    L2_2 = A0_2.select_level_gui
    L2_2 = L2_2.exercise_id
    L1_2.exercise_id = L2_2
  end
end

L19_1.store_state = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.scene_state
  L1_2 = L1_2.exercise_id
  if not L1_2 then
    return
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_selected
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_stage_select
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_level_gui
  L3_2 = L2_2
  L2_2 = L2_2.restore_state
  L4_2 = A0_2.scene_state
  L4_2 = L4_2.popup
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L19_1.restore_state = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = A0_2.select_level_gui
  L2_2 = L2_2.closed
  if not L2_2 then
    L2_2 = ipairs
    L3_2 = A1_2 or L3_2
    if not A1_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.name
      if L7_2 == "team_level_up" then
        L7_2 = A0_2.select_level_gui
        L8_2 = L7_2
        L7_2 = L7_2.update_current
        L7_2(L8_2)
        break
      end
    end
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L19_1.process_events = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.select_level_gui
  L2_2 = L2_2.closed
  if not L2_2 then
    L2_2 = A0_2.select_level_gui
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L19_1.on_back_pressed = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L19_1.on_screen_resize = L20_1
return L19_1
