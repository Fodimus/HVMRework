local L0_82509 = require, "checkers.base"
local L0_82509, L1_82510 = L0_82509("checkers.base"), "checkers.base"
L1_82510 = require
local L1_82510, L2_82511 = L1_82510("utils.common"), "utils.common"
L2_82511 = require
L2_82511 = L2_82511("model.commands")
local L3_82512 = L1_82510.class, L0_82509
local L3_82512, L4_82513 = L3_82512(L0_82509), L0_82509
L3_82512.name = "vk_gift"

function L4_82513(A0_82514)
  L3_82512.baseclass._init(A0_82514)
  local L2_82515 = L3_82512.baseclass._init
end

L3_82512._init = L4_82513

function L4_82513(A0_82516, A1_82517, A2_82518)
  L3_82512.baseclass.process(A0_82516, A1_82517, A2_82518)
  local L3_82519 = A1_82517:get_platform()
  if not A1_82517.model.user:vk_reward_avail(L3_82519) then
    return
  end
  local L4_82520, L5_82521 = A1_82517.tutorial.is_line_complete, A1_82517.tutorial, "intro"
  local L4_82520, L6_82522 = L4_82520(L5_82521, "intro"), "intro"
  if not L4_82520 then
    return
  end
  A0_82516.triggered = true
end

L3_82512.process = L4_82513

function L4_82513(A0_82523)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  L3_82512.baseclass.present(A0_82523)
  local L1_82524 = log.debug, "[vk_gift]"
  L1_82524("[vk_gift]", "checker present")
  L1_82524 = require
  local L1_82524, L2_82525 = L1_82524("client.context"), "client.context"
  L2_82525 = L2_82511.vk_gift
  L2_82525 = L2_82525({})
  if L1_82524.instance:execute(L2_82525) then
    local L3_82526 = log.debug, "[vk_gift]"
    local L4_82527 = "[vk_gift]", "exec successfull"
    L3_82526(L4_82527, "exec successfull")
    local L5_82528 = "exec successfull"
  end
end

L3_82512.present = L4_82513
return L3_82512
