local L0_205265 = require, "utils.common"
local L0_205265, L1_205266 = L0_205265("utils.common"), "utils.common"
L1_205266 = require
L1_205266 = L1_205266("window.actions.vip_cache.list")
local L2_205267 = L0_205265.class, L1_205266
local L2_205267, L3_205268 = L2_205267(L1_205266), L1_205266
L2_205267.parent_visible = true

function L3_205268(A0_205269, A1_205270, A2_205271)
  local L3_205272 = L2_205267.baseclass._init, A0_205269
  local L4_205273 = A0_205269, A1_205270
  L3_205272(L4_205273, A1_205270)
  local L5_205274 = A1_205270
  L3_205272 = A2_205271 or "event_cache"
  A0_205269.action_name = L3_205272
end

L2_205267._init = L3_205268

function L3_205268(A0_205275)
  do return require("window.actions.event_cache.rewards_list_item") end
  local L2_205276 = require
end

L2_205267.get_rewards_list_class = L3_205268
return L2_205267
