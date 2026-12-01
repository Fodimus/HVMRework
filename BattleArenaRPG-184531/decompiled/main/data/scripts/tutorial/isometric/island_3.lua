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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tutorial_fader"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = 3

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_tutorial_scene
    L0_3(L1_3)
    L0_3 = L2_1.current_scene
    L1_2 = L0_3
    L0_3 = L1_2.battle
    L1_3 = L0_3.model
    L2_3 = L1_3.enemy_battle_units
    if not L2_3 then
      L2_3 = {}
    end
    L3_3 = L8_1
    L3_3 = L2_3[L3_3]
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L1_3.ally_battle_units
    if not L4_3 then
      L4_3 = {}
    end
    L5_3 = L1_3.anchor_cache
    L6_3 = L8_1
    L5_3 = L5_3[L6_3]
    L5_3 = L5_3.island_monsters
    if not L5_3 then
      L5_3 = {}
    end
    L6_3 = L3_3[1]
    L7_3 = L2_3[7]
    if not L7_3 then
      L7_3 = {}
    end
    L7_3 = L7_3[1]
    L8_3 = L8_1
    L8_3 = L4_3[L8_3]
    if not L8_3 then
      L8_3 = {}
    end
    L9_3 = L8_3[1]
    L10_3 = nil
    if L9_3 then
      L11_3 = L7_1.activate_task
      L12_3 = 3
      L11_3 = L11_3(L12_3)
      L10_3 = L11_3
    end
    L11_3 = L1_2.battle
    L12_3 = L11_3
    L11_3 = L11_3.create_ligth_road
    L13_3 = L8_1
    L14_3 = {}
    L14_3.only_battle_unit = true
    L11_3(L12_3, L13_3, L14_3)
    L11_3 = L1_3.main_hero
    while true do
      L12_3 = L11_3.position
      L12_3 = L12_3[2]
      if not (-835 < L12_3) then
        break
      end
      L12_3 = coroutine
      L12_3 = L12_3.yield
      L12_3()
    end
    if L9_3 and L6_3 then
      if L10_3 then
        L13_3 = L10_3
        L12_3 = L10_3.hide
        L12_3(L13_3)
      end
      L12_3 = L1_2.battle
      L13_3 = L12_3
      L12_3 = L12_3.hide_ligth_road
      L12_3(L13_3)
      L12_3 = A0_2
      L13_3 = L12_3
      L12_3 = L12_3.play_animation_start
      L14_3 = L1_2
      L15_3 = L9_3
      L16_3 = L6_3
      L12_3(L13_3, L14_3, L15_3, L16_3)
      L12_3 = L1_2.battle
      L13_3 = L12_3
      L12_3 = L12_3.show_ligth_road
      L12_3(L13_3)
      if L10_3 then
        L13_3 = L10_3
        L12_3 = L10_3.show
        L12_3(L13_3)
      end
      L1_2.lock_by_tutor_dialog = true
      L6_3.tutor_type = "auto"
      L12_3 = false
      while not L12_3 do
        L13_3 = A0_2
        L14_3 = L13_3
        L13_3 = L13_3.wait_battle
        L15_3 = L11_3
        L16_3 = L6_3
        L13_3 = L13_3(L14_3, L15_3, L16_3)
        L12_3 = L13_3
      end
      while true do
        L14_3 = L6_3
        L13_3 = L6_3.is_alive
        L13_3 = L13_3(L14_3)
        if not L13_3 then
          break
        end
        L13_3 = coroutine
        L13_3 = L13_3.yield
        L13_3()
      end
      L13_3 = L2_1.current_scene
      L1_2 = L13_3
      while true do
        L13_3 = L1_2.name
        if L13_3 == "IsometricTutorialScene" then
          break
        end
        L13_3 = coroutine
        L13_3 = L13_3.yield
        L13_3()
        L13_3 = L2_1.current_scene
        L1_2 = L13_3
      end
      L14_3 = L11_3
      L13_3 = L11_3.stop_move
      L13_3(L14_3)
      L13_3 = L1_2.battle
      L14_3 = L13_3
      L13_3 = L13_3.destroy_ligth_road
      L13_3(L14_3)
      L13_3 = L1_2
      L14_3 = L13_3
      L13_3 = L13_3.hide_task_panel
      L15_3 = true
      L13_3(L14_3, L15_3)
      L13_3 = L1_2
      L14_3 = L13_3
      L13_3 = L13_3.set_pointer_visible_state
      L15_3 = false
      L13_3(L14_3, L15_3)
      if L10_3 then
        L14_3 = L10_3
        L13_3 = L10_3.hide
        L15_3 = true
        L13_3(L14_3, L15_3)
      end
      L14_3 = L9_3
      L13_3 = L9_3.remove_all_effects
      L13_3(L14_3)
      L13_3 = L0_3.portal_ray
      if L13_3 then
        L13_3 = L0_3.portal_ray
        L14_3 = L13_3
        L13_3 = L13_3.make_visible
        L15_3 = {}
        L15_3.time = 0.5
        L15_3.alpha = 0
        
        function L16_3()
          local L0_4, L1_4
          L0_4 = L0_3.portal_ray
          L1_4 = L0_4
          L0_4 = L0_4.destroy
          L0_4(L1_4)
        end
        
        L15_3.end_function = L16_3
        L13_3(L14_3, L15_3)
      end
      L13_3 = L0_3.portal
      if L13_3 then
        L13_3 = L0_3.portal
        L14_3 = L13_3
        L13_3 = L13_3.start_animation
        L15_3 = "Idle"
        L16_3 = true
        L13_3(L14_3, L15_3, L16_3)
      end
      L13_3 = A0_2
      L14_3 = L13_3
      L13_3 = L13_3.wait_upgrade_hero
      L15_3 = L2_2
      L16_3 = L1_3
      L17_3 = L1_2
      L13_3(L14_3, L15_3, L16_3, L17_3)
      L13_3 = A0_2
      L14_3 = L13_3
      L13_3 = L13_3.play_animation_end
      L15_3 = L1_2
      L16_3 = L9_3
      L17_3 = L7_3
      L13_3(L14_3, L15_3, L16_3, L17_3)
      L13_3 = L7_1.activate_task
      L14_3 = 4
      L13_3(L14_3)
      L1_2.lock_by_tutor_dialog = nil
    else
      L12_3 = A0_2
      L13_3 = L12_3
      L12_3 = L12_3.wait_upgrade_hero
      L14_3 = L2_2
      L15_3 = L1_3
      L16_3 = L1_2
      L12_3(L13_3, L14_3, L15_3, L16_3)
      L12_3 = L7_1.activate_task
      L13_3 = 4
      L12_3(L13_3)
    end
    L1_2.lock_by_tutor_dialog = nil
    L12_3 = ipairs
    L13_3 = L5_3
    L12_3, L13_3, L14_3 = L12_3(L13_3)
    for L15_3, L16_3 in L12_3, L13_3, L14_3 do
      while true do
        L18_3 = L16_3
        L17_3 = L16_3.is_alive
        L17_3 = L17_3(L18_3)
        if not L17_3 then
          break
        end
        L17_3 = coroutine
        L17_3 = L17_3.yield
        L17_3()
      end
    end
    L12_3 = L7_1.destroy_barricades
    L13_3 = L1_3
    L14_3 = L8_1
    L12_3(L13_3, L14_3)
    L13_3 = L1_3
    L12_3 = L1_3.get_data_to_store
    L12_3 = L12_3(L13_3)
    L13_3 = A0_2
    L14_3 = L13_3
    L13_3 = L13_3.complete
    L15_3 = L12_3
    L13_3(L14_3, L15_3)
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

