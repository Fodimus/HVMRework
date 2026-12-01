local L0_132866, L4_132870 = require, "utils.common"
L0_132866 = L0_132866(L4_132870)
L4_132870 = require
L4_132870 = L4_132870("model.commands.base")
local L2_132868 = L0_132866.class, L4_132870
local L2_132868, L3_132869 = L2_132868(L4_132870), L4_132870
L3_132869 = {}
L3_132869.reward_id = {type = "number"}
L2_132868.arguments_def = L3_132869

function L3_132869(A0_132871, A1_132872)
  local L3_132873 = L2_132868.baseclass._init, A0_132871, "offer_return_set_reward_idx"
  local L4_132874 = A0_132871, "offer_return_set_reward_idx", A1_132872
  L3_132873(L4_132874, "offer_return_set_reward_idx", A1_132872)
  local L5_132875 = "offer_return_set_reward_idx"
end

L2_132868._init = L3_132869

function L3_132869(A0_132876, A1_132877)
  local L2_132878
  L2_132878 = A1_132877.ds
  L2_132878 = L2_132878.actions
  L2_132878 = L2_132878.offer_return
  local L3_132879 = L2_132878.get_info, L2_132878, A1_132877.exec_time
  L3_132879 = L3_132879(L2_132878, A1_132877.exec_time)
  if not L3_132879.active then
    A0_132876.throw("offer_return not active")
  end
  local L4_132880, L5_132881 = L2_132878.set_reward_idx, L2_132878, A0_132876.args
  L4_132880(L5_132881, A0_132876.args.reward_id)
  local L6_132882 = A0_132876.args.reward_id
end

L2_132868.execute_impl = L3_132869
return L2_132868
