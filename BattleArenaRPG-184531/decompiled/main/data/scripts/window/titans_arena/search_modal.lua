local L0_297912 = require, "utils.common"
local L0_297912, L1_297913 = L0_297912("utils.common"), "utils.common"
L1_297913 = require
L1_297913 = L1_297913("window.pvp_arena.new_search_modal")
local L2_297914 = L0_297912.class, L1_297913
local L2_297914, L3_297915 = L2_297914(L1_297913), L1_297913
L2_297914.name = "titans_search_modal"

function L3_297915(A0_297916)
  L2_297914.baseclass.on_show(A0_297916)
  local L2_297917 = L2_297914.baseclass.on_show
end

L2_297914.on_show = L3_297915
return L2_297914
