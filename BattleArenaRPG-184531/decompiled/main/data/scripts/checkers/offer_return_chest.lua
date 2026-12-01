local L0_81722 = require, "checkers.base"
local L0_81722, L1_81723 = L0_81722("checkers.base"), "checkers.base"
L1_81723 = require
local L1_81723, L2_81724 = L1_81723("utils.common"), "utils.common"
L2_81724 = require
local L2_81724, L3_81725 = L2_81724("client.context"), "client.context"
L3_81725 = require
local L3_81725, L4_81726 = L3_81725("model.defs"), "model.defs"
L4_81726 = 86400
local L5_81727 = L1_81723.class, L0_81722
local L5_81727, L6_81728 = L5_81727(L0_81722), L0_81722
L5_81727.name = "offer_return_chest"

function L6_81728(A0_81729, A1_81730, A2_81731)
  L5_81727.baseclass.process(A0_81729, A1_81730, A2_81731)
  local L3_81732 = A1_81730.instance:is_payments_available()
  if not L3_81732 then
    return
  end
  L3_81732 = L3_81725.action_settings
  L3_81732 = L3_81732.return_offer_offline_days
  L3_81732 = L3_81732 * L4_81726
  local L4_81733, L5_81734 = A1_81730.get_user_profile_data, A1_81730, "offer_return"
  L4_81733 = L4_81733(L5_81734, "offer_return")
  L4_81733 = L4_81733 or 0
  L5_81734 = A1_81730.model
  L5_81734 = L5_81734.actions
  L5_81734 = L5_81734.offer_return
  if 0 < L5_81734.apply_at then
    log.info("[checkers] offer_return_chest triggered")
    A0_81729.triggered = true
  else
    local L8_81737, L9_81738 = L5_81734.is_active, L5_81734
    L8_81737 = L8_81737(L9_81738, A1_81730:server_time())
    if L8_81737 then
      L8_81737 = L5_81734.started_at
      if L8_81737 ~= L4_81733 then
        L8_81737 = log
        L8_81737 = L8_81737.info
        L9_81738 = "[checkers] offer_return triggered"
        L8_81737(L9_81738)
        A0_81729.triggered = true
      end
    end
  end
end

L5_81727.process = L6_81728

function L6_81728(A0_81739)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  local L1_81740 = L5_81727.baseclass.present, A0_81739
  L1_81740(A0_81739)
  local L2_81741 = A0_81739
  L1_81740 = L2_81724.instance
  L2_81741 = L1_81740.model
  L2_81741 = L2_81741.actions
  L2_81741 = L2_81741.offer_return
  if L2_81741.apply_at > 0 then
  else
    local L3_81742 = L2_81741.started_at
    if 0 < L2_81741.started_at then
      L3_81742 = require
      L3_81742 = L3_81742("client.actions.action_offer_return")
      L3_81742():on_click()
      local L4_81743, L5_81744 = L1_81740.set_user_profile_data, L1_81740, "offer_return"
      local L6_81745 = "offer_return", L2_81741.started_at
      L4_81743(L5_81744, L6_81745, L2_81741.started_at)
      local L7_81746 = L2_81741.started_at
    end
  end
end

L5_81727.present = L6_81728
return L5_81727
