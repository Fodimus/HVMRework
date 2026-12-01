local L0_140540, L4_140544 = require, "utils.common"
L0_140540 = L0_140540(L4_140544)
L4_140544 = require
L4_140544 = L4_140544("model.commands.base")
local L2_140542 = L0_140540.class, L4_140544
local L2_140542, L3_140543 = L2_140542(L4_140544), L4_140544
L3_140543 = {}
L3_140543.reward_id = {type = "number"}
L2_140542.arguments_def = L3_140543

function L3_140543(A0_140545, A1_140546)
  local L3_140547 = L2_140542.baseclass._init, A0_140545, "vip_tree_buy_reward"
  local L4_140548 = A0_140545, "vip_tree_buy_reward", A1_140546
  L3_140547(L4_140548, "vip_tree_buy_reward", A1_140546)
  local L5_140549 = "vip_tree_buy_reward"
end

L2_140542._init = L3_140543

function L3_140543(A0_140550, A1_140551)
  local L2_140552
  L2_140552 = A1_140551.ds
  L2_140552 = L2_140552.actions
  L2_140552 = L2_140552.vip_tree
  local L3_140553 = L2_140552.get_info, L2_140552, A1_140551.exec_time
  L3_140553 = L3_140553(L2_140552, A1_140551.exec_time)
  if not L3_140553.active then
    A0_140550.throw("vip_tree action not active")
  end
  local L4_140554, L5_140555 = L2_140552.buy_reward, L2_140552, A1_140551
  local L6_140556 = A1_140551, A0_140550
  local L7_140557 = A0_140550, A0_140550.args
  L4_140554(L5_140555, L6_140556, L7_140557, A0_140550.args.reward_id)
  local L8_140558 = A0_140550.args.reward_id
end

L2_140542.execute_impl = L3_140543
return L2_140542
