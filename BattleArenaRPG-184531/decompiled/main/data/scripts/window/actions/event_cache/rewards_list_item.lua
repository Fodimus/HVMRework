local L0_205380 = require, "utils.common"
local L0_205380, L1_205381 = L0_205380("utils.common"), "utils.common"
L1_205381 = require
L1_205381 = L1_205381("window.actions.vip_cache.rewards_list_item")
local L2_205382 = L0_205380.class, L1_205381
local L2_205382, L3_205383 = L2_205382(L1_205381), L1_205381

function L3_205383(A0_205384, ...)
  local L1_205385, L2_205386, L3_205387
  L1_205385 = L2_205382.baseclass
  L1_205385 = L1_205385._init
  L2_205386 = A0_205384
  L3_205387 = ...
  L1_205385(L2_205386, L3_205387)
end

L2_205382._init = L3_205383
return L2_205382
