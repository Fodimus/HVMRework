local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.resource_drop_label"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "map.titans.pve_map"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.titans.pve.hero_choose_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.titans.pve.titans_choose_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.titans.pve.common_battle_start_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.titans.pve.boss_battle_start_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans.pve.titans_battle_start_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.titans.pve.select_complexity_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "scenes.titans_pve_battle_scene"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.titans.season_info.quest_pve_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.titans.season_info.top_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "utils.time"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.actions"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.message_box"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.heroes_info.heroes_info_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.inventory.modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "model.defs"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "scenes.titans_home_scene"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "window.titans.complexity_trophy_road"
L26_1 = L26_1(L27_1)
L27_1 = L0_1.class
L28_1 = L1_1
L27_1 = L27_1(L28_1)
L27_1.name = "TitansPveScene"
L27_1.is_static_scene = true
L27_1.one_on_stack = true
L28_1 = L25_1.update_actions
L27_1.update_actions = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/titans/pve_scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/titans/trophy_road_scene.layout"
  L6_2 = {}
  L6_2.container = "buttons"
  L6_2.layout = "ui/titans/scene_buttons.layout"
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/titans/complexity_road_scene.layout"
  L8_2 = {}
  L8_2.container = "_Main"
  L8_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  A0_2.time = 0
  L3_2 = A0_2
  L2_2 = A0_2.setup_scene_popup
  L2_2(L3_2)
end

L27_1._init = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L27_1
  L1_2(L2_2, L3_2)
end

L27_1.setup_scene_popup = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1
  L2_2 = A0_2.season_id
  return L1_2(L2_2)
end

