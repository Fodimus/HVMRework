local L0_139504, L4_139508 = require, "utils.common"
L0_139504 = L0_139504(L4_139508)
L4_139508 = require
L4_139508 = L4_139508("model.commands.base")
local L2_139506 = L0_139504.class, L4_139508
local L2_139506, L3_139507 = L2_139506(L4_139508), L4_139508
L3_139507 = {}
L3_139507.reward_id = {type = "number"}
L2_139506.arguments_def = L3_139507

function L3_139507(A0_139509, A1_139510)
  local L3_139511 = L2_139506.baseclass._init, A0_139509, "tournament_take_trophy_reward"
  local L4_139512 = A0_139509, "tournament_take_trophy_reward", A1_139510
  L3_139511(L4_139512, "tournament_take_trophy_reward", A1_139510)
  local L5_139513 = "tournament_take_trophy_reward"
end

L2_139506._init = L3_139507

function L3_139507(A0_139514, A1_139515)
  local L2_139516, L3_139517
  L2_139516 = A0_139514.args
  L2_139516 = L2_139516.reward_id
  L3_139517 = A1_139515.ds
  L3_139517 = L3_139517.tournament_road
  local L4_139518, L5_139519 = L3_139517.take_trophy_reward, L3_139517, A1_139515
  local L6_139520 = A1_139515, A0_139514
  local L7_139521 = A0_139514, L2_139516
  L4_139518(L5_139519, L6_139520, L7_139521, L2_139516)
  local L8_139522 = L2_139516
end

L2_139506.execute_impl = L3_139507
return L2_139506
