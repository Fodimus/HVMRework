local L0_81829 = require, "checkers.base"
local L0_81829, L1_81830 = L0_81829("checkers.base"), "checkers.base"
L1_81830 = require
local L1_81830, L2_81831 = L1_81830("utils.common"), "utils.common"
L2_81831 = require
L2_81831 = L2_81831("client.context")
local L3_81832 = L1_81830.class, L0_81829
local L3_81832, L4_81833 = L3_81832(L0_81829), L0_81829
L3_81832.name = "return_bonus"

function L4_81833(A0_81834)
  L3_81832.baseclass._init(A0_81834)
  local L2_81835 = L3_81832.baseclass._init
end

L3_81832._init = L4_81833

function L4_81833(A0_81836, A1_81837, A2_81838)
  L3_81832.baseclass.process(A0_81836, A1_81837, A2_81838)
  local L3_81839 = A1_81837:server_time()
  local L4_81840 = A1_81837.model.actions.get, A1_81837.model.actions, "return_bonus"
  L4_81840 = L4_81840(A1_81837.model.actions, "return_bonus", L3_81839)
  if not L4_81840 then
    return
  end
  if not L4_81840.active then
    return
  end
  local L5_81841 = A1_81837.get_user_profile_data, A1_81837, "return_bonus_anonce_view"
  L5_81841 = L5_81841(A1_81837, "return_bonus_anonce_view")
  L5_81841 = L5_81841 or 0
  if L5_81841 == L4_81840.start_at then
    return
  end
  A0_81836.action_start_at = L4_81840.start_at
  local L6_81842 = log.debug, "[return_bonus]"
  local L7_81843 = "[return_bonus]", "checker schedule modal"
  L6_81842(L7_81843, "checker schedule modal")
  local L8_81844 = "checker schedule modal"
  A0_81836.triggered = true
end

L3_81832.process = L4_81833

function L4_81833(A0_81845)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  local L1_81846 = L3_81832.baseclass.present, A0_81845
  L1_81846(A0_81845)
  local L2_81847 = A0_81845
  L1_81846 = L2_81831.instance
  L2_81847 = L1_81846.model
  L2_81847 = L2_81847.actions
  L2_81847 = L2_81847.offer_return
  if L2_81847:is_active(L1_81846:server_time()) then
    log.debug("[return_bonus]", "skip show modal")
    return
  end
  local L3_81848 = log.debug, "[return_bonus]"
  L3_81848("[return_bonus]", "checker show modal")
  L3_81848 = require
  L3_81848 = L3_81848("window.quests.quests_modal")
  L3_81848():show()
  local L4_81849, L5_81850 = L1_81846.set_user_profile_data, L1_81846, "return_bonus_anonce_view"
  local L6_81851 = "return_bonus_anonce_view", A0_81845.action_start_at
  L4_81849(L5_81850, L6_81851, A0_81845.action_start_at)
  local L7_81852 = A0_81845.action_start_at
end

L3_81832.present = L4_81833
return L3_81832
