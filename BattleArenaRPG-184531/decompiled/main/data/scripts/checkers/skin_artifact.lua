local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.actions.special_actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = L1_1.class
L8_1 = L0_1
L7_1 = L7_1(L8_1)
L7_1.name = "skin_artifact"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.is_payments_available
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "skin_artifact"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.active
  if not L5_2 then
    return
  end
  L6_2 = A1_2
  L5_2 = A1_2.get_user_profile_data
  L7_2 = "skin_artifact_anonce_view"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L4_2.start_at
  if L5_2 == L6_2 then
    return
  end
  L6_2 = L4_2.start_at
  A0_2.action_start_at = L6_2
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = "[skin_artifact]"
  L8_2 = "checker schedule modal"
  L6_2(L7_2, L8_2)
  A0_2.triggered = true
end

L7_1.process = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = L5_1
  L2_2 = L1_2
  L1_2 = L1_2.is_localized_price_loaded
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_type
  L4_2 = L6_1.donate_type
  L4_2 = L4_2.skin_artifact
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[skin_artifact]"
  L3_2 = "checker show modal"
  L1_2(L2_2, L3_2)
  L1_2 = L3_1.skin_artifact
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L2_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.set_user_profile_data
    L5_2 = "skin_artifact_anonce_view"
    L6_2 = A0_2.action_start_at
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = require
    L4_2 = "window.actions.skins_artifact_action"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L4_2 = L4_2()
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[skin_artifact] [checker] skin_artifact is not active at time ="
    L4_2 = os
    L4_2 = L4_2.time
    L4_2, L5_2, L6_2 = L4_2()
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L7_1.present = L8_1
return L7_1
