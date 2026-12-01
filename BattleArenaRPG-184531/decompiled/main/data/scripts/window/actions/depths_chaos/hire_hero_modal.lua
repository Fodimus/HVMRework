local L0_202097 = require, "utils.common"
local L0_202097, L1_202098 = L0_202097("utils.common"), "utils.common"
L1_202098 = require
local L1_202098, L2_202099 = L1_202098("window.hire_hero.hire_hero_modal"), "window.hire_hero.hire_hero_modal"
L2_202099 = require
local L2_202099, L3_202100 = L2_202099("model.defs"), "model.defs"
L3_202100 = require
L3_202100 = L3_202100("client.context")
local L4_202101 = L0_202097.class, L1_202098
local L4_202101, L5_202102 = L4_202101(L1_202098), L1_202098
L4_202101.name = "depths_chaos_hire_hero_modal"
L4_202101.parent_visible = true

function L5_202102(A0_202103, A1_202104, A2_202105)
  local L4_202106 = L4_202101.baseclass._init, A0_202103, A1_202104
  local L5_202107 = A0_202103, A1_202104, A2_202105
  L4_202106(L5_202107, A1_202104, A2_202105)
  local L6_202108 = A1_202104
end

L4_202101._init = L5_202102

function L5_202102(A0_202109)
  local L1_202110, L2_202111, L3_202112, L4_202113, L5_202114, L6_202115, L7_202116, L8_202117, L9_202118
  L1_202110 = L3_202100.instance
  L1_202110 = L1_202110.model
  L1_202110 = L1_202110.depths_chaos
  L2_202111 = L1_202110.team
  L2_202111 = L2_202111.level
  L3_202112 = L1_202110.team
  L3_202112 = L3_202112.exp
  L4_202113 = L2_202099.depths_chaos_team_levels
  L4_202113 = L4_202113.by_level
  L4_202113 = L4_202113[L2_202111]
  L5_202114 = L4_202113.exp
  L6_202115 = L3_202112 >= L5_202114 and L2_202111
  L7_202116 = L6_202115
  L8_202117 = L3_202112
  L9_202118 = L5_202114
  return L7_202116, L8_202117, L9_202118
end

L4_202101.is_max_exp = L5_202102
return L4_202101
