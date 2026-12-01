local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.profiler"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "scenes.base_battle_scene"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "isometric_battle.depths_chaos_battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "isometric_battle.player_controller"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.depths_chaos_battle.battle"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "battle.depths_chaos_hero_button"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.depths_chaos.battle_pause_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.resource_label"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.string"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.actions.depths_chaos.scene_shadow"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.depths_chaos.room_battle_end_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "utils.time"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "utils.animation"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "battle.utils"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.notification_popup"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "client.utils"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "model.constants"
L23_1 = L23_1(L24_1)
L24_1 = Sandbox
L24_1 = L24_1.Vector2f
L25_1 = L0_1.class
L26_1 = L5_1
L25_1 = L25_1(L26_1)
L25_1.name = "DepthsChaosBS"
L25_1.one_on_stack = true
L25_1.is_static_scene = true
L26_1 = "depths_chaos"
L27_1 = {}
L28_1 = "joystick"
L29_1 = "swipe"
L27_1[1] = L28_1
L27_1[2] = L29_1

function L28_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2._stat_mechanics = "depths_chaos"
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "ui/actions/depths_chaos/battle_scene.layout"
  A0_2.layout = L1_2
  L1_2 = L7_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.player_controller = L1_2
  L1_2 = application
  L1_2 = L1_2.desktop_ui
  if L1_2 then
    A0_2.type_of_control = 2
  else
    A0_2.type_of_control = 1
  end
  A0_2.profile_field = "depths_chaos_battle"
end

L25_1._init = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_down
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.virtual_joystick
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_enable_state_heroes_buttons
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.virtual_joystick
    L3_2 = L2_2
    L2_2 = L2_2.move_to_position
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.on_mouse_down = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_up
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.virtual_joystick
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_enable_state_heroes_buttons
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.virtual_joystick
    L3_2 = L2_2
    L2_2 = L2_2.move_to_initial_position
    L2_2(L3_2)
  end
end

L25_1.on_mouse_up = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_move
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.on_mouse_move = L28_1
L28_1 = 1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L9_1.create
  L3_2 = L3_1.instance
  L4_2 = A0_2.point_id
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L3_2 = L6_1
  L4_2 = L2_2
  L5_2 = A0_2.reskin
  L6_2 = A0_2.player_controller
  L7_2 = A0_2.point_id
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.battle = L3_2
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.set_main_unit
  L5_2 = L2_2.main_hero
  L3_2(L4_2, L5_2)
end

L25_1.create_battle = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos
  L3_2 = A0_2.old_level
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_team_level_data
    L3_2 = L3_2(L4_2)
  end
  A0_2.old_level = L3_2
  L3_2 = A0_2.start_exp
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_team_exp
    L3_2 = L3_2(L4_2)
  end
  A0_2.start_exp = L3_2
  L3_2 = A0_2.add_top_points
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.add_top_points = L3_2
  L3_2 = A0_2.add_coins
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.add_coins = L3_2
  L3_2 = A0_2.add_coins2
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.add_coins2 = L3_2
  L3_2 = A0_2.level_value
  if not L3_2 then
    L3_2 = A0_2.old_level
  end
  A0_2.level_value = L3_2
end

