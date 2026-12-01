local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = 7

function L7_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L2_1
  L1_2 = L0_2
  L0_2 = L0_2.present
  L2_2 = "CampaignScene"
  L3_2 = nil
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L2_1
  L1_2 = L0_2
  L0_2 = L0_2.remove_transit_scenes
  L2_2 = "MainScene"
  L0_2(L1_2, L2_2)
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.current_scene
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.instance
  L3_2 = Sandbox
  L3_2 = L3_2.LuaThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3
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
    L3_3 = L6_1
    L3_3 = L2_3[L3_3]
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L3_3[1]
    if L1_3 then
      L5_3 = L2_2.model
      L5_3 = L5_3.isometric_tutorial
      L6_3 = L5_3.config
      L6_3 = L6_3.step
      if L4_3 then
        L4_3.tutor_progress_step = 1
        L7_3 = L1_2.npc_popup
        if L7_3 then
          L1_2.speeker = L1_3
          L7_3._show_timer = 3
          L9_3 = L7_3
          L8_3 = L7_3.set_align
          L10_3 = "left"
          L8_3(L9_3, L10_3)
          L9_3 = L1_3
          L8_3 = L1_3.show_tutor_popup
          L10_3 = L7_3
          L11_3 = TRSTR
          L11_3 = L11_3["isometric_tutor.island_7.dialog_1"]
          L8_3(L9_3, L10_3, L11_3)
        end
        L1_2.lock_by_tutor_dialog = true
        L8_3 = L5_1.activate_task
        L9_3 = 8
        L8_3 = L8_3(L9_3)
        L9_3 = false
        while not L9_3 do
          L10_3 = A0_2
          L11_3 = L10_3
          L10_3 = L10_3.wait_battle
          L12_3 = L1_3
          L13_3 = L4_3
          L10_3 = L10_3(L11_3, L12_3, L13_3)
          L9_3 = L10_3
        end
        while true do
          L11_3 = L4_3
          L10_3 = L4_3.is_alive
          L10_3 = L10_3(L11_3)
          if not L10_3 then
            break
          end
          L10_3 = coroutine
          L10_3 = L10_3.yield
          L10_3()
        end
        L10_3 = L2_1.current_scene
        L1_2 = L10_3
        while true do
          L10_3 = L1_2.name
          if L10_3 == "IsometricTutorialScene" then
            break
          end
          L10_3 = coroutine
          L10_3 = L10_3.yield
          L10_3()
          L10_3 = L2_1.current_scene
          L1_2 = L10_3
        end
        L10_3 = L1_2
        L11_3 = L10_3
        L10_3 = L10_3.hide_task_panel
        L12_3 = true
        L10_3(L11_3, L12_3)
        L10_3 = L1_2
        L11_3 = L10_3
        L10_3 = L10_3.set_pointer_visible_state
        L12_3 = false
        L10_3(L11_3, L12_3)
        if L8_3 then
          L11_3 = L8_3
          L10_3 = L8_3.hide
          L12_3 = true
          L10_3(L11_3, L12_3)
        end
        L1_2.lock_by_tutor_dialog = nil
        L1_3._force_cast = true
        L1_3.direction = 1
        L11_3 = L1_3
        L10_3 = L1_3.set_action
        L12_3 = "Cheer"
        L13_3 = true
        L10_3(L11_3, L12_3, L13_3)
        L10_3 = L1_2.battle
        L10_3.tutorial_move = true
        L10_3 = {}
        L11_3 = L4_3.position
        L11_3 = L11_3[1]
        L12_3 = L4_3.position
        L12_3 = L12_3[2]
        L12_3 = L12_3 - 100
        L10_3[1] = L11_3
        L10_3[2] = L12_3
        L11_3 = L1_2.battle
        L12_3 = L11_3
        L11_3 = L11_3.move_camera_to
        L13_3 = L10_3
        L14_3 = 0.3
        L15_3 = L5_1.ease_in_out
        L11_3(L12_3, L13_3, L14_3, L15_3)
        L11_3 = L1_2
        L12_3 = L11_3
        L11_3 = L11_3.pause_battle
        L11_3(L12_3)
        L11_3 = L1_2.battle
        L11_3 = L11_3._decor
        L11_3 = L11_3._mobs
        L12_3 = L6_1
        L11_3 = L11_3[L12_3]
        if not L11_3 then
          L11_3 = {}
        end
        L12_3 = ipairs
        L13_3 = L11_3
        L12_3, L13_3, L14_3 = L12_3(L13_3)
        for L15_3, L16_3 in L12_3, L13_3, L14_3 do
          L18_3 = L16_3
          L17_3 = L16_3.start_animation
          L19_3 = "Death"
          L20_3 = false
          L17_3(L18_3, L19_3, L20_3)
        end
        L12_3 = L1_2.battle
        L12_3 = L12_3._decor
        if L12_3 then
          L12_3 = L1_2.battle
          L12_3 = L12_3._decor
          L12_3 = L12_3._cache_anim
          if L12_3 then
            goto lbl_140
          end
        end
        L12_3 = {}
        ::lbl_140::
        L13_3 = L12_3.castle
        if L13_3 then
          L15_3 = L13_3
          L14_3 = L13_3.start_animation
          L16_3 = "Open"
          L17_3 = false
          L14_3(L15_3, L16_3, L17_3)
          L15_3 = L13_3
          L14_3 = L13_3.add_animation
          L16_3 = "Idle_opened"
          L17_3 = true
          L14_3(L15_3, L16_3, L17_3)
        end
        L14_3 = L0_1.pause
        L15_3 = 1.1
        L14_3(L15_3)
        L14_3 = ipairs
        L15_3 = L11_3
        L14_3, L15_3, L16_3 = L14_3(L15_3)
        for L17_3, L18_3 in L14_3, L15_3, L16_3 do
          L19_3 = {}
          L20_3 = L18_3.position
          L20_3 = L20_3[1]
          L21_3 = L18_3.position
          L21_3 = L21_3[2]
          L19_3[1] = L20_3
          L19_3[2] = L21_3
          L20_3 = {}
          L21_3 = L3_1.effects
          L21_3 = L21_3.by_name
          L21_3 = L21_3.ForestPriestess_crab_disappear
          L20_3.def = L21_3
          L20_3.origin = L19_3
          L21_3 = L1_2.battle
          L22_3 = L21_3
          L21_3 = L21_3.add_effect
          L23_3 = L20_3
          L21_3(L22_3, L23_3)
          L22_3 = L18_3
          L21_3 = L18_3.destroy
          L21_3(L22_3)
        end
        L14_3 = L0_1.pause
        L15_3 = 0.5
        L14_3(L15_3)
        L1_3._force_cast = nil
        L15_3 = L1_3
        L14_3 = L1_3.do_idle
        L14_3(L15_3)
        L14_3 = L1_2.battle
        L15_3 = L14_3
        L14_3 = L14_3.move_camera_to
        L16_3 = L1_3.position
        L17_3 = 0.3
        L18_3 = L5_1.ease_in_out
        L14_3(L15_3, L16_3, L17_3, L18_3)
        L14_3 = L1_2.battle
        L14_3.tutorial_move = nil
        ::lbl_192::
        L14_3 = MyGUI
        L14_3 = L14_3.InputManager
        L14_3 = L14_3.getInstancePtr
        L14_3 = L14_3()
        L15_3 = L14_3
        L14_3 = L14_3.getTopModalWidget
        L14_3 = L14_3(L15_3)
        if L14_3 then
          L14_3 = coroutine
          L14_3 = L14_3.yield
          L14_3()
          goto lbl_192
        end
      else
        L7_3 = L1_2.battle
        L7_3 = L7_3._decor
        L7_3 = L7_3._mobs
        L8_3 = L6_1
        L7_3 = L7_3[L8_3]
        if not L7_3 then
          L7_3 = {}
        end
        L8_3 = ipairs
        L9_3 = L7_3
        L8_3, L9_3, L10_3 = L8_3(L9_3)
        for L11_3, L12_3 in L8_3, L9_3, L10_3 do
          L14_3 = L12_3
          L13_3 = L12_3.destroy
          L13_3(L14_3)
        end
      end
      if L6_3 < 2 then
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.play_animation
        L9_3 = L1_2
        L10_3 = L1_3
        L7_3(L8_3, L9_3, L10_3)
        L8_3 = L0_3
        L7_3 = L0_3.get_data_to_store
        L7_3 = L7_3(L8_3)
        L7_3.step = 2
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.send_complete_command
        L10_3 = 0
        L11_3 = L7_3
        L8_3(L9_3, L10_3, L11_3)
      else
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.load_star_quest
        L9_3 = false
        L7_3(L8_3, L9_3)
      end
      L7_3 = L5_1.activate_task
      L8_3 = 9
      L7_3(L8_3)
      L7_3 = L1_2.battle
      L8_3 = L7_3
      L7_3 = L7_3.create_ligth_road
      L9_3 = L6_1
      L10_3 = {}
      L10_3.task_id = 9
      L7_3(L8_3, L9_3, L10_3)
      L7_3 = L1_2.battle
      L8_3 = L7_3
      L7_3 = L7_3.hide_ligth_road
      L7_3(L8_3)
      L7_3 = L1_2.battle
      L8_3 = L7_3
      L7_3 = L7_3.show_ligth_road
      L7_3(L8_3)
      while true do
        L7_3 = L1_3.position
        L7_3 = L7_3[2]
        if not (L7_3 < -1160) then
          L7_3 = L1_3.position
          L7_3 = L7_3[1]
          if not (L7_3 < 7720) then
            break
          end
        end
        L7_3 = coroutine
        L7_3 = L7_3.yield
        L7_3()
      end
      L7_3 = L1_2.battle
      L8_3 = L7_3
      L7_3 = L7_3.destroy_ligth_road
      L7_3(L8_3)
    end
    L5_3 = L5_1.send_stat_event
    L6_3 = {}
    L6_3.k1 = "complete"
    L5_3(L6_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.complete
    L7_3 = {}
    L5_3(L6_3, L7_3)
    L5_3 = L7_1
    L5_3()
  end
  
  L3_2 = L3_2(L4_2)
  A0_2._intro_thread = L3_2
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2._intro_thread
  L3_2(L4_2, L5_2)
end

L5_1.start = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.pause_battle
  L3_2(L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.hide_user_gui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_ally_unit
  L5_2 = {}
  L5_2.id = 2
  L6_2 = L6_1
  L5_2.island_id = L6_2
  L6_2 = {}
  L7_2 = A2_2.position
  L7_2 = L7_2[1]
  L7_2 = L7_2 + 100
  L8_2 = A2_2.position
  L8_2 = L8_2[2]
  L8_2 = L8_2 - 50
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = A1_2.battle
  L6_2 = L6_2.model
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.delegate
  L5_2 = L4_2
  L4_2 = L4_2.make_visible
  L6_2 = {}
  L6_2.alpha = 1
  L6_2.time = 1
  L4_2(L5_2, L6_2)
  L4_2 = A2_2.direction
  L4_2 = -1 * L4_2
  L3_2.direction = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.add_ally_unit
  L6_2 = {}
  L6_2.id = 45
  L7_2 = L6_1
  L6_2.island_id = L7_2
  L7_2 = {}
  L8_2 = A2_2.position
  L8_2 = L8_2[1]
  L8_2 = L8_2 + 100
  L9_2 = A2_2.position
  L9_2 = L9_2[2]
  L9_2 = L9_2 + 50
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = A1_2.battle
  L7_2 = L7_2.model
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.make_visible
  L7_2 = {}
  L7_2.alpha = 1
  L7_2.time = 1
  L5_2(L6_2, L7_2)
  L5_2 = A2_2.direction
  L5_2 = -1 * L5_2
  L4_2.direction = L5_2
  L5_2 = L0_1.pause
  L6_2 = 0.5
  L5_2(L6_2)
  L6_2 = A2_2
  L5_2 = A2_2.do_idle
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.set_pointer_visible_state
  L7_2 = false
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.npc_battle_dialog
  L5_2 = L5_2._top_panel
  L5_2.visible = false
  L5_2 = A1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.dark_fade
  L7_2 = 0.6
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.npc_battle_dialog
  L6_2 = L5_2
  L5_2 = L5_2.show
  L7_2 = {}
  L8_2 = {}
  L8_2.hero_unit_name = "unit_1_3"
  L8_2.enemy_unit_name = "unit_2_2"
  L8_2.is_hero = true
  L9_2 = "#ffc548"
  L10_2 = TRSTR
  L10_2 = L10_2["hero.1.name"]
  L9_2 = L9_2 .. L10_2
  L8_2.name = L9_2
  L9_2 = TRSTR
  L9_2 = L9_2["isometric_tutor.island_7.npc_dialog_1"]
  L8_2.text = L9_2
  L8_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L8_2.speaker = A2_2
  L9_2 = {}
  L9_2.hero_unit_name = "unit_1_3"
  L9_2.enemy_unit_name = "unit_2_6"
  L9_2.is_hero = false
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.2.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_7.npc_dialog_2"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = L3_2
  L10_2 = {}
  L10_2.hero_unit_name = "unit_1_1"
  L10_2.enemy_unit_name = "unit_45_4"
  L10_2.is_hero = true
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.1.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_7.npc_dialog_3"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = A2_2
  L11_2 = {}
  L11_2.hero_unit_name = "unit_1_4"
  L11_2.enemy_unit_name = "unit_45_4"
  L11_2.is_hero = false
  L12_2 = "#ffc548"
  L13_2 = TRSTR
  L13_2 = L13_2["hero.45.name"]
  L12_2 = L12_2 .. L13_2
  L11_2.name = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2["isometric_tutor.island_7.npc_dialog_4"]
  L11_2.text = L12_2
  L11_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L11_2.speaker = L4_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.npc_battle_dialog
  L6_2 = L5_2
  L5_2 = L5_2.wait_close
  L5_2(L6_2)
  L5_2 = A1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.dark_unfade
  L7_2 = 1
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.make_visible
  L7_2 = {}
  L7_2.alpha = 0
  L7_2.time = 1
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.delegate
  L6_2 = L5_2
  L5_2 = L5_2.make_visible
  L7_2 = {}
  L7_2.alpha = 0
  L7_2.time = 1
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.load_star_quest
  L7_2 = true
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.show_user_gui
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.set_pointer_visible_state
  L7_2 = true
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.end_pause_battle
  L5_2(L6_2)
  L6_2 = A2_2
  L5_2 = A2_2.stop_move
  L5_2(L6_2)
end

L5_1.play_animation = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.isometric_quests
  L4_2 = L3_2[1]
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "tutorial.isometric.quests.star_tutor"
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.def
  L6_2 = L6_2.line_type
  L5_2._class_name = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.start
  L6_2(L7_2)
  A0_2.quest = L5_2
  if A1_2 then
    L7_2 = L5_2
    L6_2 = L5_2.play_quest_animation
    L6_2(L7_2)
  else
    L7_2 = L5_2
    L6_2 = L5_2.show_ally
    L6_2(L7_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.add_quest_icon
  L6_2(L7_2)
end

L5_1.load_star_quest = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L4_2 = L3_2.battle
  L4_2 = L4_2.model
  while true do
    L6_2 = L4_2
    L5_2 = L4_2.is_playing
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
  end
  L5_2 = L4_2.result_code
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L4_1.battle_result_code
    L6_2 = L6_2.win
    L6_2 = L5_2 == L6_2
  end
  if L6_2 then
    L7_2 = {}
    L8_2 = A2_2.position
    L8_2 = L8_2[1]
    L9_2 = A2_2.position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    A1_2.position = L7_2
    L8_2 = A1_2
    L7_2 = A1_2.stop_move
    L7_2(L8_2)
    L7_2 = A1_2.battle
    L7_2 = L7_2.delegate
    L9_2 = L7_2
    L8_2 = L7_2.set_camera_offset
    L10_2 = A1_2.position
    L10_2 = L10_2[1]
    L10_2 = -L10_2
    L11_2 = A1_2.position
    L11_2 = L11_2[2]
    L11_2 = -L11_2
    L8_2(L9_2, L10_2, L11_2)
    L7_2.force_camera = true
    L9_2 = L7_2
    L8_2 = L7_2.update_camera
    L8_2(L9_2)
  else
    while true do
      L7_2 = L2_1.current_scene
      if L7_2 ~= L3_2 then
        break
      end
      L7_2 = coroutine
      L7_2 = L7_2.yield
      L7_2()
    end
  end
  return L6_2
end

L5_1.wait_battle = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.quest
  if L2_2 then
    L2_2 = A0_2.quest
    L3_2 = L2_2
    L2_2 = L2_2.complete
    L2_2(L3_2)
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.complete
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.complete = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = L6_1
  L2_2.island_id = L3_2
  return L2_2
end

L5_1.get_progress_data = L8_1
return L5_1
