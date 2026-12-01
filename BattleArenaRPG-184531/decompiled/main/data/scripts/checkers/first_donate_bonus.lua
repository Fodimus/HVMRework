local L0_81354 = require, "checkers.base"
local L0_81354, L1_81355 = L0_81354("checkers.base"), "checkers.base"
L1_81355 = require
local L1_81355, L2_81356 = L1_81355("utils.common"), "utils.common"
L2_81356 = require
local L2_81356, L3_81357 = L2_81356("ui.scene_manager"), "ui.scene_manager"
L3_81357 = require
L3_81357 = L3_81357("client.context")
local L4_81358 = L1_81355.class, L0_81354
local L4_81358, L5_81359 = L4_81358(L0_81354), L0_81354
L4_81358.name = "first_donate_bonus"

function L5_81359(A0_81360)
  L4_81358.baseclass._init(A0_81360)
  local L2_81361 = L4_81358.baseclass._init
end

L4_81358._init = L5_81359

function L5_81359(A0_81362, A1_81363)
  local L2_81364 = A1_81363.get_user_profile_data, A1_81363, "first_donate_bonus_view"
  L2_81364 = L2_81364(A1_81363, "first_donate_bonus_view")
  if not L2_81364 then
    return false
  end
  local L3_81365 = A1_81363.exec_time or A1_81363:server_time()
  local L4_81366 = A1_81363.get_begin_of_local_day, A1_81363, 0
  L4_81366 = L4_81366(A1_81363, 0, L2_81364)
  local L5_81367, L6_81368 = A1_81363.get_begin_of_local_day, A1_81363, 0
  local L7_81369 = 0, L3_81365
  local L5_81367, L8_81370 = L5_81367(L6_81368, L7_81369, L3_81365), L3_81365
  L6_81368 = L4_81366 >= L5_81367
  return L6_81368
end

L4_81358.check_the_same_day = L5_81359

function L5_81359(A0_81371, A1_81372, A2_81373)
  L4_81358.baseclass.process(A0_81371, A1_81372, A2_81373)
  if not A1_81372.instance:is_payments_available() then
    return
  end
  if A0_81371:check_the_same_day(A1_81372) then
    return
  end
  local L3_81374 = A1_81372.exec_time or A1_81372:server_time()
  local L4_81375, L5_81376 = A1_81372.model.actions.get, A1_81372.model.actions, "first_donate_bonus"
  L4_81375 = L4_81375(L5_81376, "first_donate_bonus", L3_81374)
  if L4_81375 then
    L5_81376 = L4_81375.active
    if L5_81376 then
      goto lbl_36
    end
  end
  do return end
  ::lbl_36::
  L5_81376 = A1_81372.model
  L5_81376 = L5_81376.actions
  L5_81376 = L5_81376.first_donate_bonus
  if L5_81376:bonus_is_active(L3_81374) then
    return
  end
  local L6_81377 = log.debug, "[first_donate_bonus]"
  local L7_81378 = "[first_donate_bonus]", "checker schedule modal"
  L6_81377(L7_81378, "checker schedule modal")
  local L8_81379 = "checker schedule modal"
  A0_81371.triggered = true
end

L4_81358.process = L5_81359

function L5_81359(A0_81380)
  local L1_81381, L2_81382 = MyGUI.InputManager.getInstancePtr():getTopModalWidget(), MyGUI.InputManager.getInstancePtr()
  if L1_81381 then
    return
  end
  L1_81381 = L2_81356.current_scene
  if L1_81381 then
    L1_81381 = L2_81356.current_scene
    L1_81381 = L1_81381.is_static_scene
    if L1_81381 then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_81381 = L3_81357.instance
  L2_81382 = L1_81381.model
  L2_81382 = L2_81382.actions
  L2_81382 = L2_81382.first_donate_bonus
  if not L2_81382:is_active() then
    return
  end
  L4_81358.baseclass.present(A0_81380)
  log.debug("[first_donate_bonus]", "checker show modal")
  local L3_81383 = L1_81381:server_time()
  local L4_81384 = L1_81381.set_user_profile_data, L1_81381, "first_donate_bonus_view"
  L4_81384(L1_81381, "first_donate_bonus_view", L3_81383)
  L4_81384 = require
  L4_81384 = L4_81384("window.actions.first_donate_bonus")
  local L5_81385 = L4_81384()
  L5_81385:show()
  local L6_81386, L7_81387 = L5_81385.show, L5_81385
end

L4_81358.present = L5_81359
return L4_81358
