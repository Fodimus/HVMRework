local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "isometric_battle.tutorial.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "isometric_battle.tutorial.decor"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "isometric_battle.depths_chaos_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.isometric_battle.engine"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "isometric_battle.tutorial.light_effect"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "isometric_battle.tutorial.light_road"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.widgets.task_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "isometric_battle.tutorial.rune_point"
L11_1 = L11_1(L12_1)
L12_1 = Sandbox
L12_1 = L12_1.Vector2f
L13_1 = L0_1.class
L14_1 = L4_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  A0_2.grid_scene = L5_2
  L5_2 = A0_2.grid_scene
  L5_2.Visible = false
  L5_2 = L13_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A0_2.scene
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2.grid_scene
  L5_2(L6_2, L7_2)
  L5_2 = {}
  A0_2.map_catch_zone_effects = L5_2
  L5_2 = {}
  A0_2.clear_animation_entitys = L5_2
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2
  L3_2 = A0_2.scene
  L4_2 = A0_2.reskin
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._decor = L1_2
end

L13_1.init_decor = L14_1

function L14_1(A0_2)
  local L1_2
end

L13_1.init_event_data = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.active
  if not L2_2 then
    return
  end
  L2_2 = A0_2.mouse_control
  if L2_2 then
    L2_2 = A0_2.mouse_position
    if not L2_2 then
      L2_2 = L12_1
      L3_2 = 0
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
    end
    A0_2.mouse_position = L2_2
    L2_2 = A0_2.mouse_position
    L3_2 = A0_2.mouse_position
    L3_2 = L3_2.x
    L4_2 = A0_2.player_controller
    L4_2 = L4_2.start_mouse_pos
    L4_2 = L4_2.x
    L3_2 = L3_2 + L4_2
    L4_2 = A1_2.x
    L3_2 = L3_2 - L4_2
    L2_2.x = L3_2
    L2_2 = A0_2.mouse_position
    L3_2 = A0_2.mouse_position
    L3_2 = L3_2.y
    L4_2 = A0_2.player_controller
    L4_2 = L4_2.start_mouse_pos
    L4_2 = L4_2.y
    L3_2 = L3_2 + L4_2
    L4_2 = A1_2.y
    L3_2 = L3_2 - L4_2
    L2_2.y = L3_2
    L3_2 = A0_2
    L2_2 = A0_2.set_camera_offset
    L4_2 = A0_2.mouse_position
    L4_2 = L4_2.x
    L5_2 = A0_2.mouse_position
    L5_2 = L5_2.y
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = L4_1.set_main_hero_destination_point
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L13_1.set_main_hero_destination_point = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2._decor
  if L2_2 then
    L2_2 = A0_2._decor
    L2_2 = L2_2.update
    if L2_2 then
      L2_2 = A0_2._decor
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.main_hero
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.main_hero
    L1_2 = L1_2.delegate
    if L1_2 then
      L1_2 = A0_2.tutorial_move
      if not L1_2 then
        L1_2 = A0_2.model
        L1_2 = L1_2.main_hero
        L2_2 = L1_2
        L1_2 = L1_2.skip_camera_controll
        L1_2 = L1_2(L2_2)
        if not L1_2 then
          L1_2 = A0_2.mouse_control
          if not L1_2 then
            L2_2 = A0_2
            L1_2 = A0_2.set_camera_offset
            L3_2 = A0_2.model
            L3_2 = L3_2.main_hero
            L3_2 = L3_2.delegate
            L3_2 = L3_2.position
            L3_2 = L3_2.x
            L3_2 = -L3_2
            L4_2 = A0_2.model
            L4_2 = L4_2.main_hero
            L4_2 = L4_2.delegate
            L4_2 = L4_2.position
            L4_2 = L4_2.y
            L4_2 = -L4_2
            L1_2(L2_2, L3_2, L4_2)
          end
        end
      end
    end
  end
  L1_2 = A0_2.tutorial_move
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_camera
    L1_2(L2_2)
  end
end

L13_1.update_camera_offset = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1
  L3_2 = A1_2
  L4_2 = A0_2.inverted
  return L2_2(L3_2, L4_2)
end

