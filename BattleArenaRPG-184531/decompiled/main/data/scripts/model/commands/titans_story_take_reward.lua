local L0_139221, L4_139225 = require, "utils.common"
L0_139221 = L0_139221(L4_139225)
L4_139225 = require
L4_139225 = L4_139225("model.commands.base")
local L2_139223 = L0_139221.class, L4_139225
local L2_139223, L3_139224 = L2_139223(L4_139225), L4_139225
L3_139224 = {}
L3_139224.reward_id = {type = "number"}
L2_139223.arguments_def = L3_139224

function L3_139224(A0_139226, A1_139227)
  local L3_139228 = L2_139223.baseclass._init, A0_139226, "titans_story_take_reward"
  local L4_139229 = A0_139226, "titans_story_take_reward", A1_139227
  L3_139228(L4_139229, "titans_story_take_reward", A1_139227)
  local L5_139230 = "titans_story_take_reward"
end

L2_139223._init = L3_139224

function L3_139224(A0_139231, A1_139232)
  local L2_139233
  L2_139233 = A1_139232.ds
  L2_139233 = L2_139233.actions
  L2_139233 = L2_139233.titans_story
  local L3_139234 = L2_139233.get_info, L2_139233, A1_139232.exec_time
  L3_139234 = L3_139234(L2_139233, A1_139232.exec_time)
  if not L3_139234.active then
    A0_139231.throw("titans story action not active")
  end
  local L4_139235, L5_139236 = L2_139233.take_reward, L2_139233, A1_139232
  local L6_139237 = A1_139232, A0_139231
  local L7_139238 = A0_139231, A0_139231.args
  L4_139235(L5_139236, L6_139237, L7_139238, A0_139231.args.reward_id)
  local L8_139239 = A0_139231.args.reward_id
end

L2_139223.execute_impl = L3_139224
return L2_139223
