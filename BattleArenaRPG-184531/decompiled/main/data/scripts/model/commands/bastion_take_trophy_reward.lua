local L0_128475, L4_128479 = require, "utils.common"
L0_128475 = L0_128475(L4_128479)
L4_128479 = require
L4_128479 = L4_128479("model.commands.base")
local L2_128477 = L0_128475.class, L4_128479
local L2_128477, L3_128478 = L2_128477(L4_128479), L4_128479
L3_128478 = {}
L3_128478.reward_id = {type = "number"}
L2_128477.arguments_def = L3_128478

function L3_128478(A0_128480, A1_128481)
  local L3_128482 = L2_128477.baseclass._init, A0_128480, "bastion_take_trophy_reward"
  local L4_128483 = A0_128480, "bastion_take_trophy_reward", A1_128481
  L3_128482(L4_128483, "bastion_take_trophy_reward", A1_128481)
  local L5_128484 = "bastion_take_trophy_reward"
end

L2_128477._init = L3_128478

function L3_128478(A0_128485, A1_128486)
  local L2_128487, L3_128488
  L2_128487 = A0_128485.args
  L2_128487 = L2_128487.reward_id
  L3_128488 = A1_128486.ds
  L3_128488 = L3_128488.bastion_road
  local L4_128489, L5_128490 = L3_128488.take_trophy_reward, L3_128488, A1_128486
  local L6_128491 = A1_128486, A0_128485
  local L7_128492 = A0_128485, L2_128487
  L4_128489(L5_128490, L6_128491, L7_128492, L2_128487)
  local L8_128493 = L2_128487
end

L2_128477.execute_impl = L3_128478
return L2_128477