L13_1.create_unit_object = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.main_thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L1_1.instance
    L1_3 = L0_3.isometric_tutorial
    L2_3 = L1_3
    L1_3 = L1_3.room_interact_controller
    L3_3 = A0_2
    L4_3 = A1_2
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3.battle
      if L3_3 then
    end
    else
      L3_3 = A0_2.thread
      L4_3 = L3_3
      L3_3 = L3_3.AddThread
      L5_3 = A0_2.main_thread
      L3_3(L4_3, L5_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.point_interact = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L1_1.instance
    L1_3 = L0_3.isometric_tutorial
    L2_3 = L1_3
    L1_3 = L1_3.return_from_normal_battle
    L3_3 = A1_2
    L4_3 = A0_2
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.RemoveThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.create_update_thread
    L2_3 = A0_2.update_impl
    L3_3 = A0_2
    L1_3 = L1_3(L2_3, L3_3)
    A0_2.main_thread = L1_3
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.restart_after_normal_battle = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/gradient_back_tutorial"
  return L1_2(L2_2)
end

L13_1.get_background_file = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  A0_2.active = false
  L1_2 = A0_2.objects_map_cnt
  if L1_2 then
    L1_2 = A0_2.objects_map_cnt
    L2_2 = L1_2
    L1_2 = L1_2.reset_selection
    L1_2(L2_2)
  end
end

L13_1.pause_battle = L14_1

function L14_1(A0_2)
  local L1_2
  A0_2.active = true
end

L13_1.end_pause_battle = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2.root_tr
  L5_2 = L5_2.Scale
  L6_2 = A4_2 or L6_2
  if not A4_2 then
    L6_2 = L5_2
  end
  L7_2 = A3_2 or L7_2
  if not A3_2 then
    function L7_2(A0_3)
      local L1_3
      
      return A0_3
    end
  end
  L8_2 = A1_2[1]
  L8_2 = -L8_2
  A0_2.camera_position_x = L8_2
  L8_2 = A1_2[2]
  L8_2 = -L8_2
  A0_2.camera_position_y = L8_2
  L8_2 = L5_1
  L9_2 = L8_2
  L8_2 = L8_2.untransform_world
  L10_2 = {}
  L11_2 = A1_2[1]
  L11_2 = -L11_2
  L10_2.x = L11_2
  L11_2 = A1_2[2]
  L11_2 = -L11_2
  L10_2.y = L11_2
  L11_2 = 0
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L8_2[1]
  L9_2 = L6_2 * L9_2
  L10_2 = application
  L10_2 = L10_2.size
  L10_2 = L10_2.width
  L10_2 = L10_2 / 2
  L9_2 = L9_2 + L10_2
  L10_2 = L8_2[2]
  L10_2 = L6_2 * L10_2
  L11_2 = application
  L11_2 = L11_2.size
  L11_2 = L11_2.height
  L11_2 = L11_2 / 2
  L10_2 = L10_2 + L11_2
  L11_2 = A0_2.root_tr
  L11_2 = L11_2.TranslateX
  L12_2 = A0_2.root_tr
  L12_2 = L12_2.TranslateY
  L13_2 = 0
  while A2_2 > L13_2 do
    L14_2 = coroutine
    L14_2 = L14_2.yield
    L14_2 = L14_2()
    L13_2 = L13_2 + L14_2
    L15_2 = L7_2
    L16_2 = math
    L16_2 = L16_2.min
    L17_2 = L13_2 / A2_2
    L18_2 = 1
    L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = A0_2.root_tr
    L17_2 = L6_2 - L5_2
    L17_2 = L15_2 * L17_2
    L17_2 = L5_2 + L17_2
    L16_2.Scale = L17_2
    L16_2 = A0_2.root_tr
    L17_2 = L9_2 - L11_2
    L17_2 = L15_2 * L17_2
    L17_2 = L11_2 + L17_2
    L16_2.TranslateX = L17_2
    L16_2 = A0_2.root_tr
    L17_2 = L10_2 - L12_2
    L17_2 = L15_2 * L17_2
    L17_2 = L12_2 + L17_2
    L16_2.TranslateY = L17_2
  end
  L14_2 = A0_2.root_tr
  L14_2.Scale = L6_2
  L14_2 = A0_2.root_tr
  L14_2.TranslateX = L9_2
  L14_2 = A0_2.root_tr
  L14_2.TranslateY = L10_2
  L14_2 = L0_1.pause
  L15_2 = 0.2
  L14_2(L15_2)
end

L13_1.move_camera_to = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = A3_2
    if L0_3 then
      L0_3 = ui_event_sound
      L1_3 = "tinkle_click_06"
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.create_light_effect
      L2_3 = A1_2
      L3_3 = A0_2.model
      L3_3 = L3_3.main_hero
      L0_3(L1_3, L2_3, L3_3)
    end
    L0_3 = nil
    L1_3 = A1_2.delegate
    if L1_3 then
      L1_3 = A0_2.ui
      L2_3 = L1_3
      L1_3 = L1_3.object_to_ui_pos
      L3_3 = A1_2.delegate
      L1_3 = L1_3(L2_3, L3_3)
      L0_3 = L1_3
    end
    L1_3 = L0_1.pause
    L2_3 = A2_2
    L1_3(L2_3)
    L1_3 = A0_2.thread
    L2_3 = L1_3
    L1_3 = L1_3.RemoveThread
    L3_3 = A0_2.main_thread
    L1_3(L2_3, L3_3)
    L1_3 = L1_1.instance
    L2_3 = A0_2.model
    L3_3 = L2_3
    L2_3 = L2_3.get_data_to_store
    L2_3 = L2_3(L3_3)
    L3_3 = L1_3.isometric_tutorial
    L4_3 = L3_3
    L3_3 = L3_3.collect_battle_chest
    L5_3 = A1_2
    L6_3 = L2_3
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3)
    L5_3 = A0_2.ui
    L6_3 = L5_3
    L5_3 = L5_3.drop_chest_rewards
    L7_3 = L3_3
    L8_3 = L4_3
    L9_3 = A1_2
    L10_3 = L0_3
    L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
    L5_3 = A0_2.thread
    L6_3 = L5_3
    L5_3 = L5_3.AddThread
    L7_3 = A0_2.main_thread
    L5_3(L6_3, L7_3)
  end
  
  L4_2(L5_2, L6_2)
