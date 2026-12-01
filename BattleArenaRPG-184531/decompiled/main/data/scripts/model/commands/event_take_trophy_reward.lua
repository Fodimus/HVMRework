local L0_131089, L4_131093 = require, "utils.common"
L0_131089 = L0_131089(L4_131093)
L4_131093 = require
L4_131093 = L4_131093("model.commands.base")
local L2_131091 = L0_131089.class, L4_131093
local L2_131091, L3_131092 = L2_131091(L4_131093), L4_131093
L3_131092 = {}
L3_131092.reward_id = {type = "number"}
L3_131092.road = {type = "string"}
L3_131092.is_action = {type = "boolean", optional = true}
L2_131091.arguments_def = L3_131092

function L3_131092(A0_131094, A1_131095)
  local L3_131096 = L2_131091.baseclass._init, A0_131094, "event_take_trophy_reward"
  local L4_131097 = A0_131094, "event_take_trophy_reward", A1_131095
  L3_131096(L4_131097, "event_take_trophy_reward", A1_131095)
  local L5_131098 = "event_take_trophy_reward"
end

L2_131091._init = L3_131092

function L3_131092(A0_131099, A1_131100)
  local L2_131101, L3_131102
  L2_131101 = A0_131099.args
  L2_131101 = L2_131101.reward_id
  L3_131102 = nil
  if A0_131099.args.is_action then
    L3_131102 = A1_131100.ds.actions[A0_131099.args.road]
  else
    L3_131102 = A1_131100.ds[A0_131099.args.road]
  end
  if not L3_131102 or not L3_131102.take_trophy_reward then
    A0_131099.throw("road not exist")
  end
  local L4_131103, L5_131104 = L3_131102.take_trophy_reward, L3_131102, A1_131100
  local L6_131105 = A1_131100, A0_131099
  local L7_131106 = A0_131099, L2_131101
  L4_131103(L5_131104, L6_131105, L7_131106, L2_131101)
  local L8_131107 = L2_131101
end

L2_131091.execute_impl = L3_131092
return L2_131091
