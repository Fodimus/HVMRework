local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.base_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = "MainScene"
  L3_2 = "IsometricTutorialScene"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2._scene = L1_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.complete
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._intro_thread
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.RemoveThread
    L4_2 = A0_2._intro_thread
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._intro_thread
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
    A0_2._intro_thread = nil
  end
end

L3_1.complete = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "model.commands"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.isometric_tutorial_complete
  L3_2 = {}
  L4_2 = A0_2._line
  L3_2.line = L4_2
  L4_2 = A0_2._next_stage
  L3_2.stage = L4_2
  L3_2.progress = A1_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L3_1.create_complete_command = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.current_scene
  L2_2 = true
  while not L1_2 do
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
    L1_2 = L2_1.current_scene
  end
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.instance
  L4_2 = L3_2.isometric_tutorial
  L5_2 = L4_2
  L4_2 = L4_2.get_tutorial_progress_data
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.name
  if L5_2 ~= "IsometricTutorialScene" then
    L2_2 = false
    L5_2 = L2_1
    L6_2 = L5_2
    L5_2 = L5_2.present
    L7_2 = "IsometricTutorialScene"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L1_2 = L2_1.current_scene
  end
  while true do
    L5_2 = L1_2.name
    if L5_2 == "IsometricTutorialScene" then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
    L1_2 = L2_1.current_scene
  end
  if not L2_2 then
    L5_2 = L3_1.prepear_units_for_play
    L6_2 = L4_2
    L5_2(L6_2)
  end
end

L3_1.show_tutorial_scene = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = require
  L4_2 = "model.commands"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.isometric_tutorial_complete
  L4_2 = {}
  L5_2 = A0_2._line
  L4_2.line = L5_2
  L4_2.stage = A1_2
  L4_2.progress = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "client.context"
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.instance
  L6_2 = L4_2
  L5_2 = L4_2.execute
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
end

L3_1.send_complete_command = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.name
  if L2_2 ~= "IsometricTutorialScene" then
    return
  end
  L2_2 = L1_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2.task_points
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L0_1.ifind
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.task_id
    L2_3 = A0_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 then
    L6_2 = L5_2.available
    if not L6_2 then
      L6_2 = L2_2.nearest_poi
      if L6_2 then
        L6_2 = L2_2.nearest_poi
        L7_2 = L6_2
        L6_2 = L6_2.deactivate
        L6_2(L7_2)
      end
      L7_2 = L5_2
      L6_2 = L5_2.activate
      L6_2(L7_2)
      L7_2 = L2_2
      L6_2 = L2_2.update_nearest_interest_point
      L6_2(L7_2)
      L7_2 = L1_2
      L6_2 = L1_2.update_task_label
      L6_2(L7_2)
    else
      L7_2 = L1_2
      L6_2 = L1_2.show_task_panel
      L6_2(L7_2)
    end
  end
  return L5_2
end

L3_1.activate_task = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  L2_2.island_id = 1
  return L2_2
end

L3_1.get_progress_data = L4_1