L7_1.start = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.pause_battle
  L4_2(L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.hide_user_gui
  L4_2(L5_2)
  L4_2 = L0_1.pause
  L5_2 = 0.5
  L4_2(L5_2)
  L4_2 = A1_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.main_hero
  L5_2 = A1_2.npc_popup
  if L4_2 then
    L7_2 = L4_2
    L6_2 = L4_2.stop_move
    L6_2(L7_2)
    L7_2 = L4_2
    L6_2 = L4_2.do_idle
    L6_2(L7_2)
    L7_2 = A1_2
    L6_2 = A1_2.set_pointer_visible_state
    L8_2 = false
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.battle
    L6_2.tutorial_move = true
    L6_2 = A1_2.battle
    L6_2 = L6_2.root_tr
    L6_2 = L6_2.Scale
    L7_2 = A1_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.move_camera_to
    L9_2 = {}
    L10_2 = A2_2.position
    L10_2 = L10_2[1]
    L10_2 = L10_2 + 60
    L11_2 = A2_2.position
    L11_2 = L11_2[2]
    L11_2 = L11_2 - 90
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = 0.5
    L11_2 = L7_1.ease_in_out
    L12_2 = 0.58
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L8_2 = A3_2
    L7_2 = A3_2.set_action
    L9_2 = "Idle"
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A3_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.start_animation
    L9_2 = "ult"
    L10_2 = false
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A3_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_animation
    L9_2 = "Idle"
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A3_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.play_skill_cast_snd
    L9_2 = "HeroShaman_rare_1"
    L7_2(L8_2, L9_2)
    L7_2 = L0_1.pause
    L8_2 = 2
    L7_2(L8_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_effect
    L9_2 = {}
    L10_2 = L3_1.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.TitanBones_funnel
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_effect
    L9_2 = {}
    L10_2 = L3_1.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.Sleep_green
    L9_2.def = L10_2
    L10_2 = A2_2.direction
    L10_2 = L10_2 == -1
    L9_2.reflection = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = A2_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.play_skill_cast_snd
    L9_2 = "funnel"
    L7_2(L8_2, L9_2)
    L7_2 = A1_2.battle
    L7_2 = L7_2.portal_ray
    if L7_2 then
      L7_2 = A1_2.battle
      L7_2 = L7_2.portal_ray
      L8_2 = L7_2
      L7_2 = L7_2.make_visible
      L9_2 = {}
      L9_2.alpha = 1
      L9_2.time = 0.5
      L7_2(L8_2, L9_2)
    end
    L7_2 = L0_1.pause
    L8_2 = 2
    L7_2(L8_2)
    A1_2.speeker = A3_2
    L8_2 = L5_2
    L7_2 = L5_2.set_align
    L9_2 = "right"
    L7_2(L8_2, L9_2)
    L7_2 = A1_2.speeker
    L8_2 = L7_2
    L7_2 = L7_2.show_tutor_popup
    L9_2 = L5_2
    L10_2 = TRSTR
    L10_2 = L10_2["isometric_tutor.island_3.dialog_1"]
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L0_1.pause
    L8_2 = 2.5
    L7_2(L8_2)
    L8_2 = L5_2
    L7_2 = L5_2.hide
    L7_2(L8_2)
    L7_2 = A1_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.move_camera_to
    L9_2 = L4_2.position
    L10_2 = 0.5
    L11_2 = L7_1.ease_in_out
    L12_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = A1_2.battle
    L7_2.tutorial_move = nil
    L8_2 = A1_2
    L7_2 = A1_2.show_user_gui
    L7_2(L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.show_task_panel
    L7_2(L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.set_pointer_visible_state
    L9_2 = true
    L7_2(L8_2, L9_2)
    L8_2 = L4_2
    L7_2 = L4_2.stop_move
    L7_2(L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.end_pause_battle
    L7_2(L8_2)
    A1_2.speeker = L4_2
    L8_2 = L5_2
    L7_2 = L5_2.set_align
    L9_2 = "left"
    L7_2(L8_2, L9_2)
    L5_2._show_timer = 3
    L7_2 = A1_2.speeker
    L8_2 = L7_2
    L7_2 = L7_2.show_tutor_popup
    L9_2 = L5_2
    L10_2 = TRSTR
    L10_2 = L10_2["isometric_tutor.island_3.dialog_2"]
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A1_2
    L6_2 = A1_2.end_pause_battle
    L6_2(L7_2)
    L7_2 = L4_2
    L6_2 = L4_2.stop_move
    L6_2(L7_2)
  end
end

L7_1.play_animation_start = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.battle
  L4_2 = L4_2.model
  L4_2 = L4_2.main_hero
  L6_2 = A1_2
  L5_2 = A1_2.pause_battle
  L5_2(L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.hide_user_gui
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.add_ally_unit
  L7_2 = {}
  L7_2.id = 2
  L8_2 = L8_1
  L7_2.island_id = L8_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L9_2 = L9_2 - 70
  L10_2 = L4_2.position
  L10_2 = L10_2[2]
  L10_2 = L10_2 + 50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = A1_2.battle
  L8_2 = L8_2.model
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.delegate
  L7_2 = L6_2
  L6_2 = L6_2.make_visible
  L8_2 = {}
  L8_2.alpha = 1
  L8_2.time = 1
  L6_2(L7_2, L8_2)
  L5_2.direction = -1
  L6_2 = L0_1.pause
  L7_2 = 0.5
  L6_2(L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.do_idle
  L6_2(L7_2)
  L7_2 = A2_2
  L6_2 = A2_2.do_idle
  L6_2(L7_2)
  L6_2 = L7_1.turn_towards
  L7_2 = A2_2
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_2.direction
  L5_2.direction = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.set_pointer_visible_state
  L8_2 = false
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_fade
  L8_2 = 0.6
  L9_2 = 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.npc_battle_dialog
  L6_2 = L6_2._top_panel
  L6_2.visible = false
  L6_2 = A1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = {}
  L9_2 = {}
  L9_2.hero_unit_name = "unit_45_3"
  L9_2.enemy_unit_name = "unit_2_5"
  L9_2.is_hero = true
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.45.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_3.npc_dialog_1"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = A2_2
  L10_2 = {}
  L10_2.hero_unit_name = "unit_45_3"
  L10_2.enemy_unit_name = "unit_2_5"
  L10_2.is_hero = false
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.2.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_3.npc_dialog_2"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = L5_2
  L11_2 = {}
  L11_2.hero_unit_name = "unit_45_2"
  L11_2.enemy_unit_name = "unit_2_5"
  L11_2.is_hero = true
  L12_2 = "#ffc548"
  L13_2 = TRSTR
  L13_2 = L13_2["hero.45.name"]
  L12_2 = L12_2 .. L13_2
  L11_2.name = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2["isometric_tutor.island_3.npc_dialog_3"]
  L11_2.text = L12_2
  L11_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L11_2.speaker = A2_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.wait_close
  L6_2(L7_2)
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_unfade
  L8_2 = 1
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.battle
  L6_2.tutorial_move = true
  if A3_2 then
    L6_2 = A1_2.battle
    L6_2 = L6_2._decor
    if L6_2 then
      L6_2 = A1_2.battle
      L6_2 = L6_2._decor
      L6_2 = L6_2._cache_anim
      if L6_2 then
        goto lbl_124
      end
    end
    L6_2 = {}
    ::lbl_124::
    L7_2 = L6_2.castle
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.start_animation
      L10_2 = "Idle_start"
      L11_2 = true
      L8_2(L9_2, L10_2, L11_2)
    end
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = math
      L1_3 = L1_3.cos
      L2_3 = math
      L2_3 = L2_3.pi
      L3_3 = A0_3 + 0.5
      L2_3 = L2_3 * L3_3
      L2_3 = L2_3 * 2
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3 / 2
      L1_3 = L1_3 + 0.5
      return L1_3
    end
    
    L9_2 = A1_2.battle
    L9_2 = L9_2._decor
    L9_2 = L9_2._mobs
    L9_2 = L9_2[7]
    if not L9_2 then
      L9_2 = {}
    end
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L14_2.force_snd = true
    end
    L10_2 = A3_2.delegate
    if L10_2 then
      L10_2 = A3_2.delegate
      L10_2 = L10_2.bars
      if L10_2 then
        L10_2 = A3_2.delegate
        L10_2 = L10_2.bars
        L11_2 = L10_2
        L10_2 = L10_2.hide
        L10_2(L11_2)
      end
    end
    L10_2 = A1_2.battle
    L10_2 = L10_2.root_tr
    L10_2 = L10_2.Scale
    L11_2 = A1_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.move_camera_to
    L13_2 = A3_2.position
    L14_2 = 1.5
    L15_2 = L7_1.ease_in_out
    L16_2 = 0.35
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L12_2 = A3_2
    L11_2 = A3_2.set_action
    L13_2 = "atk2"
    L14_2 = false
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = L0_1.pause
    L12_2 = 1
    L11_2(L12_2)
    L11_2 = A3_2.delegate
    if L11_2 then
      L11_2 = A3_2.delegate
      L11_2.force_snd = true
      L11_2 = A3_2.delegate
      L12_2 = L11_2
      L11_2 = L11_2.play_skill_cast_snd
      L13_2 = "BossDragonGuard"
      L11_2(L12_2, L13_2)
      L11_2 = A3_2.delegate
      L11_2.force_snd = nil
    end
    L11_2 = A1_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.shake_camera_y
    L13_2 = 20
    L14_2 = 0.05
    L15_2 = 6
    L16_2 = L8_2
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = L0_1.pause
    L12_2 = 0.3
    L11_2(L12_2)
    if L7_2 then
      L12_2 = L7_2
      L11_2 = L7_2.start_animation
      L13_2 = "Start"
      L14_2 = false
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = L7_2
      L11_2 = L7_2.add_animation
      L13_2 = "Idle"
      L14_2 = true
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = L7_2.thread
      L12_2 = L11_2
      L11_2 = L11_2.Update
      L13_2 = 0
      L11_2(L12_2, L13_2)
    end
    L11_2 = L0_1.pause
    L12_2 = 0.7
    L11_2(L12_2)
    L11_2 = A1_2.battle
    L11_2 = L11_2._decor
    if L11_2 then
      L11_2 = ipairs
      L12_2 = L9_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = L15_2
        L16_2 = L15_2.start_animation
        L18_2 = "Idle"
        L19_2 = true
        L16_2(L17_2, L18_2, L19_2)
        L15_2.force_snd = nil
      end
    end
    L11_2 = L0_1.pause
    L12_2 = 0.2
    L11_2(L12_2)
    L12_2 = A3_2
    L11_2 = A3_2.do_idle
    L11_2(L12_2)
    L11_2 = L0_1.pause
    L12_2 = 2
    L11_2(L12_2)
    L11_2 = A1_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.move_camera_to
    L13_2 = L4_2.position
    L14_2 = 1.5
    L15_2 = L7_1.ease_in_out
    L16_2 = L10_2
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = A3_2.delegate
    if L11_2 then
      L11_2 = A3_2.delegate
      L11_2 = L11_2.bars
      if L11_2 then
        L11_2 = A3_2.delegate
        L11_2 = L11_2.bars
        L12_2 = L11_2
        L11_2 = L11_2.show
        L11_2(L12_2)
      end
    end
  end
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_fade
  L8_2 = 0.6
  L9_2 = 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.npc_battle_dialog
  L6_2 = L6_2._top_panel
  L6_2.visible = false
  L6_2 = A1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = {}
  L9_2 = {}
  L9_2.hero_unit_name = "unit_45_2"
  L9_2.enemy_unit_name = "unit_1_1"
  L9_2.is_hero = true
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.45.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_3.npc_dialog_4"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = A2_2
  L10_2 = {}
  L10_2.hero_unit_name = "unit_45_2"
  L10_2.enemy_unit_name = "unit_1_4"
  L10_2.is_hero = false
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.1.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_3.npc_dialog_5"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = L4_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.wait_close
  L6_2(L7_2)
  L6_2 = A1_2.battle
  L6_2.tutorial_move = nil
  L7_2 = A1_2
  L6_2 = A1_2.show_user_gui
  L6_2(L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.set_pointer_visible_state
  L8_2 = true
  L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.end_pause_battle
  L6_2(L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.stop_move
  L6_2(L7_2)
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_unfade
  L8_2 = 1
  L6_2(L7_2, L8_2)
  L7_2 = A2_2
  L6_2 = A2_2.set_action
  L8_2 = "ult"
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A2_2.delegate
  if L6_2 then
    A2_2.is_death_with_effect = true
    L6_2 = A2_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.make_visible
    L8_2 = {}
    L8_2.alpha = 0
    L8_2.time = 1
    
    function L9_2()
      local L0_3, L1_3
      L0_3 = A2_2
      L1_3 = L0_3
      L0_3 = L0_3.do_die
      L0_3(L1_3)
    end
    
    L8_2.end_function = L9_2
    L6_2(L7_2, L8_2)
  else
    L7_2 = A2_2
    L6_2 = A2_2.do_die
    L6_2(L7_2)
  end
  L6_2 = L5_2.delegate
  L7_2 = L6_2
  L6_2 = L6_2.make_visible
  L8_2 = {}
  L8_2.alpha = 0
  L8_2.time = 1
  L6_2(L7_2, L8_2)
end

L7_1.play_animation_end = L9_1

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
  L4_2 = L3_2.battle
  L4_2 = L4_2.model
  L5_2 = require
  L6_2 = "tutorial.isometric.island_2"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.override_units
  L7_2 = L4_2
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.wait_auto_toggle
  L6_2(L7_2)
  while true do
    L7_2 = L4_2
    L6_2 = L4_2.is_playing
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      break
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
  end
  L6_2 = L4_2.result_code
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = L5_1.battle_result_code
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
  end
  return L7_2
end

L7_1.wait_battle = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.current_scene
  L2_2 = L1_2.battle
  L2_2 = L2_2.autoplay
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.on_autoplay
    L2_2(L3_2)
  end
  L2_2 = L0_1.pause
  L3_2 = 1.5
  L2_2(L3_2)
  L2_2 = L1_2.battle
  L2_2 = L2_2.autoplay
  if L2_2 then
    return
  end
  L2_2 = A0_2.fader
  if not L2_2 then
    L2_2 = L4_1
    L2_2 = L2_2()
    A0_2.fader = L2_2
  end
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.hide
  L2_2(L3_2)
  L2_2 = L0_1.pause
  L3_2 = 0.5
  L2_2(L3_2)
  L2_2 = L1_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.pause_battle
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show_button_popup
  L4_2 = TRSTR
  L4_2 = L4_2["tutorial.touch_to_use_auto"]
  L5_2 = "autoplay"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.fader
  L4_2 = L3_2
  L3_2 = L3_2.show_pointer_on_widget
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  while true do
    L3_2 = L1_2.battle
    L3_2 = L3_2.autoplay
    if L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  L3_2 = L1_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.resume_battle
  L3_2(L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.hide_popup
  L3_2(L4_2)
  L3_2 = A0_2.fader
  L4_2 = L3_2
  L3_2 = L3_2.hide
  L3_2(L4_2)
end

L7_1.wait_auto_toggle = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWindowButtonWidget
  L5_2 = "close"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2 = A1_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipe"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L4_2 = A2_2
  L3_2 = A2_2.show
  L5_2 = A1_2.root
  L6_2 = "equip"
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.wait_close
  L3_2(L4_2)
  L4_2 = A2_2
  L3_2 = A2_2.hide
  L3_2(L4_2)
end

L7_1.do_equip_item = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L4_2 = A1_2.model
  L4_2 = L4_2.isometric_tutorial
  L4_2 = L4_2.config
  L4_2 = L4_2.step
  if 3 <= L4_2 then
    return
  end
  L5_2 = false
  L6_2 = 1
  L7_2 = 2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L3_1.initial_world_heroes
    L10_2 = L10_2.by_no
    L10_2 = L10_2[L9_2]
    L11_2 = A1_2.model
    L11_2 = L11_2.heroes
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = A1_2.available
    L13_2 = L12_2
    L12_2 = L12_2.has_equip_for_hero
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L5_2 = true
      break
    end
  end
  if not L5_2 then
    return
  end
  L7_2 = A3_2
  L6_2 = A3_2.pause_battle
  L6_2(L7_2)
  L6_2 = L0_1.pause
  L7_2 = 1.2
  L6_2(L7_2)
  while true do
    L6_2 = MyGUI
    L6_2 = L6_2.InputManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.getTopModalWidget
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      break
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
  end
  L6_2 = require
  L7_2 = "window.isometric_tutor.heroes_info_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "window.hero_info.hero_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "window.hero_item.hero_item_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L2_1.current_scene
  L11_2 = L9_2
  L10_2 = L9_2.lock_buttons
  L12_2 = "heroes_info"
  L10_2(L11_2, L12_2)
  L10_2 = L2_1.current_scene
  L10_2 = L10_2.on_mouse_down
  
  function L11_2()
    local L0_3, L1_3
  end
  
  L9_2.on_mouse_down = L11_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = L9_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L10_2
    L9_2.on_mouse_down = L0_3
  end
  
  L12_2 = A0_2.fader
  if not L12_2 then
    L12_2 = L4_1
    L12_2 = L12_2()
    A0_2.fader = L12_2
  end
  L12_2 = A0_2.fader
  L9_2.tutor_fader = L12_2
  L14_2 = L12_2
  L13_2 = L12_2.show
  L15_2 = L9_2.gui
  L16_2 = "heroes_info"
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = L12_2
  L13_2 = L12_2.show_popup
  L15_2 = TRSTR
  L15_2 = L15_2["tutorial.let_us_equip_hero"]
  L16_2 = "top"
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L7_1.wait_window
  L14_2 = L6_2
  L13_2 = L13_2(L14_2)
  L15_2 = L12_2
  L14_2 = L12_2.hide
  L14_2(L15_2)
  L14_2 = L11_2
  L14_2()
  L15_2 = L13_2
  L14_2 = L13_2.set_manual_scroll
  L16_2 = false
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWindowButtonWidget
  L16_2 = "close"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.enabled = false
  
  function L14_2()
    local L0_3, L1_3, L2_3
    L0_3 = L13_2
    L1_3 = L0_3
    L0_3 = L0_3._get_hero_widget
    
    function L2_3(A0_4)
      local L1_4, L2_4
      L1_4 = A0_4.id
      L2_4 = L3_1.initial_world_heroes
      L2_4 = L2_4.by_no
      L2_4 = L2_4[1]
      L2_4 = L2_4.id
      L1_4 = L1_4 == L2_4
      return L1_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    return L0_3
  end
  
  L15_2 = L14_2
  L15_2 = L15_2()
  while not L15_2 do
    L16_2 = coroutine
    L16_2 = L16_2.yield
    L16_2()
    L16_2 = L14_2
    L16_2 = L16_2()
    L15_2 = L16_2
  end
  L17_2 = L12_2
  L16_2 = L12_2.show
  L18_2 = L15_2
  L16_2(L17_2, L18_2)
  L16_2 = L7_1.wait_window
  L17_2 = L7_2
  L16_2 = L16_2(L17_2)
  
  function L17_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = 1
    L2_3 = 6
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L6_1.get_view
      L6_3 = L16_2.root
      L7_3 = "equip_"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_3 or L6_3
      L6_3 = A0_3 and L4_3 == A0_3
      L5_3.needMouse = L6_3
    end
  end
  
  function L18_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 1
    L1_3 = 6
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L6_1.get_view
      L5_3 = L16_2.root
      L6_3 = "equip_"
      L7_3 = L3_3
      L6_3 = L6_3 .. L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.needMouse = true
    end
  end
  
  L20_2 = L16_2
  L19_2 = L16_2.set_change_hero_enabled
  L21_2 = false
  L19_2(L20_2, L21_2)
  L19_2 = L16_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWindowButtonWidget
  L21_2 = "close"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.enabled = false
  L19_2 = L16_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "getexp"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.needMouse = false
  L19_2 = L16_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "get_herostone"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.needMouse = false
  L19_2 = L16_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "evolution"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.needMouse = false
  L19_2 = L16_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "upgrade"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.needMouse = false
  L19_2 = L16_2.show_skill_popup
  L20_2 = L16_2.show_error_popup
  
  function L21_2()
    local L0_3, L1_3
  end
  
  L16_2.show_skill_popup = L21_2
  
  function L21_2()
    local L0_3, L1_3
  end
  
  L16_2.show_error_popup = L21_2
  L21_2 = L16_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "skill_list"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.needMouse = false
  L22_2 = L16_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "goto_skills"
  L22_2 = L22_2(L23_2, L24_2)
  L22_2.needMouse = false
  L22_2 = L16_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "goto_info"
  L22_2 = L22_2(L23_2, L24_2)
  L22_2.needMouse = false
  L22_2 = L17_2
  L22_2()
  L23_2 = L12_2
  L22_2 = L12_2.hide
  L22_2(L23_2)
  L23_2 = L16_2
  L22_2 = L16_2.get_hero_model
  L22_2 = L22_2(L23_2)
  L23_2 = A1_2.instance
  L23_2 = L23_2.model
  L23_2 = L23_2.inventory
  L24_2 = A1_2.available
  L25_2 = L24_2
  L24_2 = L24_2.has_equip_for_hero
  L26_2 = L22_2
  L24_2 = L24_2(L25_2, L26_2)
  if L24_2 then
    L25_2 = L22_2
    L24_2 = L22_2.get_equip_info
    L24_2 = L24_2(L25_2)
    L26_2 = L22_2
    L25_2 = L22_2.get_equip
    L25_2 = L25_2(L26_2)
    L26_2 = 1
    L27_2 = #L25_2
    L28_2 = 1
    for L29_2 = L26_2, L27_2, L28_2 do
      L30_2 = L25_2[L29_2]
      L30_2 = L30_2.id
      if L30_2 == 0 then
        L30_2 = "equip"
        L31_2 = L29_2
        L32_2 = "_id"
        L30_2 = L30_2 .. L31_2 .. L32_2
        L30_2 = L24_2[L30_2]
        L32_2 = L23_2
        L31_2 = L23_2.get_items_count
        L33_2 = L30_2
        L31_2 = L31_2(L32_2, L33_2)
        if 0 < L31_2 then
          L31_2 = L17_2
          L32_2 = L29_2
          L31_2(L32_2)
          L32_2 = L12_2
          L31_2 = L12_2.show
          L33_2 = L16_2.root
          L34_2 = "Items"
          L35_2 = "equip_"
          L36_2 = L29_2
          L35_2 = L35_2 .. L36_2
          L31_2(L32_2, L33_2, L34_2, L35_2)
          L31_2 = L7_1.wait_window
          L32_2 = L8_2
          L31_2 = L31_2(L32_2)
          L33_2 = L12_2
          L32_2 = L12_2.hide
          L32_2(L33_2)
          L33_2 = A0_2
          L32_2 = A0_2.do_equip_item
          L34_2 = L31_2
          L35_2 = L12_2
          L32_2(L33_2, L34_2, L35_2)
          L32_2 = L17_2
          L32_2()
          break
        end
      end
    end
  end
  L25_2 = L16_2
  L24_2 = L16_2.set_change_hero_enabled
  L26_2 = true
  L24_2(L25_2, L26_2)
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWindowButtonWidget
  L26_2 = "close"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.enabled = true
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "getexp"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "get_herostone"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "evolution"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L16_2.show_skill_popup = L19_2
  L16_2.show_error_popup = L20_2
  L21_2.needMouse = true
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "goto_skills"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L16_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "goto_info"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L18_2
  L24_2()
  L24_2 = L7_1.send_stat_event
  L25_2 = {}
  L25_2.k1 = "done"
  L26_2 = "equip_hero"
  L24_2(L25_2, L26_2)
  L25_2 = L12_2
  L24_2 = L12_2.hide
  L24_2(L25_2)
  L25_2 = L13_2
  L24_2 = L13_2.set_manual_scroll
  L26_2 = true
  L24_2(L25_2, L26_2)
  L24_2 = L13_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWindowButtonWidget
  L26_2 = "close"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.enabled = true
  L25_2 = L12_2
  L24_2 = L12_2.close
  L24_2(L25_2)
  L9_2.tutor_fader = nil
  L25_2 = A2_2
  L24_2 = A2_2.get_data_to_store
  L24_2 = L24_2(L25_2)
  L24_2.step = 3
  L26_2 = A0_2
  L25_2 = A0_2.send_complete_command
  L27_2 = 0
  L28_2 = L24_2
  L25_2(L26_2, L27_2, L28_2)
  while true do
    L25_2 = MyGUI
    L25_2 = L25_2.InputManager
    L25_2 = L25_2.getInstancePtr
    L25_2 = L25_2()
    L26_2 = L25_2
    L25_2 = L25_2.getTopModalWidget
    L25_2 = L25_2(L26_2)
    if not L25_2 then
      break
    end
    L25_2 = coroutine
    L25_2 = L25_2.yield
    L25_2()
  end
  L26_2 = A3_2
  L25_2 = A3_2.end_pause_battle
  L25_2(L26_2)
end

L7_1.wait_upgrade_hero = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = L8_1
  L2_2.island_id = L3_2
  return L2_2
end

L7_1.get_progress_data = L9_1
return L7_1
