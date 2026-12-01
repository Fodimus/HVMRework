local L0_184615 = require, "utils.common"
local L0_184615, L1_184616 = L0_184615("utils.common"), "utils.common"
L1_184616 = require
local L1_184616, L2_184617 = L1_184616("tutorial.isometric.base"), "tutorial.isometric.base"
L2_184617 = require
local L2_184617, L3_184618 = L2_184617("ui.scene_manager"), "ui.scene_manager"
L3_184618 = require
L3_184618 = L3_184618("client.mr_stat")
local L4_184619 = L0_184615.class, L1_184616
local L4_184619, L5_184620 = L4_184619(L1_184616), L1_184616

function L5_184620(A0_184621)
  L3_184618:stat_isometric_tutorial_start()
  local L1_184622 = L4_184619.baseclass.start, A0_184621
  L1_184622(A0_184621)
  L1_184622 = L2_184617.current_scene
  A0_184621._intro_thread = Sandbox.LuaThread(function()
    A0_184621:show_tutorial_scene()
    local L0_184626 = A0_184621.show_tutorial_scene
    L0_184626 = L2_184617.current_scene
    L1_184622 = L0_184626
    L0_184626 = L4_184619.send_stat_event
    L0_184626({k1 = "start"})
    L0_184626 = L1_184622.battle
    L0_184626 = L0_184626.model
    L0_184626 = L0_184626.main_hero
    local L1_184627 = A0_184621.play_start_animation, A0_184621, L1_184622
    L1_184627(A0_184621, L1_184622)
    L1_184627 = {}
    L1_184627.hp = L0_184626 and L0_184626.sp or 0
    local L2_184628, L3_184629 = A0_184621.complete, A0_184621, L1_184627
    L2_184628(L3_184629, L1_184627)
    local L4_184630 = L1_184627
  end)
  local L2_184623, L3_184624 = application.thread.AddThread, application.thread, A0_184621._intro_thread
  L2_184623(L3_184624, A0_184621._intro_thread)
  local L4_184625 = A0_184621._intro_thread
end

L4_184619.start = L5_184620

function L5_184620(A0_184631, A1_184632)
  A1_184632:pause_battle()
  local L2_184633 = A1_184632.hide_user_gui, A1_184632, true
  L2_184633(A1_184632, true)
  L2_184633 = A1_184632.battle
  L2_184633 = L2_184633.model
  L2_184633 = L2_184633.main_hero
  if L2_184633 and L2_184633.delegate then
    L2_184633._force_cast = true
    L2_184633.delegate:start_animation("Fall", false)
    L2_184633.delegate:add_animation("Idle", true)
    local L3_184634 = L2_184633.delegate.play_start_fly_anim, L2_184633.delegate, 1.3
    L3_184634 = L3_184634(L2_184633.delegate, 1.3, 0.4)
    if L3_184634 then
      L0_184615.pause(0.5)
      L3_184634:destroy()
      L0_184615.pause(1)
    else
      L0_184615.pause(1.5)
    end
    L2_184633._force_cast = nil
  end
  L3_184634 = A1_184632.npc_popup
  if L2_184633 and L2_184633.delegate then
    A1_184632.speeker = L2_184633
    L3_184634:set_align("left")
    L2_184633:show_tutor_popup(L3_184634, TRSTR["isometric_tutor.intro.dialog_1"])
    L0_184615.pause(2)
    A1_184632:show_user_gui()
    A1_184632:end_pause_battle()
    L2_184633:stop_move()
    L3_184634:hide()
    L0_184615.pause(0.5)
    A1_184632.speeker = L2_184633
    L3_184634._show_timer = 3
    local L4_184635 = L2_184633.show_tutor_popup, L2_184633, L3_184634
    local L6_184637 = L2_184633, L3_184634, TRSTR
    L4_184635(L6_184637, L3_184634, TRSTR["isometric_tutor.intro.dialog_2"])
    local L7_184638 = L3_184634
  end
  L4_184635 = L4_184619.activate_task
  L6_184637 = 1
  L4_184635(L6_184637)
  L4_184635 = L0_184615.pause
  L6_184637 = 1
  L4_184635(L6_184637)
end

L4_184619.play_start_animation = L5_184620
return L4_184619
