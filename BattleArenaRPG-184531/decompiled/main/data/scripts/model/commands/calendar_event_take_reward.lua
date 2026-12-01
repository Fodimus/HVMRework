local L0_128641, L4_128645 = require, "utils.common"
L0_128641 = L0_128641(L4_128645)
L4_128645 = require
L4_128645 = L4_128645("model.commands.base")
local L2_128643 = L0_128641.class, L4_128645
local L2_128643, L3_128644 = L2_128643(L4_128645), L4_128645
L3_128644 = {}
L3_128644.reward_id = {type = "number"}
L2_128643.arguments_def = L3_128644

function L3_128644(A0_128646, A1_128647)
  local L3_128648 = L2_128643.baseclass._init, A0_128646, "calendar_event_take_reward"
  local L4_128649 = A0_128646, "calendar_event_take_reward", A1_128647
  L3_128648(L4_128649, "calendar_event_take_reward", A1_128647)
  local L5_128650 = "calendar_event_take_reward"
end

L2_128643._init = L3_128644

function L3_128644(A0_128651, A1_128652)
  local L2_128653
  L2_128653 = A1_128652.ds
  L2_128653 = L2_128653.actions
  L2_128653 = L2_128653.calendar_event
  local L3_128654 = L2_128653.get_info, L2_128653, A1_128652.exec_time
  L3_128654 = L3_128654(L2_128653, A1_128652.exec_time)
  if not L3_128654.active then
    A0_128651.throw("calendar_event action not active")
  end
  local L4_128655, L5_128656 = L2_128653.take_reward, L2_128653, A1_128652
  local L6_128657 = A1_128652, A0_128651
  local L7_128658 = A0_128651, A0_128651.args
  L4_128655(L5_128656, L6_128657, L7_128658, A0_128651.args.reward_id)
  local L8_128659 = A0_128651.args.reward_id
end

L2_128643.execute_impl = L3_128644
return L2_128643
