local L0_128494, L4_128498 = require, "utils.common"
L0_128494 = L0_128494(L4_128498)
L4_128498 = require
L4_128498 = L4_128498("model.commands.base")
local L2_128496 = L0_128494.class, L4_128498
local L2_128496, L3_128497 = L2_128496(L4_128498), L4_128498
L3_128497 = {}
L3_128497.uid = {type = "string"}
L2_128496.arguments_def = L3_128497

function L3_128497(A0_128499, A1_128500)
  local L3_128501 = L2_128496.baseclass._init, A0_128499, "block_user"
  local L4_128502 = A0_128499, "block_user", A1_128500
  L3_128501(L4_128502, "block_user", A1_128500)
  local L5_128503 = "block_user"
end

L2_128496._init = L3_128497

function L3_128497(A0_128504, A1_128505)
  local L3_128506 = A1_128505.ds.chat.block_user, A1_128505.ds.chat, A0_128504.args
  local L4_128507 = A1_128505.ds.chat, A0_128504.args.uid, A1_128505.exec_time
  L3_128506(L4_128507, A0_128504.args.uid, A1_128505.exec_time)
  local L5_128508 = A0_128504.args.uid
end

L2_128496.execute_impl = L3_128497
return L2_128496
