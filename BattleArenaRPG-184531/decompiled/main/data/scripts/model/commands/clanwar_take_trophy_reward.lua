local L0_129103, L4_129107 = require, "utils.common"
L0_129103 = L0_129103(L4_129107)
L4_129107 = require
L4_129107 = L4_129107("model.commands.base")
local L2_129105 = L0_129103.class, L4_129107
local L2_129105, L3_129106 = L2_129105(L4_129107), L4_129107
L3_129106 = {}
L3_129106.reward_id = {type = "number"}
L2_129105.arguments_def = L3_129106

function L3_129106(A0_129108, A1_129109)
  local L3_129110 = L2_129105.baseclass._init, A0_129108, "clanwar_take_trophy_reward"
  local L4_129111 = A0_129108, "clanwar_take_trophy_reward", A1_129109
  L3_129110(L4_129111, "clanwar_take_trophy_reward", A1_129109)
  local L5_129112 = "clanwar_take_trophy_reward"
end

L2_129105._init = L3_129106

function L3_129106(A0_129113, A1_129114)
  local L2_129115, L3_129116
  L2_129115 = A0_129113.args
  L2_129115 = L2_129115.reward_id
  L3_129116 = A1_129114.ds
  L3_129116 = L3_129116.clanwar_road
  local L4_129117, L5_129118 = L3_129116.take_trophy_reward, L3_129116, A1_129114
  local L6_129119 = A1_129114, A0_129113
  local L7_129120 = A0_129113, L2_129115
  L4_129117(L5_129118, L6_129119, L7_129120, L2_129115)
  local L8_129121 = L2_129115
end

L2_129105.execute_impl = L3_129106
return L2_129105
