local L0_81047 = require, "checkers.base"
local L0_81047, L1_81048 = L0_81047("checkers.base"), "checkers.base"
L1_81048 = require
local L1_81048, L2_81049 = L1_81048("utils.common"), "utils.common"
L2_81049 = require
local L2_81049, L3_81050 = L2_81049("platform.social"), "platform.social"
L3_81050 = require
L3_81050 = L3_81050("model.commands")
local L4_81051 = L1_81048.class, L0_81047
local L4_81051, L5_81052 = L4_81051(L0_81047), L0_81047
L4_81051.name = "ag_gift"

function L5_81052(A0_81053)
  L4_81051.baseclass._init(A0_81053)
  local L2_81054 = L4_81051.baseclass._init
end

L4_81051._init = L5_81052

function L5_81052(A0_81055, A1_81056, A2_81057)
  L4_81051.baseclass.process(A0_81055, A1_81056, A2_81057)
  local L3_81058, L4_81059 = A1_81056:get_platform(), A1_81056
  if L3_81058 ~= "ag" then
    return
  end
  L4_81059 = false
  if L2_81049.is_full_auth then
    L4_81059 = L2_81049.is_full_auth()
  end
  if not L4_81059 then
    return
  end
  if A1_81056.model.user.stats.ag_reward == 1 then
    return
  end
  local L5_81060, L6_81061 = A1_81056.tutorial.is_line_complete, A1_81056.tutorial, "intro"
  local L5_81060, L7_81062 = L5_81060(L6_81061, "intro"), "intro"
  if not L5_81060 then
    return
  end
  A0_81055.triggered = true
end

L4_81051.process = L5_81052

function L5_81052(A0_81063)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  L4_81051.baseclass.present(A0_81063)
  local L1_81064 = log.debug, "[ag_gift]"
  L1_81064("[ag_gift]", "checker present")
  L1_81064 = require
  local L1_81064, L2_81065 = L1_81064("client.context"), "client.context"
  L2_81065 = L3_81050.ag_gift
  L2_81065 = L2_81065({})
  if L1_81064.instance:execute(L2_81065) then
    local L3_81066 = log.debug, "[ag_gift]"
    local L4_81067 = "[ag_gift]", "exec successfull"
    L3_81066(L4_81067, "exec successfull")
    local L5_81068 = "exec successfull"
  end
end

L4_81051.present = L5_81052
return L4_81051
