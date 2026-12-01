local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.isometric.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tutorial_fader"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = 2

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A0_2
  L4_2 = "original nil"
  L2_2(L3_2, L4_2)
  L2_2 = assert
  L3_2 = A1_2
  L4_2 = "new nil"
  L2_2(L3_2, L4_2)
  
  function L2_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A1_2
    L1_3 = A0_2
    L2_3 = ...
    return L0_3(L1_3, L2_3)
  end
  
  return L2_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_tutorial_scene
    L0_3(L1_3)
    L0_3 = L2_1.current_scene
    L1_2 = L0_3
    L0_3 = L1_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3.main_hero
    L2_3 = L0_3.enemy_battle_units
    if not L2_3 then
      L2_3 = {}
    end
    L3_3 = L2_3[2]
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L3_3[1]
    L5_3 = L0_3.ally_battle_units
    if not L5_3 then
      L5_3 = {}
    end
    L6_3 = L6_1
    L6_3 = L5_3[L6_3]
    if not L6_3 then
      L6_3 = {}
    end
    L7_3 = L6_3[1]
    L8_3 = L0_3.anchor_cache
    L9_3 = L6_1
    L8_3 = L8_3[L9_3]
    L8_3 = L8_3.island_monsters
    if not L8_3 then
      L8_3 = {}
    end
    L9_3 = L5_1.activate_task
    L10_3 = 2
    L9_3 = L9_3(L10_3)
    L1_2.lock_by_tutor_dialog = true
    L10_3 = L1_2.battle
    L11_3 = L10_3
    L10_3 = L10_3.create_ligth_road
    L12_3 = L6_1
    L13_3 = {}
    L13_3.skip_chest = true
    L10_3(L11_3, L12_3, L13_3)
    if L4_3 and L7_3 then
      L4_3.tutor_type = "ult"
      L4_3.tutor_progress_step = 1
      L10_3 = false
      while not L10_3 do
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.wait_battle
        L13_3 = L1_3
        L14_3 = L4_3
        L11_3 = L11_3(L12_3, L13_3, L14_3)
        L10_3 = L11_3
      end
      while true do
        L12_3 = L4_3
        L11_3 = L4_3.is_alive
        L11_3 = L11_3(L12_3)
        if not L11_3 then
          break
        end
        L11_3 = coroutine
        L11_3 = L11_3.yield
        L11_3()
      end
      L11_3 = L2_1.current_scene
      L1_2 = L11_3
      while true do
        L11_3 = L1_2.name
        if L11_3 == "IsometricTutorialScene" then
          break
        end
        L11_3 = coroutine
        L11_3 = L11_3.yield
        L11_3()
        L11_3 = L2_1.current_scene
        L1_2 = L11_3
      end
      L11_3 = L1_2
      L12_3 = L11_3
      L11_3 = L11_3.hide_task_panel
      L13_3 = true
      L11_3(L12_3, L13_3)
      if L9_3 then
        L12_3 = L9_3
        L11_3 = L9_3.hide
        L13_3 = true
        L11_3(L12_3, L13_3)
      end
      L11_3 = L1_2.battle
      L12_3 = L11_3
      L11_3 = L11_3.hide_ligth_road
      L11_3(L12_3)
      L11_3 = A0_2
      L12_3 = L11_3
      L11_3 = L11_3.play_animation
      L11_3(L12_3)
      L11_3 = L1_2.battle
      L12_3 = L11_3
      L11_3 = L11_3.show_ligth_road
      L11_3(L12_3)
    end
    L10_3 = L5_1.activate_task
    L11_3 = 3
    L10_3(L11_3)
    L10_3 = ipairs
    L11_3 = L8_3
    L10_3, L11_3, L12_3 = L10_3(L11_3)
    for L13_3, L14_3 in L10_3, L11_3, L12_3 do
      while true do
        L16_3 = L14_3
        L15_3 = L14_3.is_alive
        L15_3 = L15_3(L16_3)
        if not L15_3 then
          break
        end
        L15_3 = coroutine
        L15_3 = L15_3.yield
        L15_3()
      end
    end
    L10_3 = L5_1.destroy_barricades
    L11_3 = L0_3
    L12_3 = L6_1
    L10_3(L11_3, L12_3)
    L1_2.lock_by_tutor_dialog = nil
    L10_3 = L1_2.battle
    L11_3 = L10_3
    L10_3 = L10_3.destroy_ligth_road
    L10_3(L11_3)
    L10_3 = L1_2.battle
    L11_3 = L10_3
    L10_3 = L10_3.create_ligth_road
    L12_3 = L6_1
    L12_3 = L12_3 + 1
    L13_3 = {}
    L13_3.only_battle_unit = true
    L10_3(L11_3, L12_3, L13_3)
    while true do
      L10_3 = L1_3.position
      L10_3 = L10_3[2]
      if not (-820 < L10_3) then
        break
      end
      L10_3 = coroutine
      L10_3 = L10_3.yield
      L10_3()
    end
    L11_3 = L0_3
    L10_3 = L0_3.get_data_to_store
    L10_3 = L10_3(L11_3)
    L11_3 = A0_2
    L12_3 = L11_3
    L11_3 = L11_3.complete
    L13_3 = L10_3
    L11_3(L12_3, L13_3)
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._intro_thread = L2_2
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._intro_thread
  L2_2(L3_2, L4_2)