L25_1.fill_start_cache = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = A1_2.point_id
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 1
  ::lbl_7::
  A0_2.point_id = L2_2
  L2_2 = L4_1.instrumentation_region_begin
  L3_2 = L28_1
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2.checkers_queue
  L4_2 = L3_2
  L3_2 = L3_2.lock
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_start_cache
  L3_2(L4_2)
  L3_2 = L25_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.present
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L21_1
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
  A0_2.pause = false
  if not A1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "error in battle present "
    L3_2(L4_2)
    L3_2 = L2_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["depths_chaos.world_change.title"]
    L4_2.title = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["depths_chaos.world_change.text"]
    L4_2.text = L5_2
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.pop_delayed
    L3_2(L4_2)
    L3_2 = L4_1.instrumentation_region_end
    L4_2 = L28_1
    L3_2(L4_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.reskin
  if not L3_2 then
    L3_2 = A1_2.reskin
  end
  A0_2.reskin = L3_2
  L3_2 = A1_2.battle
  if L3_2 then
    L3_2 = A1_2.battle
    A0_2.battle = L3_2
    L3_2 = A0_2.battle
    L3_2 = L3_2.model
    L3_2.return_after_battle = true
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.restart_after_normal_battle
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.fill_battle
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.battle
  L5_2 = L5_2.screen_scene
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.battle
  L5_2 = L5_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.battle
  L3_2.ui = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.load_profile_settings
  L3_2(L4_2)
  L3_2 = collectgarbage
  L4_2 = "collect"
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.app
  L3_2.FrameInterval = 1
  L3_2 = application
  L3_2 = L3_2.app
  L3_2.ScreenKeepOn = true
  L4_2 = A0_2
  L3_2 = A0_2.setup_music
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "_Main"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pause"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pause
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_auras"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = L4_2.position
    L6_2 = L6_2.left
    L6_2 = L6_2 + 45
    L7_2 = L4_2.position
    L7_2 = L7_2.top
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.position = L5_2
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_modificator_btns
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_heroes_buttons
  L5_2(L6_2)
  L5_2 = A0_2.player_controller
  L6_2 = L5_2
  L5_2 = L5_2.add_listener
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.type_of_control
    L2_3 = L27_1[L2_3]
    if L2_3 == "swipe" then
      L2_3 = A0_2.battle
      if L2_3 then
        L2_3 = A1_3.x
        if L2_3 ~= 0 then
          L2_3 = A0_2.battle
          L3_3 = L2_3
          L2_3 = L2_3.set_main_hero_destination_point
          L4_3 = A1_3
          L2_3(L3_3, L4_3)
        end
      end
    end
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.configure_res_labels
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_crystals_label
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.configure_exp_label
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.configure_collectable_lables
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.on_enter_to_battle_screen
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_shadow
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_joystick
  L5_2(L6_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "back"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L3_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.is_developer
    L6_2 = L6_2(L7_2)
    L5_2.visible = L6_2
  end
  L6_2 = L4_1.instrumentation_region_end
  L7_2 = L28_1
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.check_event_active
  L6_2(L7_2)
end

L25_1.present = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.heroes
  A0_2.heroes = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_heroes_data
  L4_2 = A1_2.heroes
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_battle_def
  L5_2 = A0_2.point_id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_battle
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.start
  L4_2(L5_2)
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "gain"
  L7_2 = {}
  L7_2.mechanics = "depths_chaos"
  L8_2 = L3_2.all_crystal
  L7_2.count = L8_2
  L7_2.k1 = "all_crystals"
  L4_2(L5_2, L6_2, L7_2)
end

L25_1.fill_battle = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "collected_coins_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.coins_label = L1_2
end

L25_1.configure_res_labels = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = L16_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.scene_shadow = L1_2
  L1_2 = A0_2.scene_shadow
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L25_1.setup_shadow = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "level_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L14_1
  L4_2 = L2_2
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.exp_label = L3_2
  L3_2 = A1_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_team_exp
  L3_2 = L3_2(L4_2)
  A0_2.exp_value = L3_2
  L3_2 = A0_2.exp_label
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L8_1.depths_chaos_team_levels
    L1_3 = L1_3.by_level
    L1_3 = L1_3[A0_3]
    L2_3 = 0
    if not L1_3 then
      L3_3 = L8_1.depths_chaos_team_levels
      L3_3 = L3_3.by_level
      L4_3 = A0_3 - 1
      L3_3 = L3_3[L4_3]
      L2_3 = L3_3.exp
    else
      L2_3 = L1_3.exp
    end
    return L2_3
  end
  
  L6_2 = L3_2
  L5_2 = L3_2.get_counter
  L5_2 = L5_2(L6_2)
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A0_2.battle
    L2_3 = L2_3.model
    L2_3 = L2_3.level
    L3_3 = L4_2
    L4_3 = L2_3
    L3_3 = L3_3(L4_3)
    L4_3 = L15_1.int_to_string
    L5_3 = A0_3
    L4_3 = L4_3(L5_3)
    L5_3 = "/"
    L6_3 = L15_1.int_to_string
    L7_3 = L3_3
    L6_3 = L6_3(L7_3)
    L4_3 = L4_3 .. L5_3 .. L6_3
    return L4_3
  end
  
  L5_2.format = L6_2
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "exp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "level_label"
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 then
    L8_2 = L3_2
    L7_2 = L3_2.get_counter
    L7_2 = L7_2(L8_2)
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.object
      L2_3.caption = A1_3
      L2_3 = L4_2
      L3_3 = A0_2.level_value
      L2_3 = L2_3(L3_3)
      L5_2.progressRange = L2_3
      L3_3 = A0_3.value
      L5_2.progressPosition = L3_3
      L3_3 = A0_2.level_value
      L6_2.caption = L3_3
    end
    
    L7_2.set_caption = L8_2
  end
  L8_2 = L3_2
  L7_2 = L3_2.get_icon
  L7_2 = L7_2(L8_2)
  if L7_2 then
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      
      L0_3 = L7_2._thread
      if L0_3 then
        L0_3 = L7_2.do_animate
        L1_3 = L7_2._thread
        L2_3 = L7_2._transform
        L3_3 = L7_2._processor
        L4_3 = 1.2
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
    end
    
    L7_2.animate = L8_2
  end
  L9_2 = L3_2
  L8_2 = L3_2.set_value
  L10_2 = A0_2.exp_value
  L8_2(L9_2, L10_2)
end

L25_1.configure_exp_label = L29_1
L29_1 = {}
L30_1 = "crystal"
L31_1 = "chest"
L29_1[1] = L30_1
L29_1[2] = L31_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = L29_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2
    L7_2 = "_label"
    L6_2 = L6_2 .. L7_2
    L7_2 = L14_1
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "collected_"
    L11_2 = L5_2
    L12_2 = "_label"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    A0_2[L6_2] = L7_2
    L6_2 = L5_2
    L7_2 = "_label"
    L6_2 = L6_2 .. L7_2
    L6_2 = A0_2[L6_2]
    L7_2 = L6_2
    L6_2 = L6_2.get_counter
    L6_2 = L6_2(L7_2)
    
    function L7_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = A0_2.battle
      L2_3 = L2_3.model
      L2_3 = L2_3.battle_def
      L3_3 = "all_"
      L4_3 = L5_2
      L3_3 = L3_3 .. L4_3
      L2_3 = L2_3[L3_3]
      L3_3 = L15_1.int_to_string
      L4_3 = A0_3
      L3_3 = L3_3(L4_3)
      L4_3 = "/"
      L5_3 = L15_1.int_to_string
      L6_3 = L2_3
      L5_3 = L5_3(L6_3)
      L3_3 = L3_3 .. L4_3 .. L5_3
      return L3_3
    end
    
    L6_2.format = L7_2
  end
  L1_2 = true
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "collected_chest_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.battle_def
  L3_2 = L3_2.all_chest
  if L3_2 == 0 then
    L2_2.visible = false
    L1_2 = false
  end
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.battle_def
  L3_2 = L3_2.goblin
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "collected_goblin_label"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.goblin_label = L4_2
  if L3_2 == nil then
    L4_2 = A0_2.goblin_label
    L4_2.visible = false
  else
    if not L1_2 then
      L4_2 = A0_2.goblin_label
      L5_2 = L2_2.position
      L4_2.position = L5_2
    end
    L4_2 = A0_2.goblin_label
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "goblin_icon"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/depths_chaos/general/goblin_"
    L8_2 = L3_2
    L9_2 = ".nxi"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.image = L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_ore_label
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_chest_label
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_goblin_label
  L4_2(L5_2)
end

L25_1.configure_collectable_lables = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.inheritsPick = A1_2
end

L25_1.set_enable_state_heroes_buttons = L30_1

function L30_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L25_1.find_hero_bnt_class = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.can_cast
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.allow_manual_cast
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = A1_2
        L1_3 = L0_3
        L0_3 = L0_3.get_hero
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2.battle
          L1_3 = L0_3
          L0_3 = L0_3.activate_use_hero
          L2_3 = A1_2
          L3_3 = L2_3
          L2_3 = L2_3.get_hero
          L2_3 = L2_3(L3_3)
          L2_3 = L2_3.model
          L3_3 = A1_2
          L4_3 = L3_3
          L3_3 = L3_3.get_button_pos
          L3_3, L4_3 = L3_3(L4_3)
          L0_3(L1_3, L2_3, L3_3, L4_3)
          L0_3 = A1_2
          A0_2._active_use_hero_button = L0_3
          L0_3 = A1_2
          L1_3 = L0_3
          L0_3 = L0_3.start_select_manual_target
          L0_3(L1_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.mouse_button_release
    L5_3 = A1_2
    L6_3 = A0_3
    L7_3 = A1_3
    L8_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.set_hero_button_click = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.emmit_cast_manual_skill
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_target_position
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end

L25_1.on_hero_click = L30_1

function L30_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L25_1.is_autoplay_visible = L30_1

function L30_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L25_1.is_speedup_visible = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.toggle_autoplay
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  L1_2.stateSelected = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.save_profile_autoplay
  L1_2(L2_2)
end

L25_1.on_autoplay = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.heroes_data = L2_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if not L8_2 then
      L8_2 = L8_1.units
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L7_2.type
      if not L9_2 then
        L9_2 = L8_2.unit_type
      end
      L7_2.type = L9_2
      L7_2.selected_at = L2_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.heroes_data
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
end

L25_1.load_heroes_data = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.model
    L8_2 = L8_2.self_camp
    if L8_2 == A1_2 then
      L8_2 = L7_2.model
      L9_2 = L8_2
      L8_2 = L8_2.is_pet
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = L7_2.model
        L8_2 = L8_2.config
        L8_2 = L8_2.is_summoned
        if not L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L2_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L3_2 = pairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.dead_team
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.model
    L8_2 = L8_2.self_camp
    if L8_2 == A1_2 then
      L8_2 = L7_2.model
      L9_2 = L8_2
      L8_2 = L8_2.is_pet
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L2_2
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.def
    L2_3 = L2_3.basic_skill
    L2_3 = L2_3.max_range
    L3_3 = A1_3.def
    L3_3 = L3_3.basic_skill
    L3_3 = L3_3.max_range
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L25_1.get_sorted_heroes = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.find_hero_button
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2.delegate
    L2_2._hero = L3_2
  end
end

L25_1.on_unit_reborn = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_select_target_position
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.player_controller
  if L2_2 then
    L2_2 = A0_2.player_controller
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.scene_shadow
  if L2_2 then
    L2_2 = A0_2.scene_shadow
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._action_update_timer
  if L2_2 then
    L2_2 = A0_2._action_update_timer
    L2_2 = L2_2 - A1_2
    A0_2._action_update_timer = L2_2
    L2_2 = A0_2._action_update_timer
    if L2_2 <= 0 then
      L3_2 = A0_2
      L2_2 = A0_2.check_event_active
      L2_2(L3_2)
    end
  end
end

L25_1.update = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.virtual_joystick
  if L1_2 then
    L1_2 = A0_2.virtual_joystick
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.realign_hero_buttons
  L1_2(L2_2)
end

L25_1.on_screen_resize = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.virtual_joystick
  if not L1_2 then
    L1_2 = require
    L2_2 = "ui.virtual_joystick"
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2()
    L2_2 = A0_2.scene_shadow
    if L2_2 then
      L2_2 = A0_2.scene_shadow
      L3_2 = L2_2
      L2_2 = L2_2.get_overlap_scene
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_18
      end
    end
    L2_2 = A0_2.battle
    L2_2 = L2_2.screen_scene
    ::lbl_18::
    A0_2.virtual_joystick = L1_2
    L4_2 = L2_2
    L3_2 = L2_2.AddObject
    L6_2 = L1_2
    L5_2 = L1_2.get_root
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L24_1
    L4_2 = 0
    L5_2 = 0
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.dir = L3_2
    L3_2 = A0_2.player_controller
    if L3_2 then
      L3_2 = A0_2.player_controller
      L4_2 = L3_2
      L3_2 = L3_2.add_listener
      
      function L5_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_2.type_of_control
        L2_3 = L27_1[L2_3]
        if L2_3 == "joystick" then
          L2_3 = A0_2.dir
          L3_3 = A0_3.x
          L4_3 = A1_3.x
          L3_3 = L3_3 - L4_3
          L2_3.x = L3_3
          L2_3 = A0_2.dir
          L3_3 = A0_3.y
          L4_3 = A1_3.y
          L3_3 = L3_3 - L4_3
          L2_3.y = L3_3
          L2_3 = A0_2.battle
          if L2_3 then
            L2_3 = A0_2.battle
            L3_3 = L2_3
            L2_3 = L2_3.move_main_hero
            L4_3 = A0_2.dir
            L2_3(L3_3, L4_3)
          end
          L2_3 = L1_2
          L3_3 = L2_3
          L2_3 = L2_3.set_dir
          L4_3 = A0_2.dir
          L2_3(L3_3, L4_3)
        end
      end
      
      L3_2(L4_2, L5_2)
    end
  else
    L1_2 = A0_2.scene_shadow
    if L1_2 then
      L1_2 = A0_2.scene_shadow
      L2_2 = L1_2
      L1_2 = L1_2.get_overlap_scene
      L1_2 = L1_2(L2_2)
      if L1_2 then
        goto lbl_47
      end
    end
    L1_2 = A0_2.battle
    L1_2 = L1_2.screen_scene
    ::lbl_47::
    L3_2 = L1_2
    L2_2 = L1_2.AddObject
    L4_2 = A0_2.virtual_joystick
    L5_2 = L4_2
    L4_2 = L4_2.get_root
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.enable_joystick_root
  L1_2(L2_2)
end

L25_1.setup_joystick = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.virtual_joystick
  if L1_2 then
    L1_2 = A0_2.virtual_joystick
    L2_2 = L1_2
    L1_2 = L1_2.get_root
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.type_of_control
    L2_2 = L27_1[L2_2]
    if L2_2 == "joystick" then
      L1_2.Visible = true
    else
      L1_2.Visible = false
    end
  end
end

L25_1.enable_joystick_root = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  A0_2._drop_all_cache = true
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.pop_current
  L1_2(L2_2)
end

L25_1.on_back_MouseButtonClick = L30_1

function L30_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.complete
  L1_2 = not L1_2
  return L1_2
end

L25_1.allow_cancel_battle = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = L3_1.instance
  L2_2 = L12_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild_expedition.finishing"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L1_3.log = L0_3
    L2_3 = L0_3.result
    L1_3.result_code = L2_3
    L2_3 = L0_1.copy
    L3_3 = L0_3.heroes
    L2_3 = L2_3(L3_3)
    L1_3.heroes = L2_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_heroes
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = L11_1.set_depths_chaos_battle_result
    L3_3 = {}
    L4_3 = A0_2.point_id
    L3_3.point_id = L4_3
    L4_3 = L1_3.result_code
    L3_3.result_code = L4_3
    L4_3 = L1_3.log
    L3_3.log = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L1_2
    L4_3 = L3_3
    L3_3 = L3_3.exec_drop_sync_command
    L5_3 = L2_3
    
    function L6_3(A0_4)
      local L1_4
    end
    
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3)
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.close
    L5_3(L6_3)
    if not L3_3 then
      L5_3 = log
      L5_3 = L5_3.info
      L6_3 = "failed set_depths_chaos_battle_result"
      L5_3(L6_3)
      L5_3 = L2_1.show
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3.ERROR
      L6_3.title = L7_3
      L7_3 = TRSTR
      L7_3 = L7_3["guild_expedition.failed_finish"]
      L6_3.text = L7_3
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.pop_delayed
      L5_3(L6_3)
      return
    end
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.stat_result
    L7_3 = L2_3
    L8_3 = L1_3.heroes
    L8_3 = #L8_3
    L9_3 = L1_3.dead_heroes
    L8_3 = L8_3 - L9_3
    L5_3(L6_3, L7_3, L8_3)
    L1_3.drop = L3_3
    L5_3 = L1_2.model
    L5_3 = L5_3.depths_chaos
    L6_3 = L5_3
    L5_3 = L5_3.get_team_level_data
    L5_3 = L5_3(L6_3)
    L1_3.level = L5_3
    L5_3 = L1_2.model
    L5_3 = L5_3.depths_chaos
    L6_3 = L5_3
    L5_3 = L5_3.get_team_exp
    L5_3 = L5_3(L6_3)
    L1_3.exp = L5_3
    L5_3 = {}
    L6_3 = A0_2.start_exp
    L5_3.old_exp = L6_3
    L6_3 = A0_2.old_level
    L5_3.old_level = L6_3
    L6_3 = A0_2.add_top_points
    L5_3.add_top_points = L6_3
    L6_3 = A0_2.add_coins
    L5_3.add_coins = L6_3
    L6_3 = A0_2.add_coins2
    L5_3.add_coins2 = L6_3
    L1_3.start_cache = L5_3
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.show_final_window
    L7_3 = L1_3
    L8_3 = L3_3
    L5_3(L6_3, L7_3, L8_3)
  end
  
  L3_2(L4_2, L5_2)
end

L25_1.on_complete = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A1_2.dead_heroes = 0
  L2_2 = ipairs
  L3_2 = A1_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_dead
    if L7_2 then
      L7_2 = A1_2.dead_heroes
      L7_2 = L7_2 + 1
      A1_2.dead_heroes = L7_2
    end
  end
end

L25_1.fill_heroes = L30_1

function L30_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = L8_1.depths_chaos_team_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2.exp
  return L3_2
end

L25_1.get_unit_exp = L30_1

function L30_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L17_1
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.wait_close
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_drop_resources
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  if not L5_2 then
    L4_2 = nil
  end
  A0_2._drop_all_cache = true
  L5_2 = L1_1.current_scene
  if L5_2 == A0_2 then
    L6_2 = A0_2
    L5_2 = A0_2.pop
    L7_2 = {}
    L7_2.drop_resources = L4_2
    L8_2 = A0_2.point_id
    L7_2.point_id = L8_2
    L5_2(L6_2, L7_2)
  end
end

L25_1.show_final_window = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.coins_label
  if L1_2 then
    L1_2 = A0_2.coins_label
    L2_2 = L1_2
    L1_2 = L1_2.set_value
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.get_crystals_collected
    L3_2, L4_2 = L3_2(L4_2)
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.coins_label
    L2_2 = L1_2
    L1_2 = L1_2.animate
    L1_2(L2_2)
  end
end

L25_1.update_crystals_label = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_crystals_label
  L1_2(L2_2)
  L1_2 = ui_event_sound
  L2_2 = "purchase_crystall"
  L1_2(L2_2)
end

L25_1.show_drop_crystals = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.crystal_label
  if L2_2 then
    L2_2 = A0_2.crystal_label
    L3_2 = L2_2
    L2_2 = L2_2.set_value
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_ore_collected
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
    if not A1_2 then
      L2_2 = A0_2.crystal_label
      L3_2 = L2_2
      L2_2 = L2_2.animate
      L2_2(L3_2)
    end
  end
end

L25_1.update_ore_label = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.chest_label
  if L2_2 then
    L2_2 = A0_2.chest_label
    L3_2 = L2_2
    L2_2 = L2_2.set_value
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_chest_collected
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
    if not A1_2 then
      L2_2 = A0_2.chest_label
      L3_2 = L2_2
      L2_2 = L2_2.animate
      L2_2(L3_2)
    end
  end
end

L25_1.update_chest_label = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.heroes_buttons
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_level_layout
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.update_reborn_visual
    L6_2(L7_2)
  end
end

L25_1.update_levels = L30_1

function L30_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
    A0_2.scene_shadow = nil
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.checkers_queue
  L2_2 = L1_2
  L1_2 = L1_2.unlock
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.system_edges_supported
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = tag
    L3_2 = "reset system edges"
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.SetSystemEdges
    L3_2 = false
    L4_2 = false
    L5_2 = false
    L6_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.crystal_label
  if L1_2 then
    L1_2 = A0_2.crystal_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.crystal_label = nil
  end
  L1_2 = A0_2.chest_label
  if L1_2 then
    L1_2 = A0_2.chest_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.chest_label = nil
  end
  L1_2 = A0_2.exp_label
  if L1_2 then
    L1_2 = A0_2.exp_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.exp_label = nil
  end
  L1_2 = A0_2.coins_label
  if L1_2 then
    L1_2 = A0_2.coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.coins_label = nil
  end
  L1_2 = pairs
  L2_2 = A0_2.heroes_buttons
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2._drop_all_cache
    if L1_2 then
      L1_2 = A0_2.battle
      L2_2 = L1_2
      L1_2 = L1_2.discard
      L1_2(L2_2)
      L1_2 = L20_1
      L2_2 = L1_2
      L1_2 = L1_2.drop_cache
      L1_2(L2_2)
    else
      L1_2 = A0_2.root_thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.battle
      L3_2 = L3_2.thread
      L1_2(L2_2, L3_2)
      L1_2 = A0_2.battle
      L2_2 = L1_2
      L1_2 = L1_2.clear_effects
      L1_2(L2_2)
    end
  end
  L1_2 = {}
  A0_2.heroes_buttons = L1_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = application
  L2_2 = L2_2.ui_frame_interval
  L1_2.FrameInterval = L2_2
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.ScreenKeepOn = false
  L2_2 = A0_2
  L1_2 = A0_2.setup_music
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L25_1.discard = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_autoplay_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_2.size
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L2_2.width = L3_2
    L1_2.size = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_heroes_buttons_impl
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_sorted_heroes
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L7_2 = L7_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.heroes = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L4_2.button_layout = "ui/actions/depths_chaos/battle_hero_button.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L25_1.setup_heroes_buttons = L30_1

function L30_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A3_2.container
  L5_2 = #A1_2
  L6_2 = A2_2.width
  L6_2 = L5_2 * L6_2
  L7_2 = L5_2 - 1
  L8_2 = A3_2.hero_space
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.rect
  L7_2 = L7_2.w
  L7_2 = L7_2 - L6_2
  L7_2 = L7_2 / 2
  L8_2 = L7_2 + L6_2
  L9_2 = L4_2.width
  if L8_2 > L9_2 then
    L8_2 = L4_2.width
    L7_2 = L8_2 - L6_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.setup_hero_bg
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes_bg"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2
  L12_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  return L7_2
end

L5_1._start_heroes_align = L30_1

function L30_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L25_1.baseclass
  L3_2 = L3_2.update_hero_widget
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.depths_chaos_season_hero
    L3_2.image = L4_2
    L4_2 = A2_2.model
    L4_2 = L4_2.proto
    L4_2 = L4_2.is_season
    L4_2 = not L4_2
    L4_2 = not L4_2
    L3_2.visible = L4_2
  end
end

L25_1.update_hero_widget = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L5_2 = A0_2
  L4_2 = A0_2.allow_cancel_battle
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L25_1.create_pause_window = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._prev_popup_time
  if L2_2 then
    L2_2 = A0_2._prev_popup_time
    L3_2 = A0_2.battle
    L3_2 = L3_2.model
    L3_2 = L3_2.tick
    if L2_2 == L3_2 then
      goto lbl_12
    end
  end
  A0_2._popup_pause = 0
  goto lbl_15
  ::lbl_12::
  L2_2 = A0_2._popup_pause
  L2_2 = L2_2 + 0.25
  A0_2._popup_pause = L2_2
  ::lbl_15::
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L2_2 = L2_2.tick
  A0_2._prev_popup_time = L2_2
  L2_2 = A0_2._popup_pause
  L3_2 = A0_2.exp_label
  L4_2 = L3_2
  L3_2 = L3_2.get_icon_pos
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  L4_2 = L4_2 + 50
  L3_2[1] = L4_2
  L4_2 = {}
  L5_2 = L3_2[1]
  L6_2 = L3_2[2]
  L6_2 = L6_2 + 10
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.add_popup
  L7_2 = {}
  L8_2 = "+"
  L9_2 = A1_2.add_value
  L10_2 = " XP"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.text = L8_2
  L8_2 = A1_2.color
  L7_2.color = L8_2
  L7_2.pause = L2_2
  L7_2.start_pos = L3_2
  L7_2.end_pos = L4_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.set_exp
    L2_3 = A1_2.all_exp
    L3_3 = A1_2.level
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = ui_event_sound
    L1_3 = "coin_jingle15"
    L0_3(L1_3)
  end
  
  L7_2.on_end = L8_2
  L5_2(L6_2, L7_2)
end

L25_1.show_exp_drop = L30_1

function L30_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.exp_value = A1_2
  A0_2.level_value = A2_2
  L3_2 = A0_2.exp_label
  if L3_2 then
    L3_2 = A0_2.exp_label
    L4_2 = L3_2
    L3_2 = L3_2.set_value
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = A1_2
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2.exp_label
    L4_2 = L3_2
    L3_2 = L3_2.animate
    L3_2(L4_2)
  end
end

L25_1.set_exp = L30_1
L30_1 = {}
L31_1 = Sandbox
L31_1 = L31_1.Color
L31_1 = L31_1.FromString
L32_1 = "00ff00"
L31_1 = L31_1(L32_1)
L30_1.green = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Sandbox
  L2_2 = L2_2.TextDrawAttributes
  L2_2 = L2_2()
  L3_2 = Sandbox
  L3_2 = L3_2.Color
  L4_2 = 1
  L5_2 = 1
  L6_2 = 1
  L7_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A1_2.color
  if L4_2 then
    L4_2 = A1_2.color
    L4_2 = L30_1[L4_2]
    if L4_2 then
      L4_2 = A1_2.color
      L3_2 = L30_1[L4_2]
    end
  end
  L5_2 = L2_2
  L4_2 = L2_2.SetPassColor
  L6_2 = "Main"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2
  L4_2 = L2_2.SetPassColor
  L6_2 = "Outline"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L5_2 = L2_2
  L4_2 = L2_2.SetPassColor
  L6_2 = "Shadow"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.TextBox
  L6_2 = L6_2()
  L7_2 = A1_2.is_big
  if L7_2 then
    L7_2 = fonts
    L7_2 = L7_2.ng_main_17_ol
    if L7_2 then
      goto lbl_58
    end
  end
  L7_2 = fonts
  L7_2 = L7_2.main_10_ol
  ::lbl_58::
  L5_2.Font = L7_2
  L5_2.DrawAttributes = L2_2
  L7_2 = A1_2.text
  if not L7_2 then
    L7_2 = ""
  end
  L5_2.Text = L7_2
  L7_2 = Sandbox
  L7_2 = L7_2.FontAlign
  L7_2 = L7_2.ALIGN_CENTER
  L5_2.Align = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_effects_scene
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2.start_pos
  if not L8_2 then
    L8_2 = L24_1
    L9_2 = 0
    L10_2 = 0
    L8_2 = L8_2(L9_2, L10_2)
  end
  L7_2.Translate = L8_2
  L8_2 = {}
  L8_2.remove_from_scene = L5_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.ControllerTranslateMove
  L13_2 = L7_2
  L12_2 = L12_2(L13_2)
  L13_2 = A1_2.start_pos
  L11_2.Begin = L13_2
  L13_2 = A1_2.end_pos
  L11_2.End = L13_2
  L11_2[1] = L12_2
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerAlpha
  L15_2 = L5_2
  L14_2 = L5_2.GetColorModificator
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L12_2.Begin = 1
  L12_2.End = 0
  L12_2[1] = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = A1_2.time
  if not L11_2 then
    L11_2 = 1
  end
  L9_2.time = L11_2
  L11_2 = A1_2.on_end
  L9_2.on_end = L11_2
  L9_2[1] = L10_2
  L8_2[1] = L9_2
  L9_2 = A1_2.pause
  if L9_2 then
    L9_2 = A1_2.pause
    if 0 < L9_2 then
      L5_2.Visible = false
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L8_2
      L11_2 = 1
      L12_2 = {}
      L13_2 = {}
      L14_2 = Sandbox
      L14_2 = L14_2.ControllerAlpha
      L16_2 = L5_2
      L15_2 = L5_2.GetColorModificator
      L15_2, L16_2 = L15_2(L16_2)
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.Begin = 0
      L13_2.End = 1
      L13_2[1] = L14_2
      L14_2 = A1_2.pause
      L12_2.time = L14_2
      
      function L14_2()
        local L0_3, L1_3
        L5_2.Visible = true
      end
      
      L12_2.on_end = L14_2
      L12_2[1] = L13_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L9_2 = L19_1.build_sequency
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.Start
  L10_2(L11_2)
  L10_2 = A0_2.root_thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L25_1.add_popup = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "changes does not match on battle"
      L2_2(L3_2)
      L2_2 = L2_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["depths_chaos.world_change.title"]
      L3_2.title = L4_2
      L4_2 = TRSTR
      L4_2 = L4_2["depths_chaos.world_change.text"]
      L3_2.text = L4_2
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.pop_delayed
      L2_2(L3_2)
    end
  end
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 then
      L7_2 = L6_2.name
      if L7_2 == "depths_chaos_killed_monsters" then
        L7_2 = A0_2.battle
        L7_2 = L7_2.model
        L8_2 = L7_2
        L7_2 = L7_2.on_monsters_exp_add
        L9_2 = L6_2.count
        if not L9_2 then
          L9_2 = 0
        end
        L7_2(L8_2, L9_2)
      else
        L7_2 = L6_2.name
        if L7_2 == "depths_chaos_add_top_scores" then
          L7_2 = A0_2.add_top_points
          L8_2 = L6_2.count
          if not L8_2 then
            L8_2 = 0
          end
          L7_2 = L7_2 + L8_2
          A0_2.add_top_points = L7_2
        else
          L7_2 = L6_2.name
          if L7_2 == "depths_chaos_add_coins" then
            L7_2 = A0_2.add_coins
            L8_2 = L6_2.count
            if not L8_2 then
              L8_2 = 0
            end
            L7_2 = L7_2 + L8_2
            A0_2.add_coins = L7_2
          else
            L7_2 = L6_2.name
            if L7_2 == "depths_chaos_add_crystals" then
              L7_2 = A0_2.battle
              L7_2 = L7_2.model
              L8_2 = L7_2
              L7_2 = L7_2.on_crystals_add
              L9_2 = L6_2.count
              if not L9_2 then
                L9_2 = 0
              end
              L7_2(L8_2, L9_2)
            else
              L7_2 = L6_2.name
              if L7_2 == "depths_chaos_add_coins2" then
                L7_2 = A0_2.add_coins2
                L8_2 = L6_2.count
                if not L8_2 then
                  L8_2 = 0
                end
                L7_2 = L7_2 + L8_2
                A0_2.add_coins2 = L7_2
              end
            end
          end
        end
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_event_active
  L2_2(L3_2)
end

L25_1.process_events = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.music_theme
  if L2_2 ~= A1_2 then
    A0_2.music_theme = A1_2
    L2_2 = "city_music"
    if A1_2 then
      L3_2 = A0_2.reskin
      if L3_2 == "halloween" then
        L3_2 = "depths_chaos_halloween_theme"
        if L3_2 then
          goto lbl_15
          L2_2 = L3_2 or L2_2
        end
      end
      L2_2 = "he_theme"
    end
    ::lbl_15::
    L3_2 = application
    L4_2 = L3_2
    L3_2 = L3_2.play_music
    L5_2 = "sound/"
    L6_2 = L2_2
    L7_2 = ".mp3"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
  end
end

L25_1.setup_music = L31_1

function L31_1(A0_2)
  local L1_2
  L1_2 = A0_2.scene_shadow
  if L1_2 then
    L1_2 = A0_2.scene_shadow
    L1_2.timer = 0
  end
end

L25_1.on_set_main_unit = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.arena_battle_panel
  if not L3_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "arena_battle_panel"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
    L4_2 = {}
    L4_2.root = L3_2
    L6_2 = L3_2
    L5_2 = L3_2.findWidget
    L7_2 = "timer_lb"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.lable = L5_2
    L6_2 = L3_2
    L5_2 = L3_2.findWidget
    L7_2 = "enemy_counter"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.enemy = L5_2
    A0_2.arena_battle_panel = L4_2
    L3_2.visible = true
  end
  if A1_2 then
    L3_2 = math
    L3_2 = L3_2.ceil
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.arena_battle_panel
    L4_2 = L4_2.lable
    L5_2 = L18_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L4_2 = A2_2 or L4_2
    if not A2_2 then
      L4_2 = 0
    end
    L5_2 = A0_2.arena_battle_panel
    L5_2 = L5_2.enemy
    L6_2 = TRSTR
    L6_2 = L6_2.ENEMIES
    L7_2 = ": "
    L8_2 = L4_2
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.caption = L6_2
  else
    L3_2 = A0_2.arena_battle_panel
    L3_2 = L3_2.root
    L3_2.visible = false
    A0_2.arena_battle_panel = nil
  end
end

L25_1.update_arena_timer = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L23_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 == L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.YOU_WIN
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = TRSTR
  L2_2 = L2_2.YOU_LOSE
  ::lbl_11::
  L3_2 = L23_1.battle_result_code
  L3_2 = L3_2.win
  if A1_2 == L3_2 then
    L3_2 = "#ffd700"
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = "#ff2400"
  ::lbl_19::
  L4_2 = L3_2
  L5_2 = L2_2
  L2_2 = L4_2 .. L5_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "arena_battle_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L24_1
  L6_2 = L4_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = L4_2.width
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = L4_2.height
  L8_2 = L8_2 * 1.25
  L7_2 = L7_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.add_popup
  L8_2 = {}
  L8_2.text = L2_2
  L8_2.is_big = true
  L8_2.start_pos = L5_2
  L9_2 = L24_1
  L10_2 = L5_2.x
  L11_2 = L5_2.y
  L11_2 = L11_2 + 5
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.end_pos = L9_2
  L8_2.time = 2
  L6_2(L7_2, L8_2)
end

L25_1.arena_result_popup = L31_1

function L31_1(A0_2)
  local L1_2
end

L25_1.on_autoplay_block_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.battle_scene.chest_label_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L25_1.on_collected_chest_label_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.battle_scene.crystal_label_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L25_1.on_collected_crystal_label_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.battle_scene.crystal_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L25_1.on_collected_coins_label_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = "hero.155.name"
  L3_2 = A0_2.battle
  L3_2 = L3_2.goblin_cathed
  if L3_2 then
    L2_2 = "depths_chaos.goblin_result_win"
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = TRSTR
  L6_2 = L6_2[L2_2]
  L3_2(L4_2, L5_2, L6_2)
end

L25_1.on_collected_goblin_label_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = {}
  L5_2 = "spaceport"
  L6_2 = tostring
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.spaceport
  L7_2 = L7_2.level
  L6_2 = L6_2(L7_2)
  L4_2.k1 = L6_2
  L6_2 = tostring
  L7_2 = A0_2.args
  L7_2 = L7_2.opponent_idx
  L6_2 = L6_2(L7_2)
  L4_2.k2 = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.heroes
  L6_2 = #L6_2
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "battle_start"
  L4_2 = L0_1.merge
  L5_2 = L25_1.get_stat_data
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
      L4_2 = L25_1.get_stat_mechanics
      L5_2 = A0_2.args
      L5_2 = L5_2.stage_id
      L4_2 = L4_2(L5_2)
      L3_2.mechanics = L4_2
      L4_2 = L3_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.resources
      L4_2 = L4_2.energy
      L3_2.value = L4_2
      L1_2(L2_2, L3_2)
    end
  end
end

L25_1.send_start_stat = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.battle_data
  L2_2 = L25_1.get_stat_mechanics
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "battle_start"
  L6_2 = L0_1.merge
  L7_2 = L2_2
  L8_2 = {}
  L9_2 = L1_2.hero_count
  L8_2.count = L9_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A0_2.spend_currency
  if L3_2 then
    L3_2 = A0_2.spend_price
    if L3_2 then
      L3_2 = A0_2.spend_price
      if 0 < L3_2 then
        L3_2 = application
        L3_2 = L3_2.stat
        L4_2 = L3_2
        L3_2 = L3_2.spent
        L5_2 = {}
        L5_2.mechanics = L2_2
        L6_2 = A0_2.spend_currency
        L5_2.currency = L6_2
        L6_2 = A0_2.spend_price
        L5_2.amount = L6_2
        L6_2 = L22_1.value_by_currency
        L7_2 = A0_2.spend_currency
        L6_2 = L6_2(L7_2)
        L5_2.value = L6_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L25_1.send_start_stat = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_result_status_for_stats
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.args
  L5_2 = L25_1.get_stat_mechanics
  L6_2 = L4_2.point_id
  L5_2 = L5_2(L6_2)
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = L3_2
  L9_2 = L0_1.merge
  L10_2 = L5_2
  L11_2 = {}
  L11_2.count = A2_2
  L12_2 = A0_2.level_value
  L11_2.value = L12_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2.k2 = nil
  L6_2 = L5_2.item
  L5_2.k3 = L6_2
  L5_2.item = nil
  L5_2.k4 = nil
  L5_2.k5 = nil
  L6_2 = L22_1.stat_rewards
  L7_2 = A1_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L25_1.stat_result = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L3_2 = L2_2[A0_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_league_info
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = {}
  L7_2 = L2_2.state
  L7_2 = L7_2.stage
  L6_2.k1 = L7_2
  L7_2 = L26_1
  L6_2.mechanics = L7_2
  L7_2 = L3_2.battle_type
  if L7_2 then
    L7_2 = L3_2.battle_type
    if L7_2 then
      goto lbl_23
    end
  end
  L7_2 = "common"
  ::lbl_23::
  L6_2.k2 = L7_2
  L6_2.item = A0_2
  L6_2.k4 = L4_2
  L6_2.k5 = L5_2
  return L6_2
end

L25_1.get_stat_mechanics = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.goblin_label
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.goblin_cathed
  if L2_2 then
    L2_2 = 1
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = 0
  ::lbl_13::
  L3_2 = "/1"
  L2_2 = L2_2 .. L3_2
  L1_2.caption = L2_2
end

L25_1.update_goblin_label = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._event_completed
  if L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if not L2_2 then
    A0_2._action_update_timer = nil
    A0_2._event_completed = true
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L2_1.show_and_wait
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["titans_pve.lock_event_finished"]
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
      L0_3 = L1_2
      L1_3 = L0_3
      L0_3 = L0_3.get_checker
      L2_3 = "action_is_complete"
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L2_3 = L0_3
        L1_3 = L0_3.process
        L3_3 = L1_2
        L4_3 = {}
        L1_3(L2_3, L3_3, L4_3)
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.pop_delayed
      L1_3(L2_3)
    end
    
    L2_2(L3_2, L4_2)
  else
    L2_2 = L1_2.depths_chaos
    L3_2 = L2_2
    L2_2 = L2_2.get_action_info
    L5_2 = L1_2
    L4_2 = L1_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = L2_2.end_at
    A0_2._action_end_time = L3_2
    A0_2._action_update_timer = 10
  end
end

L25_1.check_event_active = L31_1
return L25_1
