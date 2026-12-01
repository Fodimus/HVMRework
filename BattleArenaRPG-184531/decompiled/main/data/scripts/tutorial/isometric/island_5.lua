local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tutorial_fader"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = 5

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3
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
    L3_3 = L9_1
    L3_3 = L2_3[L3_3]
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L3_3[1]
    L5_3 = L0_3.ally_battle_units
    if not L5_3 then
      L5_3 = {}
    end
    L6_3 = L9_1
    L6_3 = L5_3[L6_3]
    if not L6_3 then
      L6_3 = {}
    end
    L7_3 = L6_3[1]
    L8_3 = L2_2.model
    L8_3 = L8_3.isometric_tutorial
    L9_3 = L8_3.config
    L9_3 = L9_3.step
    L1_2.lock_by_tutor_dialog = true
    L10_3 = L0_3.task_points
    if not L10_3 then
      L10_3 = {}
    end
    L11_3 = L0_1.ifind
    L12_3 = L10_3
    
    function L13_3(A0_4)
      local L1_4
      L1_4 = A0_4.task_id
      L1_4 = L1_4 == 6
      return L1_4
    end
    
    L11_3, L12_3 = L11_3(L12_3, L13_3)
    if L7_3 and L4_3 then
      L13_3 = L4_3.tutor_type
      if L13_3 == "tutor_pack" then
        L4_3.tutor_progress_step = 1
        while true do
          L13_3 = L1_3.position
          L13_3 = L13_3[1]
          if not (L13_3 < 4630) then
            break
          end
          L13_3 = coroutine
          L13_3 = L13_3.yield
          L13_3()
        end
        if L12_3 then
          L14_3 = L12_3
          L13_3 = L12_3.hide
          L13_3(L14_3)
        end
        L13_3 = A0_2
        L14_3 = L13_3
        L13_3 = L13_3.play_animation
        L15_3 = L4_3
        L16_3 = L7_3
        L13_3 = L13_3(L14_3, L15_3, L16_3)
        L12_3 = L13_3
        if L12_3 then
          L14_3 = L12_3
          L13_3 = L12_3.show
          L13_3(L14_3)
        end
        L13_3 = false
        while not L13_3 do
          L14_3 = A0_2
          L15_3 = L14_3
          L14_3 = L14_3.wait_battle
          L16_3 = L1_3
          L17_3 = L4_3
          L14_3 = L14_3(L15_3, L16_3, L17_3)
          L13_3 = L14_3
        end
        while true do
          L15_3 = L4_3
          L14_3 = L4_3.is_alive
          L14_3 = L14_3(L15_3)
          if not L14_3 then
            break
          end
          L14_3 = coroutine
          L14_3 = L14_3.yield
          L14_3()
        end
        L14_3 = L2_1.current_scene
        L1_2 = L14_3
        while true do
          L14_3 = L1_2.name
          if L14_3 == "IsometricTutorialScene" then
            break
          end
          L14_3 = coroutine
          L14_3 = L14_3.yield
          L14_3()
          L14_3 = L2_1.current_scene
          L1_2 = L14_3
        end
        L15_3 = L1_3
        L14_3 = L1_3.stop_move
        L14_3(L15_3)
        L14_3 = L1_2
        L15_3 = L14_3
        L14_3 = L14_3.pause_battle
        L14_3(L15_3)
        if L12_3 then
          L15_3 = L12_3
          L14_3 = L12_3.hide
          L16_3 = true
          L14_3(L15_3, L16_3)
        end
        L14_3 = L0_1.pause
        L15_3 = 1
        L14_3(L15_3)
        L14_3 = L1_2
        L15_3 = L14_3
        L14_3 = L14_3.hide_task_panel
        L16_3 = true
        L14_3(L15_3, L16_3)
        L14_3 = L1_2
        L15_3 = L14_3
        L14_3 = L14_3.set_pointer_visible_state
        L16_3 = false
        L14_3(L15_3, L16_3)
        L14_3 = A0_2
        L15_3 = L14_3
        L14_3 = L14_3.wait_upgrade_hero
        L16_3 = L0_3
        L14_3(L15_3, L16_3)
        L14_3 = A0_2
        L15_3 = L14_3
        L14_3 = L14_3.play_animation_end
        L16_3 = L1_2
        L17_3 = L7_3
        L14_3(L15_3, L16_3, L17_3)
        L14_3 = L8_1.destroy_barricades
        L15_3 = L0_3
        L16_3 = L9_1
        L14_3(L15_3, L16_3)
        L14_3 = L1_2
        L15_3 = L14_3
        L14_3 = L14_3.pause_battle
        L14_3(L15_3)
        L14_3 = L8_1.send_stat_event
        L15_3 = {}
        L15_3.k1 = "start"
        L16_3 = "tutor_pack"
        L14_3(L15_3, L16_3)
        L14_3 = require
        L15_3 = "window.actions.tutor_pack_modal"
        L14_3 = L14_3(L15_3)
        L14_3 = L14_3()
        L16_3 = L14_3
        L15_3 = L14_3.show
        L15_3(L16_3)
        L16_3 = L14_3
        L15_3 = L14_3.wait_close
        L15_3(L16_3)
        L15_3 = L8_1.send_stat_event
        L16_3 = {}
        L16_3.k1 = "1"
        L17_3 = "tutor_pack"
        L15_3(L16_3, L17_3)
        L15_3 = L8_1.send_stat_event
        L16_3 = {}
        L16_3.k1 = "start"
        L17_3 = "tutor_multy_pack"
        L15_3(L16_3, L17_3)
        L15_3 = require
        L16_3 = "window.actions.tutor_multy_pack_modal"
        L15_3 = L15_3(L16_3)
        L15_3 = L15_3()
        L17_3 = L15_3
        L16_3 = L15_3.show
        L16_3(L17_3)
        L17_3 = L15_3
        L16_3 = L15_3.wait_close
        L16_3(L17_3)
        L16_3 = L8_1.send_stat_event
        L17_3 = {}
        L17_3.k1 = "1"
        L18_3 = "tutor_multy_pack"
        L16_3(L17_3, L18_3)
    end
    elseif L7_3 then
      L14_3 = L1_3
      L13_3 = L1_3.stop_move
      L13_3(L14_3)
      L13_3 = L1_2
      L14_3 = L13_3
      L13_3 = L13_3.pause_battle
      L13_3(L14_3)
      L13_3 = L0_1.pause
      L14_3 = 1
      L13_3(L14_3)
      if L9_3 < 2 then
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
        if L12_3 then
          L14_3 = L12_3
          L13_3 = L12_3.hide
          L15_3 = true
          L13_3(L14_3, L15_3)
        end
        L13_3 = A0_2
        L14_3 = L13_3
        L13_3 = L13_3.wait_upgrade_hero
        L15_3 = L0_3
        L13_3(L14_3, L15_3)
      end
      L13_3 = A0_2
      L14_3 = L13_3
      L13_3 = L13_3.play_animation_end
      L15_3 = L1_2
      L16_3 = L7_3
      L13_3(L14_3, L15_3, L16_3)
      L13_3 = L8_1.destroy_barricades
      L14_3 = L0_3
      L15_3 = L9_1
      L13_3(L14_3, L15_3)
      L13_3 = L1_2
      L14_3 = L13_3
      L13_3 = L13_3.pause_battle
      L13_3(L14_3)
      L13_3 = L8_1.send_stat_event
      L14_3 = {}
      L14_3.k1 = "start"
      L15_3 = "tutor_pack"
      L13_3(L14_3, L15_3)
      L13_3 = require
      L14_3 = "window.actions.tutor_pack_modal"
      L13_3 = L13_3(L14_3)
      L13_3 = L13_3()
      L15_3 = L13_3
      L14_3 = L13_3.show
      L14_3(L15_3)
      L15_3 = L13_3
      L14_3 = L13_3.wait_close
      L14_3(L15_3)
      L14_3 = L8_1.send_stat_event
      L15_3 = {}
      L15_3.k1 = "1"
      L16_3 = "tutor_pack"
      L14_3(L15_3, L16_3)
      L14_3 = L8_1.send_stat_event
      L15_3 = {}
      L15_3.k1 = "start"
      L16_3 = "tutor_multy_pack"
      L14_3(L15_3, L16_3)
      L14_3 = require
      L15_3 = "window.actions.tutor_multy_pack_modal"
      L14_3 = L14_3(L15_3)
      L14_3 = L14_3()
      L16_3 = L14_3
      L15_3 = L14_3.show
      L15_3(L16_3)
      L16_3 = L14_3
      L15_3 = L14_3.wait_close
      L15_3(L16_3)
      L15_3 = L8_1.send_stat_event
      L16_3 = {}
      L16_3.k1 = "1"
      L17_3 = "tutor_multy_pack"
      L15_3(L16_3, L17_3)
      L16_3 = L0_3
      L15_3 = L0_3.get_data_to_store
      L15_3 = L15_3(L16_3)
      L16_3 = L15_3.killed_battle_monsters
      if not L16_3 then
        L16_3 = {}
        L15_3.killed_battle_monsters = L16_3
      end
      L16_3 = {}
      L17_3 = L7_3.proto
      L17_3 = L17_3.config_id
      L16_3[1] = L17_3
      L17_3 = table
      L17_3 = L17_3.insert
      L18_3 = L15_3.killed_battle_monsters
      L19_3 = {}
      L20_3 = L9_1
      L19_3.island_id = L20_3
      L19_3.units = L16_3
      L17_3(L18_3, L19_3)
      L17_3 = A0_2
      L18_3 = L17_3
      L17_3 = L17_3.send_complete_command
      L19_3 = 0
      L20_3 = L15_3
      L17_3(L18_3, L19_3, L20_3)
    else
      L13_3 = L8_1.destroy_barricades
      L14_3 = L0_3
      L15_3 = L9_1
      L13_3(L14_3, L15_3)
    end
    L13_3 = L8_1.activate_task
    L14_3 = 7
    L13_3(L14_3)
    while true do
      L13_3 = L1_2.top_modal
      if not L13_3 then
        break
      end
      L13_3 = coroutine
      L13_3 = L13_3.yield
      L13_3()
      L13_3 = L2_1.current_scene
      L1_2 = L13_3
    end
    L13_3 = L1_2
    L14_3 = L13_3
    L13_3 = L13_3.unlock_buttons
    L13_3(L14_3)
    L13_3 = L1_2
    L14_3 = L13_3
    L13_3 = L13_3.end_pause_battle
    L13_3(L14_3)
    L14_3 = L1_3
    L13_3 = L1_3.stop_move
    L13_3(L14_3)
    L1_2.lock_by_tutor_dialog = nil
    while true do
      L13_3 = L1_3.position
      L13_3 = L13_3[1]
      if not (L13_3 < 5700) then
        break
      end
      L13_3 = coroutine
      L13_3 = L13_3.yield
      L13_3()
    end
    L14_3 = L0_3
    L13_3 = L0_3.get_data_to_store
    L13_3 = L13_3(L14_3)
    L14_3 = A0_2
    L15_3 = L14_3
    L14_3 = L14_3.complete
    L16_3 = L13_3
    L14_3(L15_3, L16_3)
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