end

L5_1.start = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2.main_hero
  L4_2 = L2_2.ally_battle_units
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L6_1
  L5_2 = L4_2[L5_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2[1]
  if not L6_2 or not L3_2 then
    return
  end
  L8_2 = L1_2
  L7_2 = L1_2.pause_battle
  L7_2(L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.hide_user_gui
  L9_2 = true
  L7_2(L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.stop_move
  L7_2(L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.do_idle
  L7_2(L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.do_idle
  L7_2(L8_2)
  L7_2 = L5_1.turn_towards
  L8_2 = L6_2
  L9_2 = L3_2
  L7_2(L8_2, L9_2)
  L8_2 = L1_2
  L7_2 = L1_2.set_pointer_visible_state
  L9_2 = false
  L7_2(L8_2, L9_2)
  L7_2 = L1_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.dark_fade
  L9_2 = 0.6
  L10_2 = 1
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L1_2.npc_battle_dialog
  L7_2 = L7_2._top_panel
  L7_2.visible = false
  L7_2 = L1_2.npc_battle_dialog
  L8_2 = L7_2
  L7_2 = L7_2.show
  L9_2 = {}
  L10_2 = {}
  L10_2.hero_unit_name = "unit_1_1"
  L10_2.enemy_unit_name = "unit_2_1"
  L10_2.is_hero = false
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.2.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_2.npc_dialog_1"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = L6_2
  L11_2 = {}
  L11_2.hero_unit_name = "unit_1_3"
  L11_2.enemy_unit_name = "unit_2_1"
  L11_2.is_hero = true
  L12_2 = TRSTR
  L12_2 = L12_2["hero.1.name"]
  L11_2.name = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2["isometric_tutor.island_2.npc_dialog_2"]
  L11_2.text = L12_2
  L11_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L11_2.speaker = L3_2
  L12_2 = {}
  L12_2.hero_unit_name = "unit_1_3"
  L12_2.enemy_unit_name = "unit_2_4"
  L12_2.is_hero = false
  L13_2 = "#ffc548"
  L14_2 = TRSTR
  L14_2 = L14_2["hero.2.name"]
  L13_2 = L13_2 .. L14_2
  L12_2.name = L13_2
  L13_2 = TRSTR
  L13_2 = L13_2["isometric_tutor.island_2.npc_dialog_3"]
  L12_2.text = L13_2
  L12_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L12_2.speaker = L6_2
  L13_2 = {}
  L13_2.hero_unit_name = "unit_1_7"
  L13_2.enemy_unit_name = "unit_2_4"
  L13_2.is_hero = true
  L14_2 = TRSTR
  L14_2 = L14_2["hero.1.name"]
  L13_2.name = L14_2
  L14_2 = TRSTR
  L14_2 = L14_2["isometric_tutor.island_2.npc_dialog_4"]
  L13_2.text = L14_2
  L13_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L13_2.speaker = L3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L7_2(L8_2, L9_2)
  L7_2 = L1_2.npc_battle_dialog
  L8_2 = L7_2
  L7_2 = L7_2.wait_close
  L7_2(L8_2)
  L7_2 = L1_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.dark_unfade
  L9_2 = 1
  L7_2(L8_2, L9_2)
  L8_2 = L1_2
  L7_2 = L1_2.show_user_gui
  L7_2(L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.set_pointer_visible_state
  L9_2 = true
  L7_2(L8_2, L9_2)
  L7_2 = require
  L8_2 = "window.new_hero_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "client.context"
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2.instance
  L9_2 = L8_2.model
  L9_2 = L9_2.heroes
  L9_2 = L9_2[2]
  L10_2 = L9_2
  L9_2 = L9_2.dump
  L9_2 = L9_2(L10_2)
  L10_2 = L7_2
  L11_2 = L9_2
  L12_2 = true
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.show
  L11_2(L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.wait_close
  L11_2(L12_2)
  L12_2 = L1_2
  L11_2 = L1_2.end_pause_battle
  L11_2(L12_2)
  L12_2 = L3_2
  L11_2 = L3_2.stop_move
  L11_2(L12_2)
  L12_2 = L6_2
  L11_2 = L6_2.do_hide
  L11_2(L12_2)
  L6_2.is_death_with_effect = true
  L12_2 = L6_2
  L11_2 = L6_2.do_die
  L11_2(L12_2)
  L11_2 = L5_1.activate_task
  L12_2 = 3
  L11_2(L12_2)
end

L5_1.play_animation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.is_tutorial_unit = true
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = L4_1.skill_target_select_type
    L0_3 = L0_3.none
    return L0_3
  end
  
  A0_2.get_manual_skill_select_type = L1_2
  L1_2 = L7_1
  L2_2 = A0_2.process_ai
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.process_ai_disabled
    if L2_3 then
      return
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = ...
    L2_3(L3_3, L4_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.process_ai = L1_2
  L1_2 = L7_1
  L2_2 = A0_2.update_skills
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A1_3.process_ai_disabled
    if L4_3 then
      A2_3 = 0
      A3_3 = 0
    end
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L7_3 = A3_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.update_skills = L1_2
  L1_2 = L7_1
  L2_2 = A0_2.ai_find_skill_to_cast
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.cast_skill_disabled
    if L2_3 then
      L2_3 = nil
      return L2_3
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = ...
    return L2_3(L3_3, L4_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.ai_find_skill_to_cast = L1_2
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L4_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.is_tutorial_unit
    if not L5_2 then
      L5_2 = L8_1
      L6_2 = L4_2
      L5_2(L6_2)
    end
  end
end

L5_1.override_units = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L2_1.current_scene
  while true do
    L4_2 = L3_2.name
    if L4_2 == "IsometricTutorialNormalBS" then
      break
    end
    L4_2 = coroutine
    L4_2 = L4_2.yield
    L4_2()
    L3_2 = L2_1.current_scene
  end
  L4_2 = nil
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    A1_3.tutotial_allow_manual_cast = true
    L3_3 = A1_3
    L2_3 = A1_3.emmit_cast_manual_skill
    L4_3 = A0_3.battle
    L5_3 = L4_3
    L4_3 = L4_3.get_target_position
    L4_3, L5_3 = L4_3(L5_3)
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = nil
    L4_2 = L2_3
  end
  
  L3_2.on_hero_click = L5_2
  L5_2 = L3_2.battle
  L5_2 = L5_2.model
  L6_2 = L5_1.override_units
  L7_2 = L5_2
  L6_2(L7_2)
  while true do
    L7_2 = L5_2
    L6_2 = L5_2.is_playing
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      break
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
    if not L4_2 then
      L7_2 = L3_2
      L6_2 = L3_2.find_unit_for_ult_cast
      L6_2 = L6_2(L7_2)
      L4_2 = L6_2
      if L4_2 then
        L4_2.tutotial_allow_manual_cast = nil
        L7_2 = A0_2
        L6_2 = A0_2.wait_manual_cast_apply
        L8_2 = L4_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  L6_2 = L5_2.result_code
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = L4_1.battle_result_code
    L7_2 = L7_2.win
    L7_2 = L6_2 == L7_2
  end
  if L7_2 then
    L8_2 = {}
    L9_2 = A2_2.position
    L9_2 = L9_2[1]
    L10_2 = A2_2.position
    L10_2 = L10_2[2]
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    A1_2.position = L8_2
    L9_2 = A1_2
    L8_2 = A1_2.stop_move
    L8_2(L9_2)
    L8_2 = A1_2.battle
    L8_2 = L8_2.delegate
    L10_2 = L8_2
    L9_2 = L8_2.set_camera_offset
    L11_2 = A1_2.position
    L11_2 = L11_2[1]
    L11_2 = -L11_2
    L12_2 = A1_2.position
    L12_2 = L12_2[2]
    L12_2 = -L12_2
    L9_2(L10_2, L11_2, L12_2)
    L8_2.force_camera = true
    L10_2 = L8_2
    L9_2 = L8_2.update_camera
    L9_2(L10_2)
  else
    while true do
      L8_2 = L2_1.current_scene
      if L8_2 ~= L3_2 then
        break
      end
      L8_2 = coroutine
      L8_2 = L8_2.yield
      L8_2()
    end
  end
  return L7_2
end

L5_1.wait_battle = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.current_scene
  L3_2 = L2_2.battle
  L3_2 = L3_2.model
  L4_2 = A0_2.fader
  if not L4_2 then
    L4_2 = L3_1
    L4_2 = L4_2()
    A0_2.fader = L4_2
  end
  L4_2 = A0_2.fader
  L5_2 = L4_2
  L4_2 = L4_2.hide
  L4_2(L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.show_popup_bottom
  L6_2 = TRSTR
  L6_2 = L6_2["tutorial.touch_to_use_skill"]
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.pause_battle
  L4_2(L5_2)
  L4_2 = assert
  L6_2 = L2_2
  L5_2 = L2_2.find_hero_button
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "not found button "
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2._layout
  L5_2 = A0_2.fader
  L6_2 = L5_2
  L5_2 = L5_2.show_pointer_on_widget
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  while true do
    L5_2 = A1_2.tutotial_allow_manual_cast
    if L5_2 then
      break
    end
    L6_2 = A1_2
    L5_2 = A1_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      break
    end
    L6_2 = L3_2
    L5_2 = L3_2.is_playing
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
  end
  L6_2 = L2_2
  L5_2 = L2_2.hide_popup
  L5_2(L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.is_playing
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L2_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.resume_battle
    L5_2(L6_2)
  end
  L5_2 = A0_2.fader
  L6_2 = L5_2
  L5_2 = L5_2.hide
  L5_2(L6_2)
end

L5_1.wait_manual_cast_apply = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = L6_1
  L2_2.island_id = L3_2
  return L2_2
end

L5_1.get_progress_data = L9_1
return L5_1
