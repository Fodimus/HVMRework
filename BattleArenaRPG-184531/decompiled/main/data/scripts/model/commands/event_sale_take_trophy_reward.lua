local L0_131070, L4_131074 = require, "utils.common"
L0_131070 = L0_131070(L4_131074)
L4_131074 = require
L4_131074 = L4_131074("model.commands.base")
local L2_131072 = L0_131070.class, L4_131074
local L2_131072, L3_131073 = L2_131072(L4_131074), L4_131074
L3_131073 = {}
L3_131073.reward_id = {type = "number"}
L2_131072.arguments_def = L3_131073

function L3_131073(A0_131075, A1_131076)
  local L3_131077 = L2_131072.baseclass._init, A0_131075, "event_sale_take_trophy_reward"
  local L4_131078 = A0_131075, "event_sale_take_trophy_reward", A1_131076
  L3_131077(L4_131078, "event_sale_take_trophy_reward", A1_131076)
  local L5_131079 = "event_sale_take_trophy_reward"
end

L2_131072._init = L3_131073

function L3_131073(A0_131080, A1_131081)
  local L2_131082, L3_131083
  L2_131082 = A0_131080.args
  L2_131082 = L2_131082.reward_id
  L3_131083 = A1_131081.ds
  L3_131083 = L3_131083.actions
  L3_131083 = L3_131083.event_sale
  local L4_131084, L5_131085 = L3_131083.take_trophy_reward, L3_131083, A1_131081
  local L6_131086 = A1_131081, A0_131080
  local L7_131087 = A0_131080, L2_131082
  L4_131084(L5_131085, L6_131086, L7_131087, L2_131082)
  local L8_131088 = L2_131082
end

L2_131072.execute_impl = L3_131073
return L2_131072