function L4_1(A0_2)
  local L1_2
  while true do
    L1_2 = L2_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L1_2 = L2_1.current_scene
      L1_2 = L1_2.top_modal
      L1_2 = L1_2.is_a
      L1_2 = L1_2[A0_2]
      if L1_2 then
        L1_2 = L2_1.current_scene
        L1_2 = L1_2.top_modal
        return L1_2
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L3_1.wait_window = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A0_2 then
    return
  end
  while true do
    L2_2 = A1_2.current_scene
    if L2_2 then
      L2_2 = A1_2.current_scene
      L2_2 = L2_2.name
      if L2_2 == "IsometricTutorialScene" then
        break
      end
    end
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2()
  end
  L2_2 = L0_1.pause
  L3_2 = 0.3
  L2_2(L3_2)
  L2_2 = A1_2.current_scene
  L3_2 = L2_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.main_hero
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.stop_move
    L4_2(L5_2)
  end
  L4_2 = L2_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_info"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L2_2.notification_popup
    if L5_2 then
      L5_2 = L2_2.notification_popup
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = L2_2.gui
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "heroes_info"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L8_2 = L8_2["isometric_tutor.equip_after_loss_hint"]
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L3_1.show_upgrade_hint_after_loss = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.main_hero
  if L4_2 then
    L5_2 = L4_2.delegate
    if L5_2 then
      L5_2 = L4_2.delegate
      L5_2._run_animation = "MoveSnd"
    end
  end
  L5_2 = L3_2.enemy_battle_units
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L3_2.ally_battle_units
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L3_2.interest_points
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = A0_2.start_island
  if not L8_2 then
    L8_2 = 1
  end
  L9_2 = A0_2.step
  if not L9_2 then
    L9_2 = 0
  end
  L10_2 = L5_2[2]
  if not L10_2 then
    L10_2 = {}
  end
  L11_2 = L10_2[1]
  L12_2 = L6_2[2]
  if not L12_2 then
    L12_2 = {}
  end
  L13_2 = L12_2[1]
  if L11_2 then
    L15_2 = L11_2
    L14_2 = L11_2.mute_sound
    L14_2(L15_2)
    L11_2._force_target = L13_2
    L11_2.global_cd = 4
    L11_2.opponent_unit = L13_2
    L11_2.plot_battle = true
  end
  if L13_2 then
    L13_2.available = false
    L13_2.interacted = true
    L15_2 = L13_2
    L14_2 = L13_2.mute_sound
    L14_2(L15_2)
    L13_2._force_target = L11_2
    L13_2.global_cd = 8
  end
  L14_2 = L5_2[3]
  L10_2 = L14_2 or L10_2
  if not L14_2 then
    L14_2 = {}
    L10_2 = L14_2
  end
  L11_2 = L10_2[1]
  L14_2 = L6_2[3]
  L12_2 = L14_2 or L12_2
  if not L14_2 then
    L14_2 = {}
    L12_2 = L14_2
  end
  L13_2 = L12_2[1]
  if L11_2 then
    L15_2 = L11_2
    L14_2 = L11_2.mute_sound
    L14_2(L15_2)
    L11_2.opponent_unit = L13_2
    L11_2.plot_battle = true
  end
  if L13_2 then
    L13_2.available = false
    L13_2.interacted = true
    L14_2 = L2_2.portal_ray
    if L14_2 then
      L14_2 = L2_2.portal_ray
      L15_2 = L14_2
      L14_2 = L14_2.make_visible
      L16_2 = {}
      L16_2.alpha = 0
      L16_2.time = 0.1
      L14_2(L15_2, L16_2)
    end
  else
    L14_2 = L2_2.portal
    if L14_2 then
      L14_2 = L2_2.portal
      L15_2 = L14_2
      L14_2 = L14_2.start_animation
      L16_2 = "Idle"
      L17_2 = true
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  L14_2 = L5_2[4]
  L10_2 = L14_2 or L10_2
  if not L14_2 then
    L14_2 = {}
    L10_2 = L14_2
  end
  L11_2 = L10_2[1]
  L14_2 = L10_2[2]
  if L11_2 then
    L15_2 = L11_2.config
    L15_2 = L15_2.battle_id
    if L15_2 == 3 then
      L15_2 = L10_2[2]
      L14_2 = L15_2
      L11_2.plot_battle = true
    else
      L14_2 = L11_2
    end
  end
  if L14_2 then
    L15_2 = L14_2.activator
    L16_2 = L14_2.radius
    L16_2 = L16_2 * 4
    L16_2 = L16_2 ^ 2
    L16_2 = L16_2 * 2
    L15_2.activation_radius = L16_2
    L15_2 = L0_1.ifind
    L16_2 = L7_2
    
    function L17_2(A0_3)
      local L1_3
      L1_3 = A0_3._interest_type
      L1_3 = L1_3 == "chest"
      return L1_3
    end
    
    L15_2, L16_2 = L15_2(L16_2, L17_2)
    if L16_2 then
      L14_2.poi_defend = L16_2
      L18_2 = L16_2
      L17_2 = L16_2.on_defender_attach
      L17_2(L18_2)
    end
  end
  L15_2 = L2_2._decor
  if L15_2 then
    L15_2 = L2_2._decor
    L15_2 = L15_2._cache_anim
    if L15_2 then
      goto lbl_141
    end
  end
  L15_2 = {}
  ::lbl_141::
  L16_2 = L15_2.big_light
  if L16_2 then
    if 4 < L8_2 then
      L17_2 = L16_2.root
      L17_2.Visible = false
    elseif L8_2 == 4 and 3 <= L9_2 then
      L18_2 = L16_2
      L17_2 = L16_2.start_animation
      L19_2 = "Accumulation"
      L20_2 = true
      L17_2(L18_2, L19_2, L20_2)
    else
      L18_2 = L16_2
      L17_2 = L16_2.make_visible
      L19_2 = {}
      L19_2.alpha = 0
      L19_2.time = 0.1
      L17_2(L18_2, L19_2)
    end
  end
  if 4 < L8_2 then
    L17_2 = L2_2.dark_bridge
    if L17_2 then
      L18_2 = L17_2.root
      L18_2.Visible = false
    end
  end
  L17_2 = L5_2[5]
  L10_2 = L17_2 or L10_2
  if not L17_2 then
    L17_2 = {}
    L10_2 = L17_2
  end
  L11_2 = L10_2[1]
  L14_2 = L10_2[2]
  L17_2 = L6_2[5]
  L12_2 = L17_2 or L12_2
  if not L17_2 then
    L17_2 = {}
    L12_2 = L17_2
  end
  L13_2 = L12_2[1]
  L17_2 = nil
  if L13_2 then
    L13_2.available = false
    L13_2.interacted = true
    L19_2 = L13_2
    L18_2 = L13_2.mute_sound
    L18_2(L19_2)
    L13_2._force_target = L11_2
    L13_2.global_cd = 8
  end
  if L11_2 then
    L18_2 = L11_2.config
    L18_2 = L18_2.battle_id
    if L18_2 == 8 then
      L14_2 = L11_2
    else
      L11_2.tutor_type = "tutor_pack"
      L19_2 = L11_2
      L18_2 = L11_2.mute_sound
      L18_2(L19_2)
      L11_2._force_target = L13_2
      L11_2.global_cd = 4
      L11_2.plot_battle = true
      L17_2 = L11_2
      L18_2 = L2_2._decor
      if L18_2 then
        L18_2 = L2_2._decor
        L18_2 = L18_2._mobs
        if L18_2 then
          L18_2 = L2_2._decor
          L18_2 = L18_2._mobs
          L18_2 = L18_2[5]
          if not L18_2 then
            L18_2 = {}
          end
          L19_2 = ipairs
          L20_2 = L18_2
          L19_2, L20_2, L21_2 = L19_2(L20_2)
          for L22_2, L23_2 in L19_2, L20_2, L21_2 do
            L24_2 = L23_2.pos_transform
            L24_2.ScaleX = -1
            L25_2 = L23_2
            L24_2 = L23_2.mute_sound
            L24_2(L25_2)
          end
        end
      end
    end
  end
  if not L17_2 then
    L18_2 = L2_2._decor
    if L18_2 then
      L18_2 = L2_2._decor
      L18_2 = L18_2._mobs
      if L18_2 then
        L18_2 = L2_2._decor
        L18_2 = L18_2._mobs
        L18_2 = L18_2[5]
        if not L18_2 then
          L18_2 = {}
        end
        L19_2 = ipairs
        L20_2 = L18_2
        L19_2, L20_2, L21_2 = L19_2(L20_2)
        for L22_2, L23_2 in L19_2, L20_2, L21_2 do
          L25_2 = L23_2
          L24_2 = L23_2.mute_sound
          L24_2(L25_2)
          L25_2 = L23_2
          L24_2 = L23_2.destroy
          L24_2(L25_2)
        end
      end
    end
  end
  if L14_2 then
    L18_2 = L14_2.activator
    L19_2 = L14_2.radius
    L19_2 = L19_2 * 4
    L19_2 = L19_2 ^ 2
    L18_2.activation_radius = L19_2
    L18_2 = L0_1.ifind
    L19_2 = L7_2
    
    function L20_2(A0_3)
      local L1_3
      L1_3 = A0_3._interest_type
      L1_3 = L1_3 == "chest"
      return L1_3
    end
    
    L18_2, L19_2 = L18_2(L19_2, L20_2)
    if L19_2 then
      L14_2.poi_defend = L19_2
      L21_2 = L19_2
      L20_2 = L19_2.on_defender_attach
      L20_2(L21_2)
    end
    L14_2.direction = 1
  end
  L18_2 = L5_2[6]
  L10_2 = L18_2 or L10_2
  if not L18_2 then
    L18_2 = {}
    L10_2 = L18_2
  end
  L11_2 = L10_2[1]
  L18_2 = L6_2[6]
  L12_2 = L18_2 or L12_2
  if not L18_2 then
    L18_2 = {}
    L12_2 = L18_2
  end
  L13_2 = L12_2[1]
  L18_2 = nil
  if L11_2 then
    L11_2.tutor_type = "rescue"
    L11_2.opponent_unit = L13_2
    L11_2.plot_battle = true
    L18_2 = L11_2
  end
  L20_2 = L2_2
  L19_2 = L2_2.setup_tower_chest
  L19_2(L20_2)
  if L13_2 then
    L19_2 = L13_2.delegate
    L20_2 = L19_2
    L19_2 = L19_2.make_visible
    L21_2 = {}
    L21_2.alpha = 0
    L21_2.time = 0.1
    L19_2(L20_2, L21_2)
  end
  L19_2 = L5_2[7]
  L10_2 = L19_2 or L10_2
  if not L19_2 then
    L19_2 = {}
    L10_2 = L19_2
  end
  L19_2 = L10_2[1]
  L20_2 = L6_2[7]
  L12_2 = L20_2 or L12_2
  if not L20_2 then
    L20_2 = {}
    L12_2 = L20_2
  end
  L13_2 = L12_2[1]
  L20_2 = L12_2[2]
  L21_2 = L6_2[3]
  if not L21_2 then
    L21_2 = {}
  end
  L21_2 = L21_2[1]
  if L19_2 then
    L19_2.tutor_type = "tutor_quest"
    L19_2.direction = 1
    L19_2.plot_battle = true
    L22_2 = L19_2.delegate
    if L22_2 then
      L22_2 = L19_2.delegate
      L22_2 = L22_2.skeleton
      L23_2 = L22_2.container
      L24_2 = L23_2
      L23_2 = L23_2.GetTransformModificator
      L23_2 = L23_2(L24_2)
      L23_2.TranslateX = 100
    end
    if L21_2 then
      L22_2 = L2_2._decor
      if L22_2 then
        L22_2 = L2_2._decor
        L22_2 = L22_2._mobs
        L22_2 = L22_2[7]
        if not L22_2 then
          L22_2 = {}
        end
        L23_2 = ipairs
        L24_2 = L22_2
        L23_2, L24_2, L25_2 = L23_2(L24_2)
        for L26_2, L27_2 in L23_2, L24_2, L25_2 do
          L29_2 = L27_2
          L28_2 = L27_2.start_animation
          L30_2 = "atk"
          L31_2 = true
          L28_2(L29_2, L30_2, L31_2)
          L29_2 = L27_2
          L28_2 = L27_2.mute_sound
          L28_2(L29_2)
        end
      end
    end
  else
    L22_2 = L1_2.battle
    L22_2 = L22_2._decor
    if L22_2 then
      L22_2 = L1_2.battle
      L22_2 = L22_2._decor
      L22_2 = L22_2._cache_anim
      if L22_2 then
        goto lbl_367
      end
    end
    L22_2 = {}
    ::lbl_367::
    L23_2 = L22_2.castle
    if L23_2 then
      L25_2 = L23_2
      L24_2 = L23_2.start_animation
      L26_2 = "Idle_opened"
      L27_2 = true
      L24_2(L25_2, L26_2, L27_2)
    end
  end
  if L13_2 then
    L22_2 = L13_2.delegate
    L23_2 = L22_2
    L22_2 = L22_2.make_visible
    L24_2 = {}
    L24_2.alpha = 0
    L24_2.time = 0.1
    L22_2(L23_2, L24_2)
    L22_2 = L13_2.delegate
    L22_2.force_snd = true
  end
  if L20_2 then
    L22_2 = L20_2.delegate
    L23_2 = L22_2
    L22_2 = L22_2.make_visible
    L24_2 = {}
    L24_2.alpha = 0
    L24_2.time = 0.1
    L22_2(L23_2, L24_2)
    L22_2 = L20_2.delegate
    L22_2.force_snd = true
  end
  L22_2 = {}
  L23_2 = {}
  L23_2.island_id = 2
  L23_2.barricade_name = "fence"
  L24_2 = {}
  L25_2 = 15
  L26_2 = 9
  L24_2[1] = L25_2
  L24_2[2] = L26_2
  L23_2.position = L24_2
  L24_2 = {}
  L25_2 = 15
  L26_2 = 5
  L27_2 = 2
  L28_2 = 6
  L24_2[1] = L25_2
  L24_2[2] = L26_2
  L24_2[3] = L27_2
  L24_2[4] = L28_2
  L23_2.block_zone = L24_2
  L23_2.size = 0.5
  L24_2 = {}
  L24_2.island_id = 3
  L24_2.barricade_name = "fence"
  L25_2 = {}
  L26_2 = 14
  L27_2 = 10
  L25_2[1] = L26_2
  L25_2[2] = L27_2
  L24_2.position = L25_2
  L25_2 = {}
  L26_2 = 15
  L27_2 = 5
  L28_2 = 2
  L29_2 = 6
  L25_2[1] = L26_2
  L25_2[2] = L27_2
  L25_2[3] = L28_2
  L25_2[4] = L29_2
  L24_2.block_zone = L25_2
  L24_2.size = 0.5
  L22_2[1] = L23_2
  L22_2[2] = L24_2
  if L17_2 then
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = L22_2
    L25_2 = {}
    L25_2.island_id = 5
    L25_2.barricade_name = "fence"
    L26_2 = {}
    L27_2 = 5
    L28_2 = 16
    L26_2[1] = L27_2
    L26_2[2] = L28_2
    L25_2.position = L26_2
    L26_2 = {}
    L27_2 = 6
    L28_2 = 14
    L29_2 = 7
    L30_2 = 3
    L26_2[1] = L27_2
    L26_2[2] = L28_2
    L26_2[3] = L29_2
    L26_2[4] = L30_2
    L25_2.block_zone = L26_2
    L25_2.size = 0.5
    L25_2.mirror = true
    L23_2(L24_2, L25_2)
  end
  if L18_2 then
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = L22_2
    L25_2 = {}
    L25_2.island_id = 6
    L25_2.barricade_name = "fence"
    L26_2 = {}
    L27_2 = 15
    L28_2 = 9
    L26_2[1] = L27_2
    L26_2[2] = L28_2
    L25_2.position = L26_2
    L26_2 = {}
    L27_2 = 15
    L28_2 = 5
    L29_2 = 2
    L30_2 = 4
    L26_2[1] = L27_2
    L26_2[2] = L28_2
    L26_2[3] = L29_2
    L26_2[4] = L30_2
    L25_2.block_zone = L26_2
    L25_2.size = 0.5
    L23_2(L24_2, L25_2)
  end
  L23_2 = ipairs
  L24_2 = L22_2
  L23_2, L24_2, L25_2 = L23_2(L24_2)
  for L26_2, L27_2 in L23_2, L24_2, L25_2 do
    L28_2 = L27_2.island_id
    if L8_2 <= L28_2 then
      L29_2 = L3_2
      L28_2 = L3_2.create_barricades
      L30_2 = L27_2
      L28_2(L29_2, L30_2)
    end
  end