end

L13_1.collect_battle_chest = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L0_1.pause
    L1_3 = A2_2
    L0_3(L1_3)
    L0_3 = A0_2.thread
    L1_3 = L0_3
    L0_3 = L0_3.RemoveThread
    L2_3 = A0_2.main_thread
    L0_3(L1_3, L2_3)
    L0_3 = L1_1.instance
    L1_3 = A0_2.model
    L2_3 = L1_3
    L1_3 = L1_3.get_data_to_store
    L1_3 = L1_3(L2_3)
    L2_3 = L0_3.isometric_tutorial
    L3_3 = L2_3
    L2_3 = L2_3.collect_money_item
    L4_3 = A1_2
    L5_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3)
    L3_3 = A0_2.ui
    L4_3 = L3_3
    L3_3 = L3_3.drop_chest_rewards
    L5_3 = L2_3
    L6_3 = {}
    L7_3 = A1_2
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = A0_2.thread
    L4_3 = L3_3
    L3_3 = L3_3.AddThread
    L5_3 = A0_2.main_thread
    L3_3(L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.collect_money_chest = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L0_1.pause
    L1_3 = A2_2
    L0_3(L1_3)
    L0_3 = L1_1.instance
    L1_3 = L0_3.isometric_tutorial
    L2_3 = L1_3
    L1_3 = L1_3.prepear_battle_drop_rewards
    L3_3 = A1_2
    L1_3, L2_3 = L1_3(L2_3, L3_3)
    L3_3 = A0_2.ui
    L4_3 = L3_3
    L3_3 = L3_3.drop_chest_rewards
    L5_3 = L1_3
    L6_3 = L2_3
    L7_3 = A1_2.unit
    L3_3(L4_3, L5_3, L6_3, L7_3)
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.drop_battle_rewards = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._decor
  if L2_2 then
    L2_2 = A0_2._decor
    L3_2 = L2_2
    L2_2 = L2_2.register_collectable
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L13_1.register_collectable = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.map_catch_zone_effects
  if L2_2 then
    L2_2 = A1_2.model
    L2_2 = L2_2.config
    L2_2 = L2_2.size_mod
    if not L2_2 then
      L2_2 = 1
    end
    L3_2 = L2_2 * 1.5
    L4_2 = {}
    L5_2 = L6_1.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.HeroMoonWitch_ring
    L4_2.def = L5_2
    L5_2 = {}
    L6_2 = A1_2.position
    L6_2 = L6_2.x
    L7_2 = A1_2.position
    L7_2 = L7_2.y
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.origin = L5_2
    L5_2 = {}
    L6_2 = L3_2
    L7_2 = L3_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.scale = L5_2
    L5_2 = A0_2.map_effects_container
    L4_2.container = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.add_effect
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.map_catch_zone_effects
    L7_2 = A1_2.model
    L7_2 = L7_2.unit_id
    L6_2[L7_2] = L5_2
  end
end

L13_1.add_enemy_catch_effect = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A4_2 or nil
  if not A4_2 then
    function L5_2(A0_3)
      local L1_3
      
      return A0_3
    end
  end
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A0_2.camera_position_x
    L1_3 = A0_2.camera_position_y
    L2_3 = 1
    L3_3 = A1_2
    L4_3 = 1
    for L5_3 = L2_3, L3_3, L4_3 do
      L6_3 = A1_2
      L6_3 = L5_3 / L6_3
      L7_3 = L5_2
      L8_3 = L6_3
      L7_3 = L7_3(L8_3)
      L6_3 = L7_3
      L7_3 = L0_1.pause
      L8_3 = A2_2
      L7_3(L8_3)
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.set_camera_offset
      L9_3 = L0_3
      L10_3 = A3_2
      L10_3 = L6_3 * L10_3
      L11_3 = L5_3 % 2
      L11_3 = L11_3 * 2
      L11_3 = L11_3 - 1
      L10_3 = L10_3 * L11_3
      L10_3 = L1_3 + L10_3
      L7_3(L8_3, L9_3, L10_3)
      A0_2.force_camera = true
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.update_camera
      L7_3(L8_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L13_1.shake_camera_y = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.dark_fade
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.dark_unfade = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.screen_scene
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Color
  L5_2 = A1_2
  L6_2 = A1_2
  L7_2 = A1_2
  L8_2 = 1
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not A2_2 then
    L3_2.Color = L4_2
  else
    L5_2 = L0_1.new
    L6_2 = {}
    L7_2 = Sandbox
    L7_2 = L7_2.ControllerColor
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L8_2 = L3_2.Color
    L6_2.Begin = L8_2
    L6_2.End = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1.new
    L7_2 = {}
    L8_2 = Sandbox
    L8_2 = L8_2.Processor
    L8_2 = L8_2()
    L7_2.Controller = L5_2
    L7_2.Time = A2_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.Start
    L7_2(L8_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L13_1.dark_fade = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.model
  if L2_2 then
    L2_2 = A0_2.model
    if L2_2 then
      L2_2 = A0_2.model
      L2_2 = L2_2.main_hero
    end
    if L2_2 then
      L3_2 = {}
      L4_2 = A1_2.position
      L4_2 = L4_2.x
      L5_2 = A1_2.position
      L5_2 = L5_2.y
      L3_2[1] = L4_2
      L3_2[2] = L5_2
      L4_2 = L7_1.calc_distance_sq
      L5_2 = L3_2
      L6_2 = L2_2.position
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = math
      L5_2 = L5_2.sqrt
      L6_2 = L4_2
      return L5_2(L6_2)
    end
  end
end

L13_1.check_sound_distance = L14_1
L14_1 = "/images/animations/isometric_tutorial_"
L15_1 = {}
L16_1 = {}
L17_1 = 0
L18_1 = 0
L16_1[1] = L17_1
L16_1[2] = L18_1
L17_1 = {}
L18_1 = 15
L19_1 = -15
L17_1[1] = L18_1
L17_1[2] = L19_1
L18_1 = {}
L19_1 = -15
L20_1 = -15
L18_1[1] = L19_1
L18_1[2] = L20_1
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.delegate
  if L4_2 and A2_2 then
    L4_2 = A2_2.delegate
    if L4_2 then
      L4_2 = 1
      L5_2 = 3
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L9_2 = A1_2
        L8_2 = A1_2.get_unit_scale
        L8_2 = L8_2(L9_2)
        L8_2 = L8_2 * 1.25
        L9_2 = {}
        L10_2 = L14_1
        L11_2 = "light.nxa"
        L10_2 = L10_2 .. L11_2
        L9_2.skelet = L10_2
        L9_2.scale = L8_2
        L9_2.owner = A1_2
        L9_2.target = A2_2
        L10_2 = L15_1[L7_2]
        L9_2.ofset = L10_2
        L10_2 = L8_1
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        L12_2 = A0_2
        L11_2 = A0_2.add_animation_entity
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L12_2 = L10_2
        L11_2 = L10_2.put_to_battle
        L13_2 = A0_2
        L11_2(L12_2, L13_2)
        if A3_2 then
          L12_2 = L10_2
          L11_2 = L10_2.drop_to_hero
          L11_2(L12_2)
        else
          L12_2 = L10_2
          L11_2 = L10_2.start_drop
          L11_2(L12_2)
        end
      end
    end
  end
end

L13_1.create_light_effect = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.isometric_tutorial
  L2_2 = L2_2.config
  L3_2 = L2_2.tower_collected
  L3_2 = L3_2 == 1
  L4_2 = A0_2.model
  L5_2 = 6
  L6_2 = L0_1.ifind
  L7_2 = L4_2.interest_points
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._interest_type
    L1_3 = L1_3 == "chest"
    return L1_3
  end
  
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = L0_1.ifind
  L9_2 = L4_2.interest_points
  
  function L10_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._interest_type
    L1_3 = L1_3 == "battle_tower"
    return L1_3
  end
  
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  if not L9_2 then
    return
  end
  if L3_2 or not L7_2 then
    L9_2.available = false
    L10_2 = L9_2.delegate
    L11_2 = L10_2
    L10_2 = L10_2.interact
    L10_2(L11_2)
  end
  if L7_2 then
    L7_2.available = L3_2
    L10_2 = L7_2.delegate
    if L10_2 then
      L10_2 = L7_2.delegate
      L10_2 = L10_2.bars
      L11_2 = L10_2
      L10_2 = L10_2.set_size
      L12_2 = {}
      L13_2 = 82
      L14_2 = 50
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L10_2(L11_2, L12_2)
    end
    if not L3_2 then
      L10_2 = L7_2.delegate
      if L10_2 then
        L10_2 = L7_2.delegate
        L10_2 = L10_2.bars
        L11_2 = L10_2
        L10_2 = L10_2.hide
        L10_2(L11_2)
      end
      L10_2 = Sandbox
      L10_2 = L10_2.ContainerBlend
      L10_2 = L10_2()
      L11_2 = images
      L11_2 = L11_2.isometric_tutorial
      L11_2 = L11_2.key
      L12_2 = L0_1.new
      L13_2 = {}
      L14_2 = Sandbox
      L14_2 = L14_2.SpriteBox
      L14_2 = L14_2()
      L13_2.Image = L11_2
      L15_2 = {}
      L16_2 = L11_2.Width
      L16_2 = -L16_2
      L16_2 = L16_2 / 2
      L17_2 = L11_2.Height
      L17_2 = -L17_2
      L17_2 = L17_2 / 2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2.Pos = L15_2
      L15_2 = {}
      L16_2 = L11_2.Width
      L17_2 = L11_2.Height
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2.Size = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L14_2 = L10_2
      L13_2 = L10_2.AddObject
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L10_2.Order = 100500
      L14_2 = L10_2
      L13_2 = L10_2.GetTransformModificator
      L13_2 = L13_2(L14_2)
      L14_2 = {}
      L15_2 = 130
      L16_2 = -20
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.Translate = L14_2
      L13_2.Scale = 0.55
      L14_2 = L9_2.delegate
      L14_2 = L14_2.root
      L16_2 = L14_2
      L15_2 = L14_2.AddObject
      L17_2 = L10_2
      L15_2(L16_2, L17_2)
      L15_2 = L10_1
      L16_2 = {}
      L17_2 = L5_1
      L18_2 = L17_2
      L17_2 = L17_2.transform_world
      L19_2 = L7_1.vec_sum
      L20_2 = L7_2.center_position
      L21_2 = {}
      L22_2 = 0
      L23_2 = -100
      L21_2[1] = L22_2
      L21_2[2] = L23_2
      L19_2, L20_2, L21_2, L22_2, L23_2 = L19_2(L20_2, L21_2)
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L16_2.pos = L17_2
      L17_2 = {}
      L18_2 = 100
      L19_2 = 82
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L16_2.size = L17_2
      L17_2 = A0_2.ui_scale
      if not L17_2 then
        L17_2 = 2
      end
      L16_2.scale = L17_2
      L17_2 = fonts
      L17_2 = L17_2.ng_main_17_ol
      L16_2.font = L17_2
      L17_2 = TRSTR
      L17_2 = L17_2["isometric_tutorial.island_5.key"]
      L16_2.text = L17_2
      L16_2.text2 = "0/1"
      L16_2.image = L11_2
      L16_2.image_ratio = 0.6
      L15_2 = L15_2(L16_2)
      L16_2 = A0_2.scene
      L17_2 = L16_2
      L16_2 = L16_2.AddObject
      L18_2 = L15_2._root
      L16_2(L17_2, L18_2)
      L16_2 = L7_2.delegate
      
      function L17_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = L15_2
        if L1_3 then
          L1_3 = L10_2
          L2_3 = L1_3
          L1_3 = L1_3.RemoveFromScene
          L1_3(L2_3)
          L1_3 = L15_2
          L2_3 = L1_3
          L1_3 = L1_3.change_progress
          L3_3 = 1
          L1_3(L2_3, L3_3)
          L1_3 = L0_1.pause
          L2_3 = 0.5
          L1_3(L2_3)
          L1_3 = L15_2
          L2_3 = L1_3
          L1_3 = L1_3.destroy
          L1_3(L2_3)
          L1_3 = A0_3.bars
          L2_3 = L1_3
          L1_3 = L1_3.show
          L1_3(L2_3)
        end
        L7_2.available = true
      end
      
      L16_2._on_tower_return = L17_2
    end
  end
end

L13_1.setup_tower_chest = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = 6
  L2_2 = L0_1.ifind
  L3_2 = A0_2.model
  L3_2 = L3_2.interest_points
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._interest_type
    L1_3 = L1_3 == "chest"
    return L1_3
  end
  
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L3_2 then
    L4_2 = L3_2.delegate
    if L4_2 then
      L4_2 = L3_2.delegate
      L4_2 = L4_2._on_tower_return
      if L4_2 then
        L4_2 = L3_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2._on_tower_return
        L4_2(L5_2)
    end
    else
      L3_2.available = true
    end
  end
end

L13_1.update_tower_chest = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 40
L19_1 = 30
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1[1] = L17_1
L17_1 = {}
L18_1 = 30
L19_1 = 90
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1[2] = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.ligth_road
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "ligth_road exist"
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.model
  if L3_2 then
    L4_2 = L3_2.interest_points
    if L4_2 then
      L4_2 = L3_2.anchor_cache
      if L4_2 then
        L4_2 = L0_1.ifind
        L5_2 = L3_2.interest_points
        
        function L6_2(A0_3)
          local L1_3, L2_3
          L1_3 = A0_3._interest_type
          L1_3 = L1_3 == "equipment_chest"
          return L1_3
        end
        
        L4_2, L5_2 = L4_2(L5_2, L6_2)
        if A2_2 then
          L6_2 = A2_2.task_id
          if L6_2 then
            goto lbl_28
          end
        end
        L6_2 = nil
        ::lbl_28::
        L7_2 = nil
        L8_2 = ipairs
        L9_2 = L3_2.task_points
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L12_2.island_id
          if L13_2 == A1_2 then
            if L6_2 then
              L13_2 = L12_2.task_id
              if L6_2 ~= L13_2 then
                goto lbl_42
              end
            end
            L7_2 = L12_2
          end
          ::lbl_42::
        end
        L8_2 = L3_2.anchor_cache
        L8_2 = L8_2[A1_2]
        L8_2 = L8_2.island_monsters
        if not L8_2 then
          L8_2 = {}
        end
        if A2_2 then
          L9_2 = A2_2.skip_chest
          if L9_2 then
            L5_2 = nil
          end
          L9_2 = A2_2.only_battle_unit
          if L9_2 then
            L5_2 = nil
            L9_2 = {}
            L8_2 = L9_2
          end
        end
        L9_2 = L9_1
        L10_2 = A0_2
        L11_2 = {}
        L11_2.island_id = A1_2
        L12_2 = A2_2 or L12_2
        if A2_2 then
          L12_2 = A2_2.runes
        end
        L11_2.runes = L12_2
        L12_2 = L3_2.main_hero
        L11_2.owner = L12_2
        L11_2.chest = L5_2
        L11_2.task_point = L7_2
        L11_2.enemes = L8_2
        L11_2.scale = 0.6
        L12_2 = L14_1
        L13_2 = "small_circle.nxa"
        L12_2 = L12_2 .. L13_2
        L11_2.skelet = L12_2
        L12_2 = {}
        L13_2 = L16_1[A1_2]
        L12_2.chest = L13_2
        L13_2 = {}
        L14_2 = 16
        L15_2 = -16
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L12_2.task_point = L13_2
        L11_2.ofset = L12_2
        L9_2 = L9_2(L10_2, L11_2)
        L11_2 = A0_2
        L10_2 = A0_2.add_animation_entity
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
        L11_2 = L9_2
        L10_2 = L9_2.put_to_battle
        L12_2 = A0_2
        L10_2(L11_2, L12_2)
        A0_2.ligth_road = L9_2
        L11_2 = L9_2
        L10_2 = L9_2.pursue_goal
        L10_2(L11_2)
      end
    end
  end
end

L13_1.create_ligth_road = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.ligth_road
  if L1_2 then
    L1_2 = A0_2.ligth_road
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2.ligth_road = nil
  end
end

L13_1.destroy_ligth_road = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ligth_road
  if L1_2 then
    L1_2 = A0_2.ligth_road
    L2_2 = L1_2
    L1_2 = L1_2.make_visible
    L3_2 = {}
    L3_2.alpha = 0
    L3_2.time = 0.5
    L1_2(L2_2, L3_2)
  end
end

L13_1.hide_ligth_road = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ligth_road
  if L1_2 then
    L1_2 = A0_2.ligth_road
    L2_2 = L1_2
    L1_2 = L1_2.make_visible
    L3_2 = {}
    L3_2.alpha = 1
    L3_2.time = 0.5
    L1_2(L2_2, L3_2)
  end
end

L13_1.show_ligth_road = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.clear_animation_entitys
  L2_2[A1_2] = true
  L2_2 = A0_2.have_clear_entitys
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = L2_2 + 1
  A0_2.have_clear_entitys = L2_2
end

L13_1.remove_animation_entitys = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.process_animation_entitys
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.have_clear_entitys
  if L2_2 then
    L2_2 = A0_2.have_clear_entitys
    if 0 < L2_2 then
      L2_2 = A0_2.animation_entitys
      L3_2 = #L2_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = L2_2[L7_2]
        L9_2 = A0_2.clear_animation_entitys
        L9_2 = L9_2[L8_2]
        if L9_2 then
          L9_2 = table
          L9_2 = L9_2.remove
          L10_2 = L2_2
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
          L9_2 = A0_2.have_clear_entitys
          L9_2 = L9_2 - 1
          A0_2.have_clear_entitys = L9_2
        end
        L9_2 = A0_2.have_clear_entitys
        if L9_2 <= 0 then
          break
        end
      end
      L4_2 = {}
      A0_2.clear_animation_entitys = L4_2
      A0_2.have_clear_entitys = 0
    end
  end
end

L13_1.process_animation_entitys = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.objects_map_cnt
  if L1_2 then
    L1_2 = A0_2.objects_map_cnt
    L2_2 = L1_2
    L1_2 = L1_2.reset_buildings_list
    L1_2(L2_2)
  end
end

L13_1.on_right_camp_update = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.model
  L2_2 = L2_2.main_hero
  if L2_2 then
    L3_2 = A1_2.activator
    if L3_2 then
      L3_2 = A1_2.activator
      L3_2.time_to_activation = 0.1
    end
    L3_2 = {}
    L4_2 = A1_2.position
    L4_2 = L4_2[1]
    L4_2 = L4_2 - 80
    L5_2 = A1_2.position
    L5_2 = L5_2[2]
    L5_2 = L5_2 + 15
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.destination_priority = L3_2
  end
end

L13_1.on_battle_hover_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.tile_size
  L2_2 = L2_2 / 64
  L3_2 = L11_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.put_to_battle
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.load_visual
  L6_2 = {}
  L6_2.scale = L2_2
  L4_2(L5_2, L6_2)
end

L13_1.add_battle_rune = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.quests
    if not L2_2 then
      L2_2 = {}
    end
    L2_2 = L2_2[1]
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.on_active_person_click
      L3_2(L4_2)
    end
  end
end

L13_1.on_quest_person_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2._attach_quest
    L4_2 = L2_2
    L3_2 = L2_2.on_quest_target_click
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L13_1.on_quest_target_click = L17_1
return L13_1