L27_1.create_map = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.instance
  if A1_2 then
    L3_2 = A1_2.season_id
    if L3_2 then
      goto lbl_16
    end
  end
  L3_2 = L2_2.model
  L3_2 = L3_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.get_active_season
  L3_2 = L3_2(L4_2)
  ::lbl_16::
  A0_2.season_id = L3_2
  L3_2 = A0_2.season_id
  if not L3_2 then
    L3_2 = L11_1
    L4_2 = L3_2
    L3_2 = L3_2.pop_current
    L3_2(L4_2)
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_user_profile_data
  L5_2 = "last_titans_complexity"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = L6_1.titans_pve_complexity
    L3_2 = L3_2.easy
  end
  if A1_2 then
    L4_2 = A1_2.complexity
    if L4_2 then
      goto lbl_37
    end
  end
  L4_2 = L3_2
  ::lbl_37::
  A0_2.complexity = L4_2
  if A1_2 then
    L4_2 = A1_2.map
    if L4_2 then
      goto lbl_45
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.create_map
  L4_2 = L4_2(L5_2)
  ::lbl_45::
  A0_2.map = L4_2
  L4_2 = A0_2.map
  L4_2.delegate = A0_2
  L4_2 = A0_2.map
  L5_2 = A0_2.root_container
  L4_2.root_container = L5_2
  L4_2 = A0_2.root_thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2.map
  L6_2 = L6_2.thread
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.map
  L5_2 = L4_2
  L4_2 = L4_2.present
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.setup_mouse_handling
  L5_2 = A0_2.gui
  L6_2 = A0_2.map
  L4_2(L5_2, L6_2)
  A0_2.time = 0
  L5_2 = A0_2
  L4_2 = A0_2.update_complexity_btn
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_resources
  L4_2(L5_2)
  L4_2 = L20_1.create_notification_helper
  L5_2 = A0_2.gui
  L6_2 = {}
  L7_2 = "heroes"
  L8_2 = "items"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._btns_notification = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_new
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_trophy_road_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_progress_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_complexity_road
  L4_2(L5_2)
  L4_2 = {}
  A0_2._special_actions = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_actions
  L4_2(L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.set_user_profile_data
  L6_2 = "last_titans_season"
  L7_2 = A0_2.season_id
  L4_2(L5_2, L6_2, L7_2)
  if A1_2 then
    L4_2 = A1_2.do_show_wnd_action
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.do_show_wnd_action
      L6_2 = A1_2.do_show_wnd_action
      L4_2(L5_2, L6_2)
    end
  end
end

L27_1.present = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attack_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.titan_attack_label = L1_2
  L1_2 = L20_1.configure_titans_attack_label
  L2_2 = A0_2.titan_attack_label
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.titan_trophy_label = L1_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.titans_coins_label = L1_2
end

L27_1.setup_resources = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._btns_notification
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "quests"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L17_1.get_notifications
  L2_2 = L2_2()
  L1_2.visible = L2_2
end

L27_1.update_new = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
  end
  L2_2 = A0_2._animate_road_thread
  if L2_2 then
    L2_2 = A0_2._animate_road_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L27_1.update = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_actions
  L1_2(L2_2)
end

L27_1.update_gui = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_resourses
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_trophy_road_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_progress_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_complexity_road
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
end

L27_1.process_events = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_trophy_road_panel
  L1_2(L2_2)
end

L27_1.on_take_trophy = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.titan_attack_label
  if L1_2 then
    L1_2 = A0_2.titan_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L27_1.update_resourses = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.titan_attack_label
  if L1_2 then
    L1_2 = A0_2.titan_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.titan_trophy_label
  if L1_2 then
    L1_2 = A0_2.titan_trophy_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.titans_coins_label
  if L1_2 then
    L1_2 = A0_2.titans_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L27_1.discard = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L27_1.on_close_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene
  L1_2(L2_2)
end

L27_1.on_back_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.is_visible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.notification_popup
      L2_2 = L1_2
      L1_2 = L1_2.hide
      L1_2(L2_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_back_allowed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L27_1.on_back_pressed = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L27_1.baseclass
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
  L2_2 = A0_2
  L1_2 = A0_2.update_complexity_road
  L1_2(L2_2)
end

L27_1.on_screen_resize = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L4_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L27_1.show_popup = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.pve_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L27_1.pve_is_active = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.pve_is_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2._opponent_def
  if not L2_2 then
    return
  end
  L2_2 = A1_2._opponent_def
  L2_2 = L2_2.type
  L3_2 = L6_1.titans_map_point_type
  L3_2 = L3_2._tostring
  L3_2 = L3_2[L2_2]
  L4_2 = "on_"
  L5_2 = L3_2
  L6_2 = "_opponent_clicked"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = A0_2[L4_2]
  if not L5_2 then
    return
  end
  L5_2 = A0_2[L4_2]
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L27_1.on_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2._opponent_def
  L2_2 = L2_2.id
  L3_2 = L5_1.instance
  L4_2 = L3_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_opponent
  L6_2 = L2_2
  L7_2 = A0_2.complexity
  L8_2 = A0_2.season_id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L12_1
    L1_3 = L4_2
    L2_3 = A0_2
    L3_3 = A1_2._def
    L3_3 = L3_3.id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L9_1
      L2_3 = A1_2.opponent_model
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted
      if L2_3 then
        L3_3 = L1_3
        L2_3 = L1_3.get_selected_list
        L2_3 = L2_3(L3_3)
        L3_3 = L7_1.start_titans_pve_battle
        L4_3 = {}
        L4_3.heroes = L2_3
        L5_3 = L2_2
        L4_3.opponent_id = L5_3
        L5_3 = A0_2.complexity
        L4_3.complexity = L5_3
        L3_3 = L3_3(L4_3)
        L4_3 = L5_1.instance
        L5_3 = L4_3
        L4_3 = L4_3.execute
        L6_3 = L3_3
        L4_3 = L4_3(L5_3, L6_3)
        if L4_3 then
          L4_3 = L16_1.send_start_stat
          L5_3 = L3_3
          L4_3(L5_3)
          L4_3 = L11_1
          L5_3 = L4_3
          L4_3 = L4_3.present
          L6_3 = L16_1.name
          L7_3 = {}
          L7_3.units = L2_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_start_at
          L7_3.start_at = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_id
          L7_3.battle_id = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_complexity
          L7_3.complexity = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_opponent_id
          L7_3.opponent_id = L8_3
          L8_3 = L4_2
          L7_3.opponent = L8_3
          L4_3(L5_3, L6_3, L7_3)
        else
          L4_3 = log
          L4_3 = L4_3.info
          L5_3 = "failed start paragon battle"
          L4_3(L5_3)
        end
      end
    else
      L1_3 = L0_3._show_preview
      if L1_3 then
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.move_to_zone
        L3_3 = L0_3._show_preview
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L27_1.on_common_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_common_opponent_clicked
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L27_1.on_security_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_common_opponent_clicked
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L27_1.on_guard_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2._opponent_def
  L2_2 = L2_2.id
  L3_2 = L5_1.instance
  L4_2 = L3_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_opponent
  L6_2 = L2_2
  L7_2 = A0_2.complexity
  L8_2 = A0_2.season_id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L13_1
    L1_3 = L4_2
    L2_3 = A0_2
    L3_3 = A1_2._def
    L3_3 = L3_3.id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L9_1
      L2_3 = A1_2.opponent_model
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted
      if L2_3 then
        L3_3 = L1_3
        L2_3 = L1_3.get_selected_list
        L2_3 = L2_3(L3_3)
        L3_3 = L7_1.start_titans_pve_battle
        L4_3 = {}
        L4_3.heroes = L2_3
        L5_3 = L2_2
        L4_3.opponent_id = L5_3
        L5_3 = A0_2.complexity
        L4_3.complexity = L5_3
        L3_3 = L3_3(L4_3)
        L4_3 = L5_1.instance
        L5_3 = L4_3
        L4_3 = L4_3.execute
        L6_3 = L3_3
        L4_3 = L4_3(L5_3, L6_3)
        if L4_3 then
          L4_3 = L16_1.send_start_stat
          L5_3 = L3_3
          L4_3(L5_3)
          L4_3 = L11_1
          L5_3 = L4_3
          L4_3 = L4_3.present
          L6_3 = L16_1.name
          L7_3 = {}
          L7_3.units = L2_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_start_at
          L7_3.start_at = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_id
          L7_3.battle_id = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_complexity
          L7_3.complexity = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_opponent_id
          L7_3.opponent_id = L8_3
          L8_3 = L4_2
          L7_3.opponent = L8_3
          L4_3(L5_3, L6_3, L7_3)
        else
          L4_3 = log
          L4_3 = L4_3.info
          L5_3 = "failed start paragon battle"
          L4_3(L5_3)
        end
      end
    else
      L1_3 = L0_3._show_preview
      if L1_3 then
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.move_to_zone
        L3_3 = L0_3._show_preview
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L27_1.on_double_boss_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2._opponent_def
  L2_2 = L2_2.id
  L3_2 = L5_1.instance
  L4_2 = L3_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_opponent
  L6_2 = L2_2
  L7_2 = A0_2.complexity
  L8_2 = A0_2.season_id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L14_1
    L1_3 = L4_2
    L2_3 = A0_2
    L3_3 = A1_2._def
    L3_3 = L3_3.id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L10_1
      L2_3 = A1_2.opponent_model
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted
      if L2_3 then
        L3_3 = L1_3
        L2_3 = L1_3.get_selected_list
        L2_3 = L2_3(L3_3)
        L3_3 = L7_1.start_titans_pve_battle
        L4_3 = {}
        L4_3.heroes = L2_3
        L5_3 = L2_2
        L4_3.opponent_id = L5_3
        L5_3 = A0_2.complexity
        L4_3.complexity = L5_3
        L3_3 = L3_3(L4_3)
        L4_3 = L5_1.instance
        L5_3 = L4_3
        L4_3 = L4_3.execute
        L6_3 = L3_3
        L4_3 = L4_3(L5_3, L6_3)
        if L4_3 then
          L4_3 = L16_1.send_start_stat
          L5_3 = L3_3
          L4_3(L5_3)
          L4_3 = L11_1
          L5_3 = L4_3
          L4_3 = L4_3.present
          L6_3 = L16_1.name
          L7_3 = {}
          L7_3.units = L2_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_start_at
          L7_3.start_at = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_id
          L7_3.battle_id = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_complexity
          L7_3.complexity = L8_3
          L8_3 = L3_3.battle_data
          L8_3 = L8_3.battle_opponent_id
          L7_3.opponent_id = L8_3
          L8_3 = L4_2
          L7_3.opponent = L8_3
          L4_3(L5_3, L6_3, L7_3)
        else
          L4_3 = log
          L4_3 = L4_3.info
          L5_3 = "failed start paragon battle"
          L4_3(L5_3)
        end
      end
    else
      L1_3 = L0_3._show_preview
      if L1_3 then
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.move_to_zone
        L3_3 = L0_3._show_preview
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L27_1.on_titans_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_titans_opponent_clicked
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L27_1.on_main_boss_opponent_clicked = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L15_1
    L1_3 = A0_2.complexity
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.complexity
    L2_3 = A0_2.complexity
    if L1_3 ~= L2_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.change_complexity
      L3_3 = L0_3.complexity
      L1_3(L2_3, L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L27_1.on_choose_complexity_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_pve_road
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_road_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "red_dot"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.has_avail_trophy_reward
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.visible = L5_2
end

L27_1.check_trophy_road_reward = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_transition
    L2_3 = application
    L2_3 = L2_3.app
    L3_3 = L2_3
    L2_3 = L2_3.RenderScreen
    L2_3 = L2_3(L3_3)
    L3_3 = {}
    L4_3 = application
    L4_3 = L4_3.size
    L4_3 = L4_3.width
    L4_3 = L4_3 / 2
    L5_3 = application
    L5_3 = L5_3.size
    L5_3 = L5_3.height
    L5_3 = L5_3 / 2
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L0_1.pause
    L1_3 = 0.3
    L0_3(L1_3)
    L0_3 = A1_2
    A0_2.complexity = L0_3
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.update_map
    L0_3(L1_3)
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.show_last_point
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_complexity_btn
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_progress_panel
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_complexity_road
    L0_3(L1_3)
    L0_3 = L5_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.set_user_profile_data
    L2_3 = "last_titans_complexity"
    L3_3 = A0_2.complexity
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L0_1.pause
    L1_3 = 0.3
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L27_1.change_complexity = L28_1

function L28_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L27_1.lock = L28_1

function L28_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L27_1.unlock = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = TRSTR
  L2_2 = "titans_pve.complexity."
  L3_2 = A0_2.complexity
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "choose_complexity"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["titans_pve.complexity"]
  L4_2.name = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L27_1.update_complexity_btn = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.titans_pve
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if L6_2 then
    L6_2 = A0_2.season_id
    if L6_2 then
      L6_2 = A0_2.season_id
      L7_2 = L5_2.current_season
      L7_2 = L7_2.id
      if L6_2 == L7_2 then
        goto lbl_32
      end
    end
  end
  L6_2 = TRSTR
  L6_2 = L6_2["clanwar.wnd.timer_complete"]
  L2_2.caption = L6_2
  do return end
  ::lbl_32::
  L6_2 = L5_2.end_at
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L6_2 or L7_2
  if not L6_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 - L4_2
  if L7_2 < 0 then
    L7_2 = 0
  end
  L8_2 = L19_1.timediff_tostring
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L2_2.caption = L8_2
end

L27_1.update_timer = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.titan_attack
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["titan_attack.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_attack_panel_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L20_1.add_titan_attack
  L2_2()
end

L27_1.on_add_attack_button_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.titan_trophy
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["titan_trophy.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_trophy_panel_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.titans_coins
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["titans_coins.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_coins_panel_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._animate_road_thread
  if L1_2 then
    A0_2._animate_road_thread = nil
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_pve_road
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_road_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "titans_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/titans/titans_progress.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = L1_2
  L4_2 = L1_2.is_active
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L3_2.visible = true
    L5_2 = L1_2
    L4_2 = L1_2.get_trophy_next_reward
    L6_2 = L2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L7_2 = L1_2
      L6_2 = L1_2.get_rewards_by_target
      L8_2 = L4_2.progress_target
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = nil
      L8_2 = ipairs
      L9_2 = L6_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        if L12_2 ~= L4_2 then
          L7_2 = L12_2
          break
        end
      end
      L9_2 = L1_2
      L8_2 = L1_2.get_current_progress
      L8_2 = L8_2(L9_2)
      L9_2 = L5_2 or L9_2
      if not L5_2 then
        L9_2 = 0
      end
      L10_2 = L4_2.progress_target
      L12_2 = A0_2
      L11_2 = A0_2.fill_trophy_progress
      L13_2 = L8_2
      L14_2 = L9_2
      L15_2 = L10_2
      L11_2(L12_2, L13_2, L14_2, L15_2)
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = "reward_container"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = A0_2
      L12_2 = A0_2.fill_trophy_reward
      L14_2 = L11_2
      L15_2 = L4_2
      L12_2(L13_2, L14_2, L15_2)
      if L7_2 then
        L13_2 = L3_2
        L12_2 = L3_2.findWidget
        L14_2 = "reward_container_2"
        L12_2 = L12_2(L13_2, L14_2)
        L14_2 = A0_2
        L13_2 = A0_2.fill_trophy_reward
        L15_2 = L12_2
        L16_2 = L7_2
        L13_2(L14_2, L15_2, L16_2)
      end
      L13_2 = L3_2
      L12_2 = L3_2.findWidget
      L14_2 = "red_dot"
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L1_2
      L13_2 = L1_2.has_avail_trophy_reward
      L15_2 = L2_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.visible = L13_2
      L12_2 = {}
      L12_2.progress = L8_2
      L12_2.start = L9_2
      L12_2.finish = L10_2
      A0_2.trophy_road_cache = L12_2
    end
  else
    L3_2.visible = false
  end
end

L27_1.setup_trophy_road_panel = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "trophy_road_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A3_2 - A2_2
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "full_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.progressRange = L5_2
  L7_2 = A1_2 - A2_2
  L6_2.progressPosition = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L9_2 = " / "
  L10_2 = A3_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
end

L27_1.fill_trophy_progress = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L5_1.instance
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.titans_pve_road
  L6_2 = L3_2.model
  L6_2 = L6_2.titans_pve
  L7_2 = require
  L8_2 = "ui.rewards_fill"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.prepear_reward_data
  L9_2 = A2_2
  L8_2 = L8_2(L9_2)
  L9_2 = A2_2.progress_target
  L8_2.progress = L9_2
  L9_2 = A2_2.donate_id
  L8_2.donate_id = L9_2
  L9_2 = A2_2.id
  L8_2.item_id = L9_2
  L9_2 = A2_2.reward_id
  L8_2.id = L9_2
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/titans/icon_pass.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2.donate_id
  if L10_2 then
    L10_2 = L8_2.donate_id
    L11_2 = L24_1.titans_settings
    L11_2 = L11_2.advanced_pass_donate_id
    if L10_2 == L11_2 then
      L10_2 = application
      L10_2 = L10_2.resources
      L11_2 = L10_2
      L10_2 = L10_2.GetDelayedImage
      L12_2 = "gamedata/art/titans/icon_pass_advanced.nxi"
      L10_2 = L10_2(L11_2, L12_2)
      L9_2 = L10_2
    end
  end
  L10_2 = L8_2.donate_id
  if L10_2 then
    L11_2 = L6_2
    L10_2 = L6_2.has_pass
    L12_2 = L4_2
    L13_2 = L8_2.donate_id
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L9_2 = nil
    end
  end
  L10_2 = {}
  L10_2.is_small = true
  L11_2 = L8_2.donate_id
  L10_2.is_donate = L11_2
  L12_2 = L5_2
  L11_2 = L5_2.is_trophy_reward_taken
  L13_2 = L8_2.item_id
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.disabled = L11_2
  L10_2.badge = L9_2
  L11_2 = L7_2.fill_event_reward
  L12_2 = A1_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2(L12_2, L13_2, L14_2)
end

L27_1.fill_trophy_reward = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.titans.trophy_road_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L27_1.on_trophy_road_panel_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.trophy_road_cache
  if not L1_2 then
    return
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_pve_road
  L2_2 = A0_2.trophy_road_cache
  L4_2 = L1_2
  L3_2 = L1_2.get_current_progress
  L3_2 = L3_2(L4_2)
  L2_2.target = L3_2
  L2_2 = A0_2._animate_road_thread
  if L2_2 then
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2.gui
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "trophy_road_panel"
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.findWidget
    L3_3 = "full_progress"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A0_2.trophy_road_cache
    L2_3 = L2_3.target
    L3_3 = A0_2.trophy_road_cache
    L3_3 = L3_3.progress
    L2_3 = L2_3 - L3_3
    while true do
      L3_3 = A0_2.trophy_road_cache
      L3_3 = L3_3.progress
      L4_3 = A0_2.trophy_road_cache
      L4_3 = L4_3.target
      if not (L3_3 < L4_3) then
        break
      end
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3 = L3_3()
      L4_3 = math
      L4_3 = L4_3.max
      L5_3 = L2_3 * L3_3
      L6_3 = 1
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = A0_2.trophy_road_cache
      L6_3 = A0_2.trophy_road_cache
      L6_3 = L6_3.progress
      L6_3 = L6_3 + L4_3
      L5_3.progress = L6_3
      L5_3 = A0_2.trophy_road_cache
      L5_3 = L5_3.progress
      L6_3 = A0_2.trophy_road_cache
      L6_3 = L6_3.progress
      if L5_3 > L6_3 then
        L5_3 = A0_2.trophy_road_cache
        L6_3 = A0_2.trophy_road_cache
        L6_3 = L6_3.progress
        L5_3.progress = L6_3
      end
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.fill_trophy_progress
      L7_3 = A0_2.trophy_road_cache
      L7_3 = L7_3.progress
      L8_3 = A0_2.trophy_road_cache
      L8_3 = L8_3.start
      L9_3 = A0_2.trophy_road_cache
      L9_3 = L9_3.finish
      L5_3(L6_3, L7_3, L8_3, L9_3)
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_trophy_road_panel
    L3_3(L4_3)
    A0_2._animate_road_thread = nil
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._animate_road_thread = L2_2
end

L27_1.do_update_trophy_road = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.same_season
  L5_2 = A0_2.season_id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L27_1.check_active = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L21_1.show_and_wait
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["titans_pve.completed.mb.title"]
    L1_3.caption = L2_3
    L2_3 = TRSTR
    L2_3 = L2_3["titans_pve.completed.mb.text"]
    L1_3.text = L2_3
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3.exit
    L2_3.text = L3_3
    L1_3.ok = L2_3
    L0_3(L1_3)
    L0_3 = L11_1
    L1_3 = L0_3
    L0_3 = L0_3.pop_current
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L27_1.on_titans_pve_reset = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L17_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L27_1.on_quests_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L22_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_heroes_MouseButtonClick = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_items_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L18_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L27_1.on_rating_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  return A1_2
end

L27_1.transition_effect = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.get_complexity_progress
  L3_2 = A0_2.complexity
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "progress_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.progressRange = L1_2
  L4_2.progressPosition = L2_2
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "progress_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["stage_multi_raid.progress"]
  L7_2.curr = L2_2
  L7_2.max = L1_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
end

L27_1.update_progress_panel = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_complexity_road
  L4_2 = A0_2.complexity
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "complexity_road_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "progress_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = 112
    L7_2 = 38
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = A0_2.gui
    L6_2 = L6_2.width
    L6_2 = L6_2 - 112
    L6_2 = L6_2 - 4
    L7_2 = L3_2.top
    L7_2 = L7_2 + 10
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "progress"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "choose_complexity"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = 6
    L8_2 = 6
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
    L3_2.visible = true
    L5_2 = L26_1
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    A0_2.complexity_road = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.update_complexity_road
    L5_2(L6_2)
  end
end

L27_1.setup_complexity_road = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.complexity_road
  if not L1_2 then
    return
  end
  L1_2 = A0_2.complexity_road
  L2_2 = L1_2
  L1_2 = L1_2.set_complexity
  L3_2 = A0_2.complexity
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.complexity_road
  L2_2 = L1_2
  L1_2 = L1_2.update_data
  L1_2(L2_2)
end

L27_1.update_complexity_road = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 or A1_2 < 1 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "low_actions_place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 6
    L5_2 = 72
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  else
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "low_actions_place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 6
    L5_2 = 126
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  end
end

L27_1.align_actions_place = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.titans.season_info.rules"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L27_1.on_rules_MouseButtonClick = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  if L2_2 then
    L2_2 = A0_2[A1_2]
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L27_1.do_show_wnd_action = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_trophy_road_panel_MouseButtonClick
  L1_2(L2_2)
end

L27_1.show_road_modal = L28_1
return L27_1
