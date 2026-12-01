local L0_81510 = require, "checkers.base"
local L0_81510, L1_81511 = L0_81510("checkers.base"), "checkers.base"
L1_81511 = require
L1_81511 = L1_81511("utils.common")
local L2_81512 = L1_81511.class, L0_81510
local L2_81512, L3_81513 = L2_81512(L0_81510), L0_81510
L2_81512.name = "military_missions_complete"

function L3_81513(A0_81514)
  L2_81512.baseclass._init(A0_81514)
  local L2_81515 = L2_81512.baseclass._init
end

L2_81512._init = L3_81513

function L3_81513(A0_81516, A1_81517, A2_81518)
  L2_81512.baseclass.process(A0_81516, A1_81517, A2_81518)
  local L3_81519, L4_81520 = A1_81517:server_time(), A1_81517
  L4_81520 = A1_81517.model
  L4_81520 = L4_81520.actions
  L4_81520 = L4_81520.military_missions
  local L5_81521, L6_81522 = L4_81520.get_info, L4_81520, L3_81519
  local L5_81521, L7_81523 = L5_81521(L6_81522, L3_81519), L3_81519
  L6_81522 = L5_81521.need_collect_rewards
  if L6_81522 then
    A0_81516.triggered = true
  end
end

L2_81512.process = L3_81513

function L3_81513(A0_81524)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  local L1_81525 = L2_81512.baseclass.present, A0_81524
  L1_81525(A0_81524)
  L1_81525 = require
  L1_81525 = L1_81525("window.actions.military_missions.end_modal")
  L1_81525():show()
  local L2_81526, L3_81527 = L1_81525().show, L1_81525()
end

L2_81512.present = L3_81513
return L2_81512
