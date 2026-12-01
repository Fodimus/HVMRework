local L0_81807 = require, "checkers.base"
local L0_81807, L1_81808 = L0_81807("checkers.base"), "checkers.base"
L1_81808 = require
local L1_81808, L2_81809 = L1_81808("utils.common"), "utils.common"
L2_81809 = require
local L2_81809, L3_81810 = L2_81809("client.context"), "client.context"
L3_81810 = require
L3_81810 = L3_81810("ui.scene_manager")
local L4_81811 = L1_81808.class, L0_81807
local L4_81811, L5_81812 = L4_81811(L0_81807), L0_81807
L4_81811.name = "quantum_converter_start"

function L5_81812(A0_81813)
  L4_81811.baseclass._init(A0_81813)
  local L2_81814 = L4_81811.baseclass._init
end

L4_81811._init = L5_81812

function L5_81812(A0_81815, A1_81816, A2_81817)
  local L3_81818 = L4_81811.baseclass.process, A0_81815
  L3_81818(A0_81815, A1_81816, A2_81817)
  L3_81818 = A1_81816.model
  L3_81818 = L3_81818.actions
  L3_81818 = L3_81818.quantum_converter
  L3_81818 = L3_81818.get_info
  L3_81818 = L3_81818(L3_81818, A1_81816:server_time())
  if not L3_81818.active then
    return
  end
  if A0_81815.last_show and A0_81815.last_show == L3_81818.start_at then
    return
  end
  local L6_81821, L7_81822 = A1_81816.model.actions.quantum_converter.need_give_stone, A1_81816.model.actions.quantum_converter
  L6_81821 = L6_81821(L7_81822, A1_81816:server_time())
  if L6_81821 then
    L6_81821 = log
    L6_81821 = L6_81821.info
    L7_81822 = "[checkers] quantum_converter_start triggered"
    L6_81821(L7_81822)
    repeat
      L6_81821 = L3_81818.start_at
      A0_81815.last_show = L6_81821
      A0_81815.triggered = true
      do break end -- pseudo-goto
      A0_81815.triggered = false
    until true
  end
end

L4_81811.process = L5_81812

function L5_81812(A0_81823)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L3_81810.current_scene or L3_81810.current_scene.name ~= "MainScene" then
    log.info("[checkers] quantum_converter_start skipped due to active custom_gdpr_window")
    return
  end
  local L1_81824 = L4_81811.baseclass.present, A0_81823
  L1_81824(A0_81823)
  local L2_81825 = A0_81823
  L1_81824 = L2_81809.instance
  L2_81825 = L1_81824.model
  L2_81825 = L2_81825.actions
  L2_81825 = L2_81825.quantum_converter
  L2_81825 = L2_81825.get_info
  L2_81825 = L2_81825(L2_81825, L1_81824:server_time())
  if not L2_81825.active then
    log.info("[checkers] quantum_converter is not active at time =", os.time())
    return
  end
  log.info("[checkers] quantum_converter_start present")
  local L3_81826 = require("window.actions.quantum_converter.quantum_converter_start")()
  L3_81826:show()
  local L4_81827, L5_81828 = L3_81826.show, L3_81826
end

L4_81811.present = L5_81812
return L4_81811
