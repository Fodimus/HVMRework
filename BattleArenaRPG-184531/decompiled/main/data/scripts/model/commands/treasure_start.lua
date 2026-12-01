local L0_139597 = require, "utils.common"
local L0_139597, L1_139598 = L0_139597("utils.common"), "utils.common"
L1_139598 = require
L1_139598 = L1_139598("model.commands.base")
local L2_139599 = L0_139597.class, L1_139598
local L2_139599, L3_139600 = L2_139599(L1_139598), L1_139598
L3_139600 = {}
L2_139599.arguments_def = L3_139600

function L3_139600(A0_139601, A1_139602)
  local L3_139603 = L2_139599.baseclass._init, A0_139601, "treasure_start"
  local L4_139604 = A0_139601, "treasure_start", A1_139602
  L3_139603(L4_139604, "treasure_start", A1_139602)
  local L5_139605 = "treasure_start"
end

L2_139599._init = L3_139600

function L3_139600(A0_139606, A1_139607)
  local L2_139608
  L2_139608 = A1_139607.ds
  L2_139608 = L2_139608.treasure
  if not L2_139608:is_action_active(A1_139607.exec_time) then
    A0_139606.throw("treasure action not active")
  end
  if L2_139608:battle_is_started() then
    A0_139606.throw("treasure is active now")
  end
  local L3_139609 = L2_139608.get_attempts, L2_139608, A1_139607.exec_time
  L3_139609 = L3_139609(L2_139608, A1_139607.exec_time)
  if L3_139609 < 1 then
    A0_139606.throw("need more attempts")
  end
  L2_139608:on_battle_start(A1_139607)
  local L4_139610, L5_139611 = L2_139608.add_attempts, L2_139608, -1
  local L6_139612 = -1, A1_139607.exec_time
  L4_139610(L5_139611, L6_139612, A1_139607.exec_time)
  local L7_139613 = A1_139607.exec_time
end

L2_139599.execute_impl = L3_139600
return L2_139599
