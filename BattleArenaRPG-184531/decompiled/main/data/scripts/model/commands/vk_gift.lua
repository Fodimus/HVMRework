local L0_140577 = require, "utils.common"
local L0_140577, L1_140578 = L0_140577("utils.common"), "utils.common"
L1_140578 = require
L1_140578 = L1_140578("model.commands.base")
local L2_140579 = L0_140577.class, L1_140578
local L2_140579, L3_140580 = L2_140579(L1_140578), L1_140578
L3_140580 = {}
L2_140579.arguments_def = L3_140580

function L3_140580(A0_140581, A1_140582)
  local L3_140583 = L2_140579.baseclass._init, A0_140581, "vk_gift"
  local L4_140584 = A0_140581, "vk_gift", A1_140582
  L3_140583(L4_140584, "vk_gift", A1_140582)
  local L5_140585 = "vk_gift"
end

L2_140579._init = L3_140580

function L3_140580(A0_140586, A1_140587)
  local L3_140588, L4_140589 = A1_140587.ds.user, A1_140587.ds.user:try_add_vk_reward()
end

L2_140579.execute_impl = L3_140580
return L2_140579
