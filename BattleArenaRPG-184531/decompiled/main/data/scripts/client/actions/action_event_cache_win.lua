local L0_83491, L2_83493 = require, "utils.common"
L0_83491 = L0_83491(L2_83493)
L2_83493 = L0_83491.class
local L3_83494 = require("client.actions.action_event_cache")
L2_83493 = L2_83493(L3_83494, require("client.actions.action_event_cache"))

function L3_83494(A0_83495)
  local L2_83496 = L1_83492.baseclass._init, A0_83495, "event_cache_win"
  L2_83496(A0_83495, "event_cache_win")
  local L3_83497 = A0_83495
end

L2_83493._init = L3_83494
return L2_83493
