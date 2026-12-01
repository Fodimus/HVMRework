local L0_133024, L6_133030 = require, "utils.common"
L0_133024 = L0_133024(L6_133030)
L6_133030 = require
local L6_133030, L2_133026 = L6_133030("model.commands.base"), "model.commands.base"
L2_133026 = require
local L2_133026, L3_133027 = L2_133026("model.defs"), "model.defs"
L3_133027 = require
L3_133027 = L3_133027("model.action_take_reward_base")
local L4_133028 = L0_133024.class, L6_133030
local L4_133028, L5_133029 = L4_133028(L6_133030), L6_133030
L5_133029 = {}
L5_133029.level = {type = "number"}
L4_133028.arguments_def = L5_133029

function L5_133029(A0_133031, A1_133032)
  local L3_133033 = L4_133028.baseclass._init, A0_133031, "open_depths_chaos_event_savings"
  local L4_133034 = A0_133031, "open_depths_chaos_event_savings", A1_133032
  L3_133033(L4_133034, "open_depths_chaos_event_savings", A1_133032)
  local L5_133035 = "open_depths_chaos_event_savings"
end

L4_133028._init = L5_133029

function L5_133029(A0_133036, A1_133037)
  local L2_133038
  L2_133038 = A1_133037.ds
  L2_133038 = L2_133038.depths_chaos_event
  local L3_133039, L4_133040 = L2_133038.can_take_savings, L2_133038, A1_133037.exec_time
  L3_133039, L4_133040 = L3_133039(L4_133040, A1_133037.exec_time)
  if not L3_133039 then
    local L5_133041 = A0_133036.throw, "cant take depths chaos event savings "
    L5_133041("cant take depths chaos event savings " .. L4_133040)
  end
  L5_133041 = L2_133026.depths_chaos_event_progress
  L5_133041 = L5_133041.by_level
  L5_133041 = L5_133041[A0_133036.args.level]
  if not L5_133041 then
    A0_133036.throw("depths chaos event reward level not found")
  end
  local L8_133044 = L3_133027.take_reward_from_list, L3_133027, A1_133037, A0_133036
  local L9_133045 = L3_133027, A1_133037, A0_133036, L5_133041.rewards
  local L10_133046 = A1_133037, A0_133036, L5_133041.rewards.by_num_sorted, "depths_chaos_event"
  L8_133044(L9_133045, L10_133046, A0_133036, L5_133041.rewards.by_num_sorted, "depths_chaos_event")
  local L11_133047 = A0_133036
  L9_133045 = L2_133038
  L8_133044 = L2_133038.on_take_savings
  L8_133044(L9_133045)
end

L4_133028.execute_impl = L5_133029
return L4_133028
