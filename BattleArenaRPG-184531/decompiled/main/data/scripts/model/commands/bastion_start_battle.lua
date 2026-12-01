local L0_128426, L5_128431 = require, "utils.common"
L0_128426 = L0_128426(L5_128431)
L5_128431 = require
local L5_128431, L2_128428 = L5_128431("model.commands.base"), "model.commands.base"
L2_128428 = require
L2_128428 = L2_128428("model.defs")
local L3_128429 = L0_128426.class, L5_128431
local L3_128429, L4_128430 = L3_128429(L5_128431), L5_128431
L4_128430 = {}
L4_128430.opponent_uid = {type = "string"}
L4_128430.phase_num = {type = "number"}
L4_128430.bastion_id = {type = "number"}
L3_128429.arguments_def = L4_128430

function L4_128430(A0_128432, A1_128433)
  local L3_128434 = L3_128429.baseclass._init, A0_128432, "bastion_start_battle"
  local L4_128435 = A0_128432, "bastion_start_battle", A1_128433
  L3_128434(L4_128435, "bastion_start_battle", A1_128433)
  local L5_128436 = "bastion_start_battle"
end

L3_128429._init = L4_128430

function L4_128430(A0_128437, A1_128438)
  local L2_128439 = A1_128438.ds.bastion:get_id()
  if L2_128439 and L2_128439 == A0_128437.args.bastion_id then
    local L3_128440, L4_128441 = A1_128438.ds.bastion.start_battle, A1_128438.ds.bastion, A0_128437.args
    local L5_128442 = A0_128437.args, A1_128438
    L3_128440(L4_128441, L5_128442, A1_128438)
    local L6_128443 = A1_128438
  end
end

L3_128429.execute_impl = L4_128430
return L3_128429
