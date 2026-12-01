local L0_184639, L5_184644 = require, "utils.common"
L0_184639 = L0_184639(L5_184644)
L5_184644 = require
local L5_184644, L2_184641 = L5_184644("tutorial.isometric.base"), "tutorial.isometric.base"
L2_184641 = require
L2_184641 = L2_184641("ui.scene_manager")
local L3_184642 = L0_184639.class, L5_184644
local L3_184642, L4_184643 = L3_184642(L5_184644), L5_184644
L4_184643 = 1

function L3_184642.start(A0_184645)
  local L1_184646 = L3_184642.baseclass.start, A0_184645
  L1_184646(A0_184645)
  L1_184646 = L2_184641.current_scene
  A0_184645._intro_thread = Sandbox.LuaThread(function()
    local L2_184652 = A0_184645.show_tutorial_scene
    L2_184652(A0_184645)
    local L1_184651 = A0_184645
    L2_184652 = L2_184641.current_scene
    L1_184646 = L2_184652
    L2_184652 = L1_184646.battle
    L2_184652 = L2_184652.model
    L1_184651 = L2_184652.main_hero
    while L1_184651.position[2] > -315 or L1_184651.position[1] < 800 do
    end
    local L3_184653 = L3_184642.activate_task(1), L2_184652:get_data_to_store()
    local L4_184654, L5_184655 = L2_184652:get_data_to_store(), A0_184645.complete, A0_184645, L2_184652:get_data_to_store()
    L5_184655(A0_184645, (L2_184652:get_data_to_store()))
    local L6_184656 = A0_184645
  end)
  local L2_184647, L3_184648 = application.thread.AddThread, application.thread, A0_184645._intro_thread
  L2_184647(L3_184648, A0_184645._intro_thread)
  local L4_184649 = A0_184645._intro_thread
end

function L3_184642.play_animation(A0_184657)
  local L1_184658, L2_184659, L3_184660, L4_184661, L5_184662, L6_184663, L7_184664, L8_184665, L9_184666
  L1_184658 = L2_184641.current_scene
  local L2_184659, L16_184673 = L1_184658.battle, nil
  L2_184659 = L2_184659.model
  L3_184660 = L2_184659.main_hero
  L4_184661 = L2_184659.enemy_battle_units
  L4_184661 = L4_184661 or {}
  L5_184662 = L4_184661[2]
  L5_184662 = L5_184662 or {}
  L6_184663 = L2_184659.ally_battle_units
  L6_184663 = L6_184663 or {}
  L7_184664 = L5_184662[1]
  L8_184665 = L6_184663[2]
  L8_184665 = L8_184665 or {}
  L9_184666 = L8_184665[1]
  if not (L3_184660 and L7_184664) or not L9_184666 then
    return
  end
  L16_184673 = L1_184658.pause_battle
  L16_184673(L1_184658)
  L16_184673 = L1_184658.hide_user_gui
  L16_184673(L1_184658)
  L16_184673 = L1_184658.npc_popup
  L3_184660:stop_move()
  L3_184660:do_idle()
  L1_184658:set_pointer_visible_state(false)
  L7_184664:set_action("Idle", true)
  L9_184666:set_action("Idle", true)
  L1_184658.battle.tutorial_move = true
  local L11_184668 = L0_184639.pause
  L11_184668(0.5)
  L11_184668 = L1_184658.battle
  L11_184668 = L11_184668.root_tr
  L11_184668 = L11_184668.Scale
  L1_184658.battle:move_camera_to(L7_184664.position, 0.5, L3_184642.ease_in_out, 0.6)
  L1_184658.speeker = L7_184664
  L16_184673:set_align("right")
  L1_184658.speeker:show_tutor_popup(L16_184673, TRSTR["isometric_tutor.island_1.dialog_1"])
  L0_184639.pause(2.5)
  L16_184673:hide()
  L1_184658.speeker = L9_184666
  L16_184673:set_align("left")
  L1_184658.speeker:show_tutor_popup(L16_184673, TRSTR["isometric_tutor.island_1.dialog_2"])
  L0_184639.pause(3)
  L16_184673:hide()
  L1_184658.battle:move_camera_to(L3_184660.position, 0.5, L3_184642.ease_in_out, L11_184668)
  local L17_184674 = L1_184658.battle.move_camera_to
  L17_184674 = L1_184658.battle
  L17_184674.tutorial_move = nil
  L17_184674 = L1_184658.show_user_gui
  L17_184674(L1_184658)
  L17_184674 = L3_184642.activate_task
  L17_184674(2)
  L17_184674 = L1_184658.set_pointer_visible_state
  L17_184674(L1_184658, true)
  L17_184674 = L1_184658.end_pause_battle
  L17_184674(L1_184658)
  L17_184674 = L3_184660.stop_move
  L17_184674(L3_184660)
  L16_184673._show_timer = 3
  L1_184658.speeker = L3_184660
  L17_184674 = L1_184658.speeker
  L17_184674 = L17_184674.show_tutor_popup
  local L13_184670 = L17_184674, L16_184673
  local L14_184671 = L16_184673, TRSTR
  L17_184674(L13_184670, L14_184671, TRSTR["isometric_tutor.island_1.dialog_3"])
  local L15_184672 = TRSTR["isometric_tutor.island_1.dialog_3"]
end

function L3_184642.get_progress_data(A0_184675, A1_184676)
  local L2_184677, L3_184678
  L2_184677 = {}
  L3_184678 = L4_184643
  L2_184677.island_id = L3_184678
  return L2_184677
end

return L3_184642