end

L3_1.prepear_units_for_play = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.barricades
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 1
  end
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 then
      L7_2.destructible = true
    end
  end
end

L3_1.enable_barricades = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.destroy_barricades
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.destroy_barricades = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = math
  L1_2 = L1_2.cos
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 * A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 - 1
  L1_2 = -L1_2
  L1_2 = L1_2 / 2
  return L1_2
end

L3_1.ease_in_out = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.position
  L2_2 = L2_2[1]
  L3_2 = A0_2.position
  L3_2 = L3_2[1]
  L2_2 = L2_2 - L3_2
  if 0 < L2_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = -1
  ::lbl_12::
  A0_2.direction = L3_2
  L4_2 = -L3_2
  A1_2.direction = L4_2
end

L3_1.turn_towards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = "isometric_tutor"
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "tutorial"
  L6_2 = {}
  L7_2 = L2_2
  L8_2 = A0_2.k1
  L6_2.k1 = L8_2
  L8_2 = A0_2.k2
  L6_2.k2 = L8_2
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L3_1.send_stat_event = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2._ally_unit_cach
  if not L3_2 then
    L3_2 = {}
    A0_2._ally_unit_cach = L3_2
  end
  L3_2 = A0_2._ally_unit_cach
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = A0_2._ally_unit_cach
    L4_2 = A1_2.id
    L3_2 = L3_2[L4_2]
    return L3_2
  end
  L3_2 = require
  L4_2 = "model.isometric_tutorial.battle.battle_unit"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "model.constants"
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.island_id
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L6_2.level = 1
  L6_2.stars = 1
  L6_2.island_id = L5_2
  L7_2 = {}
  L7_2.is_monster = true
  L7_2.is_boss = false
  L7_2.size_mod = 1
  L7_2.ally_unit = true
  L8_2 = L3_2
  L9_2 = L6_2
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L8_2._interest_type = "ally_unit"
  L10_2 = L8_2
  L9_2 = L8_2.set_camp
  L11_2 = L4_2.camp
  L11_2 = L11_2.left
  L9_2(L10_2, L11_2)
  L9_2 = A1_2.position
  L8_2.position = L9_2
  L10_2 = A2_2
  L9_2 = A2_2.add_unit
  L11_2 = L8_2
  L12_2 = false
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A2_2
  L9_2 = A2_2.register_unit
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.delegate
  L9_2 = L9_2.cm
  L9_2.Alpha = 0
  return L8_2
end

L3_1.add_ally_unit = L4_1
return L3_1
