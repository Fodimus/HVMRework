local L0_139581 = require, "utils.common"
local L0_139581, L1_139582 = L0_139581("utils.common"), "utils.common"
L1_139582 = require
L1_139582 = L1_139582("model.commands.base")
local L2_139583 = L0_139581.class, L1_139582
local L2_139583, L3_139584 = L2_139583(L1_139582), L1_139582
L3_139584 = {}
L2_139583.arguments_def = L3_139584

function L3_139584(A0_139585, A1_139586)
  local L3_139587 = L2_139583.baseclass._init, A0_139585, "treasure_level_proceed"
  local L4_139588 = A0_139585, "treasure_level_proceed", A1_139586
  L3_139587(L4_139588, "treasure_level_proceed", A1_139586)
  local L5_139589 = "treasure_level_proceed"
end

L2_139583._init = L3_139584

function L3_139584(A0_139590, A1_139591)
  local L2_139592
  L2_139592 = A1_139591.ds
  L2_139592 = L2_139592.treasure
  if not L2_139592:is_action_active(A1_139591.exec_time) then
    A0_139590.throw("treasure action not active")
  end
  local L3_139593, L4_139594 = L2_139592.on_level_proceed, L2_139592, A1_139591
  local L5_139595 = A1_139591, A0_139590
  L3_139593(L4_139594, L5_139595, A0_139590)
  local L6_139596 = A0_139590
end

L2_139583.execute_impl = L3_139584
return L2_139583
