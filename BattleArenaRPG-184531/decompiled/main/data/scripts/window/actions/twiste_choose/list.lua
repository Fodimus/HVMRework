local L0_223450 = require, "utils.common"
local L0_223450, L1_223451 = L0_223450("utils.common"), "utils.common"
L1_223451 = require
L1_223451 = L1_223451("window.actions.vip_cache.list")
local L2_223452 = L0_223450.class, L1_223451
local L2_223452, L3_223453 = L2_223452(L1_223451), L1_223451
L2_223452.parent_visible = true

function L3_223453(A0_223454, A1_223455)
  local L3_223456 = L2_223452.baseclass._init, A0_223454, A1_223455
  L3_223456(A0_223454, A1_223455)
  local L4_223457 = A0_223454
  A0_223454.action_name = "twiste_choose"
end

L2_223452._init = L3_223453
return L2_223452