L8_1.start = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L2_1.current_scene
  L4_2 = L3_2.battle
  L4_2 = L4_2.model
  L5_2 = L4_2.main_hero
  if not A2_2 or not A1_2 then
    return
  end
  L6_2 = L3_2.npc_popup
  L8_2 = L6_2
  L7_2 = L6_2.is_visible
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.hide
    L7_2(L8_2)
  end
  L8_2 = L3_2
  L7_2 = L3_2.set_pointer_visible_state
  L9_2 = false
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.stop_move
  L7_2(L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.do_idle
  L7_2(L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.pause_battle
  L7_2(L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.hide_user_gui
  L7_2(L8_2)
  L7_2 = L3_2.battle
  L7_2.tutorial_move = true
  L7_2 = L3_2.battle
  L7_2 = L7_2.root_tr
  L7_2 = L7_2.Scale
  L8_2 = L3_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.move_camera_to
  L10_2 = A1_2.position
  L11_2 = 1
  L12_2 = L8_1.ease_in_out
  L13_2 = 0.55
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = L0_1.pause
  L9_2 = 0.5
  L8_2(L9_2)
  L8_2 = A1_2.current_skill
  if L8_2 then
    L8_2 = A1_2.current_skill
    L9_2 = L8_2
    L8_2 = L8_2.interrupt
    L8_2(L9_2)
  end
  L9_2 = A1_2
  L8_2 = A1_2.do_idle
  L8_2(L9_2)
  L8_2 = L3_2.battle
  L8_2 = L8_2._decor
  if L8_2 then
    L8_2 = L3_2.battle
    L8_2 = L8_2._decor
    L8_2 = L8_2._mobs
    if L8_2 then
      L8_2 = L3_2.battle
      L8_2 = L8_2._decor
      L8_2 = L8_2._mobs
      L8_2 = L8_2[5]
      if not L8_2 then
        L8_2 = {}
      end
      L9_2 = ipairs
      L10_2 = L8_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        if L12_2 == 1 then
          L15_2 = A2_2
          L14_2 = A2_2.set_action
          L16_2 = "atk3"
          L17_2 = false
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = ui_event_sound
          L15_2 = "snd_plamya_dmg"
          L14_2(L15_2)
          L14_2 = L0_1.pause
          L15_2 = 0.6
          L14_2(L15_2)
          L15_2 = L13_2
          L14_2 = L13_2.start_animation
          L16_2 = "Death"
          L17_2 = false
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = L13_2.skeleton
          L14_2 = L14_2.controller
          
          function L15_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = {}
            L1_3 = L13_2.position
            L1_3 = L1_3[1]
            L2_3 = L13_2.position
            L2_3 = L2_3[2]
            L0_3[1] = L1_3
            L0_3[2] = L2_3
            L1_3 = {}
            L2_3 = L3_1.effects
            L2_3 = L2_3.by_name
            L2_3 = L2_3.ForestPriestess_crab_disappear
            L1_3.def = L2_3
            L1_3.origin = L0_3
            L2_3 = L3_2.battle
            L3_3 = L2_3
            L2_3 = L2_3.add_effect
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = L13_2
            L3_3 = L2_3
            L2_3 = L2_3.destroy
            L2_3(L3_3)
          end
          
          L14_2.OnEnd = L15_2
          L14_2 = L0_1.pause
          L15_2 = 0.7
          L14_2(L15_2)
        else
          L15_2 = A2_2
          L14_2 = A2_2.set_action
          L16_2 = "atk2"
          L17_2 = false
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = ui_event_sound
          L15_2 = "snd_plamya_dmg"
          L14_2(L15_2)
          L14_2 = L0_1.pause
          L15_2 = 0.6
          L14_2(L15_2)
          L15_2 = L13_2
          L14_2 = L13_2.start_animation
          L16_2 = "Death"
          L17_2 = false
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = L13_2.skeleton
          L14_2 = L14_2.controller
          
          function L15_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = {}
            L1_3 = L13_2.position
            L1_3 = L1_3[1]
            L2_3 = L13_2.position
            L2_3 = L2_3[2]
            L0_3[1] = L1_3
            L0_3[2] = L2_3
            L1_3 = {}
            L2_3 = L3_1.effects
            L2_3 = L2_3.by_name
            L2_3 = L2_3.ForestPriestess_crab_disappear
            L1_3.def = L2_3
            L1_3.origin = L0_3
            L2_3 = L3_2.battle
            L3_3 = L2_3
            L2_3 = L2_3.add_effect
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = L13_2
            L3_3 = L2_3
            L2_3 = L2_3.destroy
            L2_3(L3_3)
          end
          
          L14_2.OnEnd = L15_2
          L14_2 = L0_1.pause
          L15_2 = 0.7
          L14_2(L15_2)
        end
      end
      L9_2 = L0_1.pause
      L10_2 = 0.5
      L9_2(L10_2)
    end
  end
  L9_2 = A2_2
  L8_2 = A2_2.do_idle
  L8_2(L9_2)
  L3_2.speeker = A1_2
  L9_2 = L6_2
  L8_2 = L6_2.set_align
  L10_2 = "right"
  L8_2(L9_2, L10_2)
  L8_2 = L3_2.speeker
  L9_2 = L8_2
  L8_2 = L8_2.show_tutor_popup
  L10_2 = L6_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_5.dialog_1"]
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L0_1.pause
  L9_2 = 3
  L8_2(L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.hide
  L8_2(L9_2)
  L3_2.speeker = A2_2
  L9_2 = L6_2
  L8_2 = L6_2.set_align
  L10_2 = "left"
  L8_2(L9_2, L10_2)
  L8_2 = L3_2.speeker
  L9_2 = L8_2
  L8_2 = L8_2.show_tutor_popup
  L10_2 = L6_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_5.dialog_2"]
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L0_1.pause
  L9_2 = 3
  L8_2(L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.hide
  L8_2(L9_2)
  L8_2 = L3_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.move_camera_to
  L10_2 = L5_2.position
  L11_2 = 1
  L12_2 = L8_1.ease_in_out
  L13_2 = L7_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = L0_1.pause
  L9_2 = 0.5
  L8_2(L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.show_user_gui
  L8_2(L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.set_pointer_visible_state
  L10_2 = true
  L8_2(L9_2, L10_2)
  L8_2 = L8_1.activate_task
  L9_2 = 6
  L8_2 = L8_2(L9_2)
  L10_2 = L5_2
  L9_2 = L5_2.stop_move
  L9_2(L10_2)
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.set_camera_offset
  L11_2 = L5_2.delegate
  L11_2 = L11_2.position
  L11_2 = L11_2.x
  L11_2 = -L11_2
  L12_2 = L5_2.delegate
  L12_2 = L12_2.position
  L12_2 = L12_2.y
  L12_2 = -L12_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L3_2.battle
  L9_2.force_camera = true
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.update_camera
  L9_2(L10_2)
  L9_2 = L3_2.battle
  L9_2.tutorial_move = nil
  L10_2 = L3_2
  L9_2 = L3_2.end_pause_battle
  L9_2(L10_2)
  return L8_2
end

L8_1.play_animation = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.battle
  L3_2 = L3_2.model
  L3_2 = L3_2.main_hero
  L5_2 = A1_2
  L4_2 = A1_2.pause_battle
  L4_2(L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.hide_user_gui
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_ally_unit
  L6_2 = {}
  L6_2.id = 2
  L7_2 = L9_1
  L6_2.island_id = L7_2
  L7_2 = {}
  L8_2 = L3_2.position
  L8_2 = L8_2[1]
  L8_2 = L8_2 - 70
  L9_2 = L3_2.position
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
  L4_2.direction = -1
  L5_2 = L0_1.pause
  L6_2 = 0.5
  L5_2(L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.do_idle
  L5_2(L6_2)
  L6_2 = A2_2
  L5_2 = A2_2.do_idle
  L5_2(L6_2)
  L5_2 = L8_1.turn_towards
  L6_2 = A2_2
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.direction
  L4_2.direction = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.set_pointer_visible_state
  L7_2 = false
  L5_2(L6_2, L7_2)
  L5_2 = A2_2.def
  L5_2 = L5_2.id
  L6_2 = A1_2.npc_battle_dialog
  L6_2 = L6_2._top_panel
  L6_2.visible = false
  L6_2 = A1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.dark_fade
  L8_2 = 0.6
  L9_2 = 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.npc_battle_dialog
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = {}
  L9_2 = {}
  L9_2.hero_unit_name = "unit_1_2"
  L9_2.enemy_unit_name = "unit_582_1"
  L9_2.is_hero = true
  L10_2 = "#ffc548"
  L11_2 = TRSTR
  L11_2 = L11_2["hero.1.name"]
  L10_2 = L10_2 .. L11_2
  L9_2.name = L10_2
  L10_2 = TRSTR
  L10_2 = L10_2["isometric_tutor.island_5.npc_dialog_1"]
  L9_2.text = L10_2
  L9_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L9_2.speaker = L3_2
  L10_2 = {}
  L10_2.hero_unit_name = "unit_2_6"
  L10_2.enemy_unit_name = "unit_582_1"
  L10_2.is_hero = true
  L11_2 = "#ffc548"
  L12_2 = TRSTR
  L12_2 = L12_2["hero.2.name"]
  L11_2 = L11_2 .. L12_2
  L10_2.name = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["isometric_tutor.island_5.npc_dialog_2"]
  L10_2.text = L11_2
  L10_2.art_path = "gamedata/art/isometric_tutorial/npc/"
  L10_2.speaker = L4_2
  L11_2 = {}
  L11_2.hero_unit_name = "unit_2_6"
  L11_2.enemy_unit_name = "unit_582_1"
  L11_2.is_hero = false
  L12_2 = "#ffc548"
  L13_2 = TRSTR
  L14_2 = "hero."
  L15_2 = L5_2
  L16_2 = ".name"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2 = L13_2[L14_2]
  L12_2 = L12_2 .. L13_2
  L11_2.name = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2["isometric_tutor.island_5.npc_dialog_3"]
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
  L6_2 = L8_1.activate_task
  L7_2 = 7
  L6_2(L7_2)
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
  L7_2 = L3_2
  L6_2 = L3_2.stop_move
  L6_2(L7_2)
  L6_2 = A2_2.delegate
  if L6_2 then
    L6_2 = A2_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.make_visible
    L8_2 = {}
    L8_2.alpha = 0
    L8_2.time = 1
    
    function L9_2()
      local L0_3, L1_3
      A2_2.is_death_with_effect = true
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
  L6_2 = L4_2.delegate
  L7_2 = L6_2
  L6_2 = L6_2.make_visible
  L8_2 = {}
  L8_2.alpha = 0
  L8_2.time = 1
  L6_2(L7_2, L8_2)
end

L8_1.play_animation_end = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.isometric_tutorial
  L3_2 = L3_2.config
  L3_2 = L3_2.step
  if 2 <= L3_2 then
    return
  end
  L4_2 = nil
  L5_2 = 1
  L6_2 = 2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_1.initial_world_heroes
    L9_2 = L9_2.by_no
    L9_2 = L9_2[L8_2]
    L10_2 = L4_1.check_tutorial_equip
    L11_2 = L9_2.id
    L12_2 = L2_2
    L13_2 = true
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L4_2 = L9_2.id
      break
    end
  end
  if not L4_2 then
    return
  end
  L5_2 = L2_1.current_scene
  L7_2 = L5_2
  L6_2 = L5_2.lock_buttons
  L8_2 = "heroes_info"
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.pause_battle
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
  L9_2 = L0_1.pause
  L10_2 = 0.5
  L9_2(L10_2)
  L9_2 = L2_1.current_scene
  L9_2 = L9_2.on_mouse_down
  
  function L10_2()
    local L0_3, L1_3
  end
  
  L5_2.on_mouse_down = L10_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L9_2
    L5_2.on_mouse_down = L0_3
  end
  
  L11_2 = A0_2.fader
  if not L11_2 then
    L11_2 = L6_1
    L11_2 = L11_2()
    A0_2.fader = L11_2
  end
  L11_2 = A0_2.fader
  L5_2.tutor_fader = L11_2
  L13_2 = L11_2
  L12_2 = L11_2.show
  L14_2 = L5_2.gui
  L15_2 = "heroes_info"
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = L11_2
  L12_2 = L11_2.show_popup
  L14_2 = TRSTR
  L14_2 = L14_2["tutorial.let_us_upgrade_hero"]
  L15_2 = "top"
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = L8_1.wait_window
  L13_2 = L6_2
  L12_2 = L12_2(L13_2)
  L14_2 = L11_2
  L13_2 = L11_2.hide
  L13_2(L14_2)
  L13_2 = L10_2
  L13_2()
  L14_2 = L12_2
  L13_2 = L12_2.set_manual_scroll
  L15_2 = false
  L13_2(L14_2, L15_2)
  L13_2 = L12_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWindowButtonWidget
  L15_2 = "close"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.enabled = false
  
  function L13_2()
    local L0_3, L1_3, L2_3
    L0_3 = L12_2
    L1_3 = L0_3
    L0_3 = L0_3._get_hero_widget
    
    function L2_3(A0_4)
      local L1_4, L2_4
      L1_4 = A0_4.id
      L2_4 = L4_2
      L1_4 = L1_4 == L2_4
      return L1_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    return L0_3
  end
  
  L14_2 = L13_2
  L14_2 = L14_2()
  while not L14_2 do
    L15_2 = coroutine
    L15_2 = L15_2.yield
    L15_2()
    L15_2 = L13_2
    L15_2 = L15_2()
    L14_2 = L15_2
  end
  L16_2 = L11_2
  L15_2 = L11_2.show
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
  L15_2 = L8_1.wait_window
  L16_2 = L7_2
  L15_2 = L15_2(L16_2)
  
  function L16_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = 1
    L2_3 = 6
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L5_1.get_view
      L6_3 = L15_2.root
      L7_3 = "equip_"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_3 or L6_3
      L6_3 = A0_3 and L4_3 == A0_3
      L5_3.needMouse = L6_3
    end
  end
  
  function L17_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 1
    L1_3 = 6
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L5_1.get_view
      L5_3 = L15_2.root
      L6_3 = "equip_"
      L7_3 = L3_3
      L6_3 = L6_3 .. L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.needMouse = true
    end
  end
  
  L19_2 = L15_2
  L18_2 = L15_2.set_change_hero_enabled
  L20_2 = false
  L18_2(L19_2, L20_2)
  L18_2 = L15_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWindowButtonWidget
  L20_2 = "close"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.enabled = false
  L18_2 = L15_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "getexp"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.needMouse = false
  L18_2 = L15_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "get_herostone"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.needMouse = false
  L18_2 = L15_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "evolution"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.needMouse = false
  L18_2 = L15_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "upgrade"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.needMouse = false
  L18_2 = L15_2.show_skill_popup
  L19_2 = L15_2.show_error_popup
  
  function L20_2()
    local L0_3, L1_3
  end
  
  L15_2.show_skill_popup = L20_2
  
  function L20_2()
    local L0_3, L1_3
  end
  
  L15_2.show_error_popup = L20_2
  L20_2 = L15_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "skill_list"
  L20_2 = L20_2(L21_2, L22_2)
  L20_2.needMouse = false
  L21_2 = L15_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "goto_skills"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.needMouse = false
  L21_2 = L15_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "goto_info"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.needMouse = false
  L21_2 = L16_2
  L21_2()
  L22_2 = L11_2
  L21_2 = L11_2.hide
  L21_2(L22_2)
  L22_2 = L15_2
  L21_2 = L15_2.get_hero_model
  L21_2 = L21_2(L22_2)
  while true do
    L23_2 = L21_2
    L22_2 = L21_2.all_equip_collected
    L22_2 = L22_2(L23_2)
    if L22_2 then
      break
    end
    L23_2 = L21_2
    L22_2 = L21_2.get_equip
    L22_2 = L22_2(L23_2)
    L23_2 = 1
    L24_2 = #L22_2
    L25_2 = 1
    for L26_2 = L23_2, L24_2, L25_2 do
      L27_2 = L22_2[L26_2]
      L27_2 = L27_2.id
      if L27_2 == 0 then
        L27_2 = L16_2
        L28_2 = L26_2
        L27_2(L28_2)
        L28_2 = L11_2
        L27_2 = L11_2.show
        L29_2 = L15_2.root
        L30_2 = "Items"
        L31_2 = "equip_"
        L32_2 = L26_2
        L31_2 = L31_2 .. L32_2
        L27_2(L28_2, L29_2, L30_2, L31_2)
        L27_2 = L8_1.wait_window
        L28_2 = L8_2
        L27_2 = L27_2(L28_2)
        L29_2 = L11_2
        L28_2 = L11_2.hide
        L28_2(L29_2)
        L29_2 = A0_2
        L28_2 = A0_2.do_equip_item
        L30_2 = L27_2
        L31_2 = L11_2
        L28_2(L29_2, L30_2, L31_2)
        L28_2 = L16_2
        L28_2()
        break
      end
    end
    L23_2 = coroutine
    L23_2 = L23_2.yield
    L23_2()
  end
  L22_2 = L15_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "upgrade"
  L22_2 = L22_2(L23_2, L24_2)
  L22_2.needMouse = true
  L23_2 = L11_2
  L22_2 = L11_2.show
  L24_2 = L15_2.root
  L25_2 = "upgrade"
  L22_2(L23_2, L24_2, L25_2)
  L22_2 = L15_2.on_upgrade_MouseButtonClick
  L23_2 = L15_2.upgrade_hero
  L15_2.on_upgrade_MouseButtonClick = L23_2
  L23_2 = L21_2.rank
  while true do
    L24_2 = L21_2.rank
    if L24_2 ~= L23_2 then
      break
    end
    L24_2 = coroutine
    L24_2 = L24_2.yield
    L24_2()
  end
  L25_2 = L11_2
  L24_2 = L11_2.hide
  L24_2(L25_2)
  L25_2 = L11_2
  L24_2 = L11_2.close
  L24_2(L25_2)
  L24_2 = L0_1.pause
  L25_2 = 2
  L24_2(L25_2)
  L25_2 = L15_2
  L24_2 = L15_2.set_change_hero_enabled
  L26_2 = true
  L24_2(L25_2, L26_2)
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWindowButtonWidget
  L26_2 = "close"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.enabled = true
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "getexp"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "get_herostone"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "evolution"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L15_2.show_skill_popup = L18_2
  L15_2.show_error_popup = L19_2
  L20_2.needMouse = true
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "goto_skills"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L15_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "goto_info"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.needMouse = true
  L24_2 = L17_2
  L24_2()
  L15_2.on_upgrade_MouseButtonClick = L22_2
  L24_2 = L8_1.send_stat_event
  L25_2 = {}
  L25_2.k1 = "done"
  L26_2 = "improve_hero_rank"
  L24_2(L25_2, L26_2)
  L25_2 = L12_2
  L24_2 = L12_2.set_manual_scroll
  L26_2 = true
  L24_2(L25_2, L26_2)
  L24_2 = L12_2.root
  L25_2 = L24_2
  L24_2 = L24_2.findWindowButtonWidget
  L26_2 = "close"
  L24_2 = L24_2(L25_2, L26_2)
  L24_2.enabled = true
  L5_2.tutor_fader = nil
  L25_2 = A1_2
  L24_2 = A1_2.get_data_to_store
  L24_2 = L24_2(L25_2)
  L24_2.step = 2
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
  L26_2 = L5_2
  L25_2 = L5_2.end_pause_battle
  L25_2(L26_2)
end

L8_1.wait_upgrade_hero = L10_1

function L10_1(A0_2, A1_2, A2_2)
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

L8_1.do_equip_item = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
    L5_2 = L4_2.result_code
    if L5_2 ~= nil then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
  end
  L5_2 = L4_2.result_code
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L7_1.battle_result_code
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

L8_1.wait_battle = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = L9_1
  L2_2.island_id = L3_2
  return L2_2
end

L8_1.get_progress_data = L10_1
return L8_1
