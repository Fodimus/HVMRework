local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.resource_drop_label"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "map.hero_event.he_map"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.hero_event.hero_choose_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.hero_event.inventory_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.defs"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.hero_event.common_battle_start_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "scenes.hero_event_battle_scene"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.actions.hero_event.reset_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.actions.hero_event.complete_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.hero_event.need_team_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.actions.special_actions"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.actions.hero_event.mercenary_setup_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.actions.hero_event.top_modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.progress_updater"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "ui.message_box"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "battle.resources_loader"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "window.actions.hero_event.tutorial_modal"
L24_1 = L24_1(L25_1)
L25_1 = L0_1.class
L26_1 = L1_1
L25_1 = L25_1(L26_1)
L25_1.name = "HeroEventScene"
L25_1.one_on_stack = true
L25_1.is_static_scene = true
L26_1 = true

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/actions/hero_event/scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "road_container"
  L5_2.layout = "ui/actions/hero_event/trophy_road_scene.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L25_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.map_units = nil
  A0_2.scene_state = L2_2
end

L25_1._init = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L5_2 = L3_2
  L4_2 = L3_2.get_season_def
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.reskin
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = "common"
  ::lbl_13::
  A0_2.reskin = L5_2
  if L4_2 then
    L5_2 = L4_2.presale_reskin
    if L5_2 then
      goto lbl_20
    end
  end
  L5_2 = "common"
  ::lbl_20::
  A0_2.icon_reskin = ""
  if L5_2 ~= "common" then
    L6_2 = "_"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    A0_2.icon_reskin = L6_2
  end
  if A1_2 then
    L6_2 = A1_2.preload
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.do_preload
      L6_2(L7_2)
    end
  end
  L6_2 = L25_1.baseclass
  L6_2 = L6_2.present
  L7_2 = A0_2
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.check_active
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = L11_1
    L7_2 = L6_2
    L6_2 = L6_2.pop_current
    L6_2(L7_2)
    return
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.hero_event_enemy_map
  L7_2 = L6_2
  L6_2 = L6_2.get_current_level
  L6_2 = L6_2(L7_2)
  A0_2.map_level = L6_2
  L6_2 = L2_2.model
  L6_2 = L6_2.hero_event_enemy_map
  L7_2 = L6_2
  L6_2 = L6_2.get_next_map_level
  L6_2 = L6_2(L7_2)
  A0_2.map_next_level = L6_2
  A0_2.time = 0
  L6_2 = L4_1
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "attack_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.he_attack_label = L6_2
  L6_2 = L5_1.configure_he_attack_label
  L7_2 = A0_2.he_attack_label
  L6_2(L7_2)
  L6_2 = L4_1
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "coins_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.he_coins_label = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.load_map
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.on_screen_resize
  L6_2(L7_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "top_buttons"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "level_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/hero_event/complexity_icon.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "step_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/hero_event/map_step_icon.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.update_gui
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_new
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_team_panel
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_trophy_road_panel
  L7_2(L8_2)
  L7_2 = L6_1
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/common/baloon_title.layout"
  L11_2 = ""
  L12_2 = A0_2.gui
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  L9_2 = {}
  L9_2.resizable = true
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.notification_popup = L7_2
  L7_2 = {}
  A0_2._special_actions = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.update_actions
  L7_2(L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.is_developer
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A0_2.gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "btn_test"
    L7_2 = L7_2(L8_2, L9_2)
    A0_2.test_mod = 0
    L7_2.visible = true
    L7_2.caption = "test mod OFF"
  end
  L8_2 = A0_2
  L7_2 = A0_2.setup_music
  L9_2 = true
  L7_2(L8_2, L9_2)
  if A1_2 then
    L7_2 = A1_2.show_trophy_road
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.on_trophy_road_panel_MouseButtonClick
      L9_2 = nil
      L7_2(L8_2, L9_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.show_info_modals
  L7_2(L8_2)
end

L25_1.present = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.need_show_tutorial
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L24_1
      L0_3 = L0_3()
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_team_panel_MouseButtonClick
      L3_3 = nil
      L1_3(L2_3, L3_3)
    end
    
    L2_2(L3_2, L4_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_need_team_message
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_map_completed
    L4_2 = data
    L2_2(L3_2, L4_2)
  end
end

L25_1.show_info_modals = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1
  L2_2 = L2_2()
  A0_2.map = L2_2
  L2_2 = A0_2.map
  L2_2.delegate = A0_2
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
  L4_2 = A0_2.scene_state
  L4_2 = L4_2.map_units
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L8_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
end

L25_1.load_map = L27_1

function L27_1(A0_2)
  local L1_2
end

L25_1.update_new = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "team_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "setup_team_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_widget"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_user_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  L5_2 = not L5_2
  L5_2 = not L5_2
  L6_2 = not L5_2
  L2_2.visible = L6_2
  L3_2.visible = L5_2
  L1_2.inheritsPick = L5_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "hire_setup"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L5_2
  L8_2 = A0_2
  L7_2 = A0_2.update_level_lable
  L7_2(L8_2)
end

L25_1.update_gui = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.he_attack_label
  if L1_2 then
    L1_2 = A0_2.he_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.he_coins_label
  if L1_2 then
    L1_2 = A0_2.he_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.my_team_panel
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.my_team_panel
    L3_2 = L3_2.root
    L1_2(L2_2, L3_2)
    A0_2.my_team_panel = nil
  end
  L1_2 = A0_2.trophy_road_updater
  if L1_2 then
    A0_2.trophy_road_updater = nil
  end
  L1_2 = A0_2.point_popup
  if L1_2 then
    L1_2 = A0_2.point_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.point_popup = nil
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_music
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L25_1.discard = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_actions
    L2_2(L3_2)
  end
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.trophy_road_updater
  if L2_2 then
    L2_2 = A0_2.trophy_road_updater
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_start_transition
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
end

L25_1.update = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_team_panel
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_trophy_road_panel
    L2_2(L3_2)
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.reload_map
    L2_2(L3_2)
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update_command
    L2_2(L3_2)
  end
end

L25_1.process_events = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.he_attack_label
  if L1_2 then
    L1_2 = A0_2.he_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L25_1.update_attack_in_time = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1
  L2_2 = nil
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L25_1.on_he_items_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L25_1.on_close_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L25_1.on_back_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L25_1.baseclass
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
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_buttons"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L2_2 = L2_2.width
  L3_2 = L1_2.width
  L2_2 = L2_2 - L3_2
  L2_2 = L2_2 * 0.5
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "road_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.left
  L5_2 = L3_2.width
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 + 2
  if L2_2 < L4_2 then
    L2_2 = L4_2
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L2_2
  L7_2 = L1_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.position = L5_2
end

L25_1.on_screen_resize = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L5_1.add_he_attack
  L2_2()
end

L25_1.on_add_attack_button_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.on_add_attack_button_MouseButtonClick
  L2_2(L3_2)
end

L25_1.on_attack_panel_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.he_coins
  L2_2(L3_2, L4_2, L5_2)
end

L25_1.on_coins_panel_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.choose_pass.choose_hero_event_pass_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_trophy_road_panel
      L0_3(L1_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L25_1.show_pass_window = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_pass_bnt_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_reward_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.actions.hero_event.rules"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L25_1.on_rules_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L25_1.check_active = L27_1

function L27_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L25_1.lock = L27_1

function L27_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L25_1.unlock = L27_1

function L27_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  return L1_2
end

L25_1.is_locked = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2._point_def
  L2_2 = L2_2.id
  L3_2 = L2_1.instance
  L4_2 = L3_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_opponent
  L6_2 = A1_2._point_def
  L4_2 = L4_2(L5_2, L6_2)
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
    L3_3 = A1_2._point_def
    L3_3 = L3_3.id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = false
    L2_3 = L0_3._hire_setup
    if L2_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_hire_setup
      L2_3 = L2_3(L3_3)
      L1_3 = L2_3
    end
    L2_3 = L0_3.accepted
    if L2_3 or L1_3 then
      L2_3 = L3_1.start_hero_event_battle
      L3_3 = {}
      L4_3 = L2_2
      L3_3.opponent_id = L4_3
      L4_3 = A0_2.map_level
      L3_3.map_level = L4_3
      L2_3 = L2_3(L3_3)
      L3_3 = L3_2
      L4_3 = L3_3
      L3_3 = L3_3.execute
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.cache_data
        L3_3(L4_3)
        L3_3 = L3_2.hero_event
        L4_3 = L3_3
        L3_3 = L3_3.get_user_used_squad
        L3_3 = L3_3(L4_3)
        L4_3 = L14_1.send_start_stat
        L5_3 = L2_3
        L4_3(L5_3)
        L4_3 = L11_1
        L5_3 = L4_3
        L4_3 = L4_3.present
        L6_3 = L14_1.name
        L7_3 = {}
        L7_3.units = L3_3
        L8_3 = L2_3.battle_data
        L8_3 = L8_3.battle_start_at
        L7_3.start_at = L8_3
        L8_3 = L2_3.battle_data
        L8_3 = L8_3.battle_id
        L7_3.battle_id = L8_3
        L8_3 = L2_3.battle_data
        L8_3 = L8_3.battle_opponent_id
        L7_3.opponent_id = L8_3
        L8_3 = L4_2
        L7_3.opponent = L8_3
        L4_3(L5_3, L6_3, L7_3)
      else
        L3_3 = log
        L3_3 = L3_3.info
        L4_3 = "failed start paragon battle"
        L3_3(L4_3)
        L3_3 = L22_1.show
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3.ERROR
        L4_3.title = L5_3
        L5_3 = L3_2.guild
        L5_3 = L5_3.format_error_message
        L6_3 = state
        L7_3 = "guild_expedition.failed_lock"
        L5_3 = L5_3(L6_3, L7_3)
        L4_3.text = L5_3
        L3_3(L4_3)
      end
    else
      L2_3 = L0_3._show_preview
      if L2_3 then
        L2_3 = A0_2.map
        L3_3 = L2_3
        L2_3 = L2_3.move_to_zone
        L4_3 = L0_3._show_preview
        L2_3(L3_3, L4_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L25_1.on_battle_opponent_clicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L19_1
  L2_2 = {}
  L2_2.to_battle = true
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.wait_close
  L2_2(L3_2)
  L2_2 = L1_2.accepted
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_team_panel
    L2_2(L3_2)
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update_command
    L4_2 = {}
    L4_2.save_position = true
    L2_2(L3_2, L4_2)
    L2_2 = true
    return L2_2
  end
end

L25_1.show_hire_setup = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2._point_def
    L0_3 = L0_3.recover_buffs
    if L0_3 then
      L0_3 = require
      L1_3 = "window.actions.hero_event.choose_recover_alert"
      L0_3 = L0_3(L1_3)
      L1_3 = A1_2._point_def
      L1_3 = L1_3.id
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L0_3.accepted
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_gui
        L1_3(L2_3)
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.update_map
        L1_3(L2_3)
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
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.on_recover_clicked = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2._point_def
    L0_3 = L0_3.mercenary
    if L0_3 then
      L0_3 = require
      L1_3 = "window.actions.hero_event.choose_mercenary_alert"
      L0_3 = L0_3(L1_3)
      L1_3 = A1_2._point_def
      L1_3 = L1_3.id
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L0_3.accepted
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_team_panel
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_gui
        L1_3(L2_3)
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.update_map
        L1_3(L2_3)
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
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.on_hire_clicked = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2._point_def
    L0_3 = L0_3.fortune
    if L0_3 then
      L0_3 = require
      L1_3 = "window.actions.hero_event.fortune_modal"
      L0_3 = L0_3(L1_3)
      L1_3 = A1_2._point_def
      L1_3 = L1_3.id
      L0_3 = L0_3(L1_3)
      A0_2._lock_team_panel = true
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      A0_2._lock_team_panel = nil
      L1_3 = L0_3.accepted
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_gui
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_team_panel
        L1_3(L2_3)
        L1_3 = A0_2.map
        L2_3 = L1_3
        L1_3 = L1_3.update_map
        L1_3(L2_3)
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
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.on_fortune_clicked = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_team_panel_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_setup_team_label_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L2_2 = L2_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_user_squad
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  if L4_2 then
    if A1_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_notification_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["hero_event.have_team"]
      L4_2(L5_2, L6_2, L7_2)
    end
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = L9_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L2_3 = L0_3
      L1_3 = L0_3.get_selected_list
      L1_3 = L1_3(L2_3)
      L2_3 = #L1_3
      if L2_3 < 1 then
        return
      end
      L2_3 = L3_1.hero_event_set_squad
      L3_3 = {}
      L3_3.units = L1_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = L3_3
      L3_3 = L3_3.execute
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_gui
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_team_panel
        L3_3(L4_3)
        L3_3 = A0_2.map
        L4_3 = L3_3
        L3_3 = L3_3.check_lock_points
        L3_3(L4_3)
        L3_3 = A0_2.map
        L4_3 = L3_3
        L3_3 = L3_3.update_command
        L5_3 = {}
        L5_3.new_taem = true
        L3_3(L4_3, L5_3)
        L3_3 = L2_2.hero_event
        L4_3 = L3_3
        L3_3 = L3_3.get_league_info
        L3_3, L4_3 = L3_3(L4_3)
        L5_3 = ipairs
        L6_3 = L1_3
        L5_3, L6_3, L7_3 = L5_3(L6_3)
        for L8_3, L9_3 in L5_3, L6_3, L7_3 do
          L10_3 = application
          L10_3 = L10_3.stat
          L11_3 = L10_3
          L10_3 = L10_3.send_event
          L12_3 = "battle_hero"
          L13_3 = {}
          L14_3 = "hero_event"
          L13_3.k1 = "hero_event_start"
          L15_3 = L9_3.id
          L13_3.type = L15_3
          L13_3.k4 = L3_3
          L13_3.k5 = L4_3
          L13_3[1] = L14_3
          L10_3(L11_3, L12_3, L13_3)
        end
      end
    end
  end
  
  L4_2(L5_2, L6_2)
end

L25_1.on_team_panel_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
  L2_2 = L2_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_wait_battle_buffs_for_choose
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L15_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.do_reset
      L1_3(L2_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L25_1.on_reset_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.lock
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_enemy_map
  L2_2 = L1_2
  L1_2 = L1_2.get_current_level
  L1_2 = L1_2(L2_2)
  A0_2.map_level = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_team_panel
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.hide_map_by_clouds
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reload_background
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reload_map
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.show_last_point
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reset_selected
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_command
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.unlock
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.show_need_team_message
  L1_2(L2_2)
end

L25_1.do_reset = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_trophy_road_panel
  L1_2(L2_2)
end

L25_1.on_take_trophy = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.gui
  if not L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "trophy_road_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "road_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.is_active
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L5_2.visible = true
    L8_2 = L3_2
    L7_2 = L3_2.get_trophy_next_reward
    L9_2 = L4_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L10_2 = L3_2
      L9_2 = L3_2.get_rewards_by_target
      L11_2 = L7_2.progress_target
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = nil
      L11_2 = ipairs
      L12_2 = L9_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        if L15_2 ~= L7_2 then
          L10_2 = L15_2
          break
        end
      end
      L12_2 = L3_2
      L11_2 = L3_2.get_current_progress
      L11_2 = L11_2(L12_2)
      L12_2 = L8_2 or L12_2
      if not L8_2 then
        L12_2 = 0
      end
      L13_2 = L7_2.progress_target
      L15_2 = A0_2
      L14_2 = A0_2.fill_trophy_progress
      L16_2 = L11_2
      L17_2 = L12_2
      L18_2 = L13_2
      L19_2 = A1_2
      L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
      L15_2 = L5_2
      L14_2 = L5_2.findWidget
      L16_2 = "reward_container"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = A0_2
      L15_2 = A0_2.fill_trophy_reward
      L17_2 = L14_2
      L18_2 = L7_2
      L15_2(L16_2, L17_2, L18_2)
      if L10_2 then
        L16_2 = L5_2
        L15_2 = L5_2.findWidget
        L17_2 = "reward_container_2"
        L15_2 = L15_2(L16_2, L17_2)
        L17_2 = A0_2
        L16_2 = A0_2.fill_trophy_reward
        L18_2 = L15_2
        L19_2 = L10_2
        L16_2(L17_2, L18_2, L19_2)
      end
      L16_2 = L5_2
      L15_2 = L5_2.findWidget
      L17_2 = "red_dot"
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L3_2
      L16_2 = L3_2.has_avail_trophy_reward
      L18_2 = L4_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2.visible = L16_2
    end
  else
    L5_2.visible = false
  end
end

L25_1.setup_trophy_road_panel = L27_1

function L27_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2.trophy_road_updater
  if not L5_2 then
    L5_2 = L21_1
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "trophy_road_panel"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L8_2 = "he_attack_big"
    L9_2 = A0_2.icon_reskin
    L8_2 = L8_2 .. L9_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A0_2.trophy_road_updater = L5_2
    L5_2 = A0_2.trophy_road_updater
    L6_2 = L5_2
    L5_2 = L5_2.set_start_data
    L7_2 = A3_2
    L8_2 = A1_2
    L9_2 = A2_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = A0_2.trophy_road_updater
    L6_2 = L5_2
    L5_2 = L5_2.update_speed
    L7_2 = L12_1.hero_event_settings
    L7_2 = L7_2.trophy_road_speed
    if not L7_2 then
      L7_2 = 20
    end
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.trophy_road_updater
    L6_2 = L5_2
    L5_2 = L5_2.set_data
    L7_2 = A3_2
    L8_2 = A1_2
    L9_2 = A2_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    if not A4_2 then
      L5_2 = A0_2.trophy_road_updater
      L6_2 = L5_2
      L5_2 = L5_2.force
      L5_2(L6_2)
    end
  end
end

L25_1.fill_trophy_progress = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.he_attack_label
  if L2_2 then
    L2_2 = A0_2.trophy_road_updater
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = nil
  L3_2 = pairs
  L4_2 = A0_2.he_attack_label
  L4_2 = L4_2._resource
  L4_2 = L4_2._lockers
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2 = L6_2
    break
  end
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_diff
    L3_2 = L3_2(L4_2)
    if L3_2 < 0 then
      L4_2 = math
      L4_2 = L4_2.ceil
      L5_2 = -1 * L3_2
      L5_2 = L5_2 * 0.5
      L4_2 = L4_2(L5_2)
      L5_2 = "he_attack"
      L6_2 = A0_2.icon_reskin
      L5_2 = L5_2 .. L6_2
      L6_2 = A0_2.trophy_road_updater
      L7_2 = L6_2
      L6_2 = L6_2.show_drop
      L8_2 = L4_2
      L9_2 = A1_2
      L10_2 = images
      L10_2 = L10_2.icons
      L10_2 = L10_2.currency
      L10_2 = L10_2[L5_2]
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L25_1.on_spend_he_attack = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_trophy_road_panel
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L25_1.on_end_drop_animation = L27_1

function L27_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hero_event
  L6_2 = A0_2.reskin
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
  L11_2 = "gamedata/art/hero_event/"
  L12_2 = L6_2
  L13_2 = "/icon_pass.nxi"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2.donate_id
  if L10_2 then
    L10_2 = L8_2.donate_id
    L11_2 = L12_1.hero_event_settings
    L11_2 = L11_2.advanced_pass_donate_id
    if L10_2 == L11_2 then
      L10_2 = application
      L10_2 = L10_2.resources
      L11_2 = L10_2
      L10_2 = L10_2.GetDelayedImage
      L12_2 = "gamedata/art/hero_event/"
      L13_2 = L6_2
      L14_2 = "/icon_pass_advanced.nxi"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2 = L10_2
    end
  end
  L10_2 = L8_2.donate_id
  if L10_2 then
    L11_2 = L5_2
    L10_2 = L5_2.has_pass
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

L25_1.fill_trophy_reward = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.actions.hero_event.trophy_road_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L25_1.on_trophy_road_panel_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "team_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "units_widget"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if L3_2 then
    L3_2 = L2_1.instance
    L3_2 = L3_2.hero_event
    L4_2 = L3_2
    L3_2 = L3_2.get_user_used_squad
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.my_team_panel
    if not L4_2 then
      L4_2 = require
      L5_2 = "window.actions.hero_event.my_team_panel"
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L6_2 = L3_2
      L7_2 = L1_2
      L8_2 = A0_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      A0_2.my_team_panel = L5_2
    end
    L4_2 = A0_2.my_team_panel
    L5_2 = L4_2
    L4_2 = L4_2.fill
    L4_2(L5_2)
  end
end

L25_1.setup_team_panel = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = A0_2._lock_team_panel
  if L1_2 then
    return
  end
  L1_2 = A0_2.my_team_panel
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.hero_event
    L2_2 = L1_2
    L1_2 = L1_2.get_user_used_squad
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.my_team_panel
    L3_2 = L2_2
    L2_2 = L2_2.set_data
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_team_panel
  L1_2(L2_2)
end

L25_1.update_team_panel = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  L1_2.he_hero_packs = 1
  L1_2.hero_event = 0
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = nil
  L6_2 = pairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L18_1[L9_2]
    L11_2.he_priority = L10_2
    L13_2 = L11_2
    L12_2 = L11_2.need_show_btn
    L12_2 = L12_2(L13_2)
    L13_2 = A0_2._special_actions
    L13_2 = L13_2[L9_2]
    if L12_2 and not L13_2 then
      L14_2 = L11_2.create_gui_btn
      if L14_2 then
        L15_2 = L11_2
        L14_2 = L11_2.create_gui_btn
        L16_2 = A0_2.gui
        L17_2 = L16_2
        L16_2 = L16_2.findWidget
        L18_2 = "actions_place"
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = true
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L13_2 = L14_2
        L15_2 = L13_2
        L14_2 = L13_2.update
        L17_2 = L11_2
        L16_2 = L11_2.get
        L16_2 = L16_2(L17_2)
        L17_2 = L3_2
        L14_2(L15_2, L16_2, L17_2)
        L14_2 = A0_2._special_actions
        L14_2[L9_2] = L13_2
        L5_2 = true
    end
    elseif not L12_2 and L13_2 then
      L15_2 = L13_2
      L14_2 = L13_2.destroy
      L14_2(L15_2)
      L5_2 = true
      L14_2 = A0_2._special_actions
      L14_2[L9_2] = nil
    elseif L12_2 and L13_2 then
      L15_2 = L13_2
      L14_2 = L13_2.update
      L17_2 = L11_2
      L16_2 = L11_2.get
      L16_2 = L16_2(L17_2)
      L17_2 = L3_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  if L5_2 then
    L6_2 = pairs
    L7_2 = A0_2._special_actions
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L4_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3._info
      L2_3 = L2_3.he_priority
      L3_3 = A1_3._info
      L3_3 = L3_3.he_priority
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = L10_2
      L11_2 = L10_2.set_pos
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 0
      L15_2 = L9_2 - 1
      L15_2 = L15_2 * 54
      L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L13_2(L14_2, L15_2)
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L11_2 = L10_2._layout
      if L11_2 then
        L11_2 = L10_2._layout
        L11_2.visible = true
      end
    end
  end
end

L25_1.update_actions = L27_1

function L27_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L3_2 = A0_2.notification_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L25_1.show_notification_popup = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.scene_state
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.cache_units
    L2_2 = L2_2(L3_2)
    L1_2.map_units = L2_2
  end
end

L25_1.cache_data = L27_1

function L27_1(A0_2, A1_2)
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
    L0_3 = L19_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_team_panel
      L1_3(L2_3)
      L1_3 = A0_2.map
      L2_3 = L1_3
      L1_3 = L1_3.update_command
      L3_3 = {}
      L3_3.save_position = true
      L1_3(L2_3, L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.on_hire_setup_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "point_popup"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = A1_2.x
  L8_2 = A1_2.y
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = L2_1.instance
  L6_2 = L6_2.hero_event
  L7_2 = L6_2
  L6_2 = L6_2.get_user_squad
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2[1]
  L7_2 = not L7_2
  L7_2 = not L7_2
  if not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_notification_popup
    L10_2 = L5_2
    L11_2 = TRSTR
    L11_2 = L11_2["hero_event.need_team"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L8_2 = A0_2.point_popup
  if not L8_2 then
    L8_2 = require
    L9_2 = "window.actions.hero_event.prev_point_popup"
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2
    L10_2 = A0_2.gui
    L11_2 = A0_2
    L9_2 = L9_2(L10_2, L11_2)
    A0_2.point_popup = L9_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A3_2
    A0_2._point_id = L0_3
    L0_3 = A0_2.point_popup
    L1_3 = L0_3
    L0_3 = L0_3.show
    L2_3 = L5_2
    L3_3 = A2_2
    L4_3 = A4_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
    while true do
      L0_3 = A0_2.point_popup
      L0_3 = L0_3.root
      L0_3 = L0_3.widget
      L0_3 = L0_3.visible
      if not L0_3 then
        break
      end
      L0_3 = L0_1.pause
      L1_3 = 0.1
      L0_3(L1_3)
    end
    A0_2._point_id = nil
    L0_3 = A0_2._show_preview
    if L0_3 then
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.move_to_zone
      L2_3 = A0_2._show_preview
      L0_3(L1_3, L2_3)
      A0_2._show_preview = nil
    else
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.reset_selected
      L0_3(L1_3)
    end
  end
  
  L8_2(L9_2, L10_2)
end

L25_1.show_point_popup = L27_1

function L27_1(A0_2, A1_2)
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
  L2_2 = L20_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L25_1.on_rating_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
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
  L2_2 = require
  L3_2 = "window.shop.shop_he_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L25_1.on_shop_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.get_info_data
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "top_buttons"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "level_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.map_level
  L9_2 = "/"
  L10_2 = L3_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "step_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2
  L9_2 = "/"
  L10_2 = L5_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
end

L25_1.update_level_lable = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.locked
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_squad
  L2_2 = L1_2
  L1_2 = L1_2.get_squad
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_user_used_squad
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.hero_event_squad
  L4_2 = L3_2
  L3_2 = L3_2.get_unused_ally
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2[1]
  if L4_2 then
    L4_2 = L2_2[1]
    if L4_2 then
      goto lbl_40
    end
    L4_2 = L3_2[1]
    if not L4_2 then
      goto lbl_40
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L17_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_team_panel_MouseButtonClick
      L1_3(L2_3)
    else
      L1_3 = L0_3.setup_accepted
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_hire_setup
        L1_3(L2_3)
      end
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = true
  do return L4_2 end
  ::lbl_40::
  L4_2 = false
  return L4_2
end

L25_1.show_need_team_message = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.current_map_is_finished
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_complete_wnd
    L4_2(L5_2)
    return
  end
  L4_2 = false
  L5_2 = L2_2.hero_event
  L6_2 = L5_2
  L5_2 = L5_2.get_all_units_in_squad
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_dead
    if not L11_2 then
      L4_2 = true
      break
    end
  end
  if not L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_complete_wnd
    L6_2(L7_2)
  end
end

L25_1.check_map_completed = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_1.instance
    L1_3 = L0_3.hero_event
    L2_3 = L1_3
    L1_3 = L1_3.get_wait_battle_buffs_for_choose
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L3_3 = L0_3
      L2_3 = L0_3.force_checker
      L4_3 = "he_choose_buffs"
      L2_3(L3_3, L4_3)
      while true do
        L2_3 = L0_3.hero_event
        L3_3 = L2_3
        L2_3 = L2_3.get_wait_battle_buffs_for_choose
        L2_3 = L2_3(L3_3)
        if not L2_3 then
          break
        end
        L2_3 = coroutine
        L2_3 = L2_3.yield
        L2_3()
      end
    end
    while true do
      L2_3 = MyGUI
      L2_3 = L2_3.InputManager
      L2_3 = L2_3.getInstancePtr
      L2_3 = L2_3()
      L3_3 = L2_3
      L2_3 = L2_3.getTopModalWidget
      L2_3 = L2_3(L3_3)
      if not L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L2_3 = L16_1
    L2_3 = L2_3()
    L4_3 = L2_3
    L3_3 = L2_3.show
    L3_3(L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.wait_close
    L3_3(L4_3)
    L3_3 = L2_3.accepted
    if L3_3 then
      L3_3 = L2_3.accepted
      if L3_3 == "restart" then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.do_reset
        L3_3(L4_3)
      else
        L3_3 = L2_3.accepted
        if L3_3 == "continue" then
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.on_next_level_MouseButtonClick
          L3_3(L4_3)
        end
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L25_1.show_complete_wnd = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L4_2 = L3_2
  L3_2 = L3_2.get_next_map_level
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_1.reset_cooldown
  L5_2 = {}
  L5_2.type = "upgrade"
  L5_2.category = "he"
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.do_next_level
    L5_2(L6_2)
  end
end

L25_1.on_next_level_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.move_units_to_out
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 0.9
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
    L0_3 = L2_1.instance
    L1_3 = L0_3.model
    L1_3 = L1_3.hero_event_enemy_map
    L2_3 = L1_3
    L1_3 = L1_3.get_current_level
    L1_3 = L1_3(L2_3)
    A0_2.map_level = L1_3
    L1_3 = L0_3.model
    L1_3 = L1_3.hero_event_enemy_map
    L2_3 = L1_3
    L1_3 = L1_3.get_next_map_level
    L1_3 = L1_3(L2_3)
    A0_2.map_next_level = L1_3
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.reload_background
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.reload_map
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.show_last_point
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.update_command
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.move_units_from_out
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_gui
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_team_panel
    L1_3(L2_3)
    L1_3 = L0_1.pause
    L2_3 = 0.3
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L25_1.do_next_level = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.test_mod
  if not L2_2 then
    return
  end
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_test"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.test_mod
  if L3_2 == 0 then
    A0_2.test_mod = 1
    L2_2.caption = "test mod ON"
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.hide_fog
    L3_2(L4_2)
  else
    A0_2.test_mod = 0
    L2_2.caption = "test mod OFF"
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.show_fog
    L3_2(L4_2)
  end
end

L25_1.on_btn_test_MouseButtonPressed = L27_1

function L27_1(A0_2)
  local L1_2
  L1_2 = A0_2.test_mod
  if L1_2 then
    L1_2 = A0_2.test_mod
    L1_2 = L1_2 == 1
  end
  return L1_2
end

L25_1.active_test_mod = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.music_theme
  if L2_2 ~= A1_2 then
    A0_2.music_theme = A1_2
    L2_2 = application
    L3_2 = L2_2
    L2_2 = L2_2.play_music
    L4_2 = "sound/"
    L5_2 = L0_1.iif
    L6_2 = A0_2.music_theme
    L7_2 = "he_theme"
    L8_2 = "city_music"
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = ".mp3"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

L25_1.setup_music = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "test_art"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.image = A1_2
  return L2_2
end

L25_1.use_delayed_widget = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2._preload
  if L1_2 == "complete" then
    return
  end
  L1_2 = {}
  L1_2.preload_delayed = true
  L1_2.delegate = A0_2
  L2_2 = L23_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L26_1
  if L3_2 then
    L3_2 = L2_1.instance
    L3_2 = L3_2.hero_event
    L4_2 = L3_2
    L3_2 = L3_2.get_action_info
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.reskin
    L5_2 = 1
    L6_2 = 3
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = application
      L9_2 = L9_2.background_file
      L10_2 = "gamedata/art/hero_event/backgrounds/"
      L11_2 = L4_2
      L12_2 = "_background_"
      L13_2 = L8_2
      L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
      L9_2 = L9_2(L10_2)
      L11_2 = L2_2
      L10_2 = L2_2.add_delayed_file
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
    L5_2 = L7_1.get_roads_list
    L5_2 = L5_2()
    L6_2 = pairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.name
      if not L11_2 then
        L11_2 = L9_2
      end
      L13_2 = L2_2
      L12_2 = L2_2.add_image
      L14_2 = "gamedata/art/hero_event/"
      L15_2 = L4_2
      L16_2 = "/roads/"
      L17_2 = L11_2
      L18_2 = ".nxi"
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
      L12_2(L13_2, L14_2)
    end
    L6_2 = L2_1.instance
    L6_2 = L6_2.hero_event
    L7_2 = L6_2
    L6_2 = L6_2.need_show_tutorial
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = 1
      L7_2 = 4
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L11_2 = L2_2
        L10_2 = L2_2.add_image
        L12_2 = "gamedata/art/hero_event/"
        L13_2 = L4_2
        L14_2 = "/tutorial/step_"
        L15_2 = L9_2
        L16_2 = ".nxi"
        L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
        L10_2(L11_2, L12_2)
      end
    end
    L6_2 = L3_2.current_season
    if L6_2 then
      L6_2 = L3_2.current_season
      L6_2 = L6_2.hero_id
      if L6_2 then
        goto lbl_82
      end
    end
    L6_2 = nil
    ::lbl_82::
    L7_2 = L12_1.units
    L7_2 = L7_2.by_id
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = 0
    end
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L9_2 = L2_2
      L8_2 = L2_2.load_skelet
      L10_2 = L7_2.skelet
      L11_2 = {}
      L12_2 = "Idle"
      L13_2 = "Move"
      L14_2 = "Death"
      L15_2 = "Damaged"
      L16_2 = "Cheer"
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L11_2[3] = L14_2
      L11_2[4] = L15_2
      L11_2[5] = L16_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L9_2 = L2_2
    L8_2 = L2_2.start_iterate_loader
    L8_2(L9_2)
    A0_2._resources_loader = L2_2
  else
    L4_2 = L2_2
    L3_2 = L2_2.load
    L3_2(L4_2)
  end
end

L25_1.do_preload = L27_1

function L27_1(A0_2)
  local L1_2
  L1_2 = A0_2._resources_loader
  L1_2 = not L1_2
  return L1_2
end

L25_1.resources_loaded = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_loader
  if L2_2 then
    L2_2 = A0_2._resources_loader
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A0_2._resources_loader = nil
    else
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L25_1.process_load_resources = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.resources_loaded
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = A0_2.name
    L4_2 = "background loading"
    L2_2(L3_2, L4_2)
    A0_2._transition_processor = A1_2
  else
    L2_2 = L25_1.baseclass
    L2_2 = L2_2.start_transition
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.start_transition = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._transition_processor
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.resources_loaded
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = log
      L1_2 = L1_2.info
      L2_2 = A0_2.name
      L3_2 = "background resources loaded"
      L1_2(L2_2, L3_2)
      L1_2 = L25_1.baseclass
      L1_2 = L1_2.start_transition
      L2_2 = A0_2
      L3_2 = A0_2._transition_processor
      L1_2(L2_2, L3_2)
      A0_2._transition_processor = nil
      A0_2._preload = "complete"
    end
  end
end

L25_1.check_start_transition = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L5_2 = L3_2
  L4_2 = L3_2.get_info_data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_event.map_level.format"]
  L10_2 = A0_2.map_level
  L11_2 = "/"
  L12_2 = L4_2
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.data = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.show_notification_popup
  L10_2 = A1_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L25_1.on_level_icon_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L5_2 = L3_2
  L4_2 = L3_2.get_info_data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_event.map_points.format"]
  L10_2 = L5_2
  L11_2 = "/"
  L12_2 = L6_2
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.data = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.show_notification_popup
  L10_2 = A1_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L25_1.on_step_icon_MouseButtonClick = L27_1
return L25_1
