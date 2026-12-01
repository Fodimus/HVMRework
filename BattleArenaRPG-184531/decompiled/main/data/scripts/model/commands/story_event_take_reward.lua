local L0_138221, L4_138225 = require, "utils.common"
L0_138221 = L0_138221(L4_138225)
L4_138225 = require
L4_138225 = L4_138225("model.commands.base")
local L2_138223 = L0_138221.class, L4_138225
local L2_138223, L3_138224 = L2_138223(L4_138225), L4_138225
L3_138224 = {}
L3_138224.reward_id = {type = "number"}
L2_138223.arguments_def = L3_138224

function L3_138224(A0_138226, A1_138227)
  local L3_138228 = L2_138223.baseclass._init, A0_138226, "story_event_take_reward"
  local L4_138229 = A0_138226, "story_event_take_reward", A1_138227
  L3_138228(L4_138229, "story_event_take_reward", A1_138227)
  local L5_138230 = "story_event_take_reward"
end

L2_138223._init = L3_138224

function L3_138224(A0_138231, A1_138232)
  local L2_138233
  L2_138233 = A1_138232.ds
  L2_138233 = L2_138233.actions
  L2_138233 = L2_138233.story_event
  local L3_138234 = L2_138233.get_info, L2_138233, A1_138232.exec_time
  L3_138234 = L3_138234(L2_138233, A1_138232.exec_time)
  if not L3_138234.active then
    A0_138231.throw("story event action not active")
  end
  local L4_138235, L5_138236 = L2_138233.take_reward, L2_138233, A1_138232
  local L6_138237 = A1_138232, A0_138231
  local L7_138238 = A0_138231, A0_138231.args
  L4_138235(L5_138236, L6_138237, L7_138238, A0_138231.args.reward_id)
  local L8_138239 = A0_138231.args.reward_id
end

L2_138223.execute_impl = L3_138224
return L2_138223
