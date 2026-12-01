local L0_81853 = require, "checkers.base"
local L0_81853, L1_81854 = L0_81853("checkers.base"), "checkers.base"
L1_81854 = require
local L1_81854, L2_81855 = L1_81854("utils.common"), "utils.common"
L2_81855 = require
local L2_81855, L3_81856 = L2_81855("model.defs"), "model.defs"
L3_81856 = require
local L3_81856, L4_81857 = L3_81856("ui.scene_manager"), "ui.scene_manager"
L4_81857 = require
local L4_81857, L5_81858 = L4_81857("model.constants"), "model.constants"
L5_81858 = require
L5_81858 = L5_81858("client.iap")
local L6_81859 = L1_81854.class, L0_81853
local L6_81859, L7_81860 = L6_81859(L0_81853), L0_81853
L6_81859.name = "return_reward"

function L7_81860(A0_81861)
  L6_81859.baseclass._init(A0_81861)
  local L2_81862 = L6_81859.baseclass._init
end

L6_81859._init = L7_81860

function L7_81860(A0_81863, A1_81864, A2_81865)
  L6_81859.baseclass.process(A0_81863, A1_81864, A2_81865)
  local L3_81866 = A0_81863.has_event, A0_81863, A2_81865
  L3_81866 = L3_81866(A0_81863, A2_81865, "action_accepted")
  if L3_81866 and L3_81866.action == A0_81863.name then
    A0_81863.triggered = "start"
    A0_81863._checked = true
    return
  end
  if A0_81863._checked then
    return
  end
  local L4_81867, L5_81868 = A1_81864:server_time(), A1_81864
  L5_81868 = A1_81864.model
  L5_81868 = L5_81868.actions
  L5_81868 = L5_81868.return_reward
  A0_81863._checked = true
  if L5_81868:is_active(L4_81867) and not L5_81868:is_completed(L4_81867) then
    A0_81863.triggered = "active"
    return
  end
  if not L5_81868:can_start(L4_81867) then
    return
  end
  local L6_81869 = log.debug, "[return_reward]"
  local L7_81870 = "[return_reward]", "checker schedule modal"
  L6_81869(L7_81870, "checker schedule modal")
  local L8_81871 = "checker schedule modal"
  A0_81863.triggered = "start"
end

L6_81859.process = L7_81860

function L7_81860(A0_81872)
  local L1_81873
  A0_81872.triggered = "active"
end

L6_81859.force_start = L7_81860

function L7_81860(A0_81874)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L3_81856.current_scene or L3_81856.current_scene.name ~= "MainScene" then
    return
  end
  log.debug("[return_reward]", "checker show modal")
  if A0_81874.triggered == "start" then
    if require("window.actions.return_reward_bonus")().accepted then
      A0_81874.triggered = "active"
    end
  end
  if A0_81874.triggered == "active" then
    if not L5_81858:is_localized_price_loaded(L2_81855.donate.by_type[L4_81857.donate_type.return_reward]) then
      return
    end
    local L3_81877, L4_81878 = require("window.actions.return_reward"), require("window.actions.return_reward")(), require("window.actions.return_reward")():show()
  end
  L3_81877 = L6_81859.baseclass
  L3_81877 = L3_81877.present
  L4_81878 = A0_81874
  L3_81877(L4_81878)
end

L6_81859.present = L7_81860
return L6_81859
