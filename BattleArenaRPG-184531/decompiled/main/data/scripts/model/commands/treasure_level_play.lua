local L0_139566 = require, "utils.common"
local L0_139566, L1_139567 = L0_139566("utils.common"), "utils.common"
L1_139567 = require
L1_139567 = L1_139567("model.commands.base")
local L2_139568 = L0_139566.class, L1_139567
local L2_139568, L3_139569 = L2_139568(L1_139567), L1_139567
L3_139569 = {}
L2_139568.arguments_def = L3_139569

function L3_139569(A0_139570, A1_139571)
  local L3_139572 = L2_139568.baseclass._init, A0_139570, "treasure_level_play"
  local L4_139573 = A0_139570, "treasure_level_play", A1_139571
  L3_139572(L4_139573, "treasure_level_play", A1_139571)
  local L5_139574 = "treasure_level_play"
end

L2_139568._init = L3_139569

function L3_139569(A0_139575, A1_139576)
  local L2_139577
  L2_139577 = A1_139576.ds
  L2_139577 = L2_139577.treasure
  if not L2_139577:is_action_active(A1_139576.exec_time) then
    A0_139575.throw("treasure action not active")
  end
  if not L2_139577:battle_is_started() then
    A0_139575.throw("treasure not started")
  end
  local L3_139578, L4_139579 = L2_139577.on_level_play, L2_139577, A0_139575
  L3_139578(L4_139579, A0_139575)
  local L5_139580 = A0_139575
end

L2_139568.execute_impl = L3_139569
return L2_139568
