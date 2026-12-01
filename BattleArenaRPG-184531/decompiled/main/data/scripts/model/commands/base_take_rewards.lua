local L0_128163, L4_128167 = require, "utils.common"
L0_128163 = L0_128163(L4_128167)
L4_128167 = require
L4_128167 = L4_128167("model.commands.base")
local L2_128165 = L0_128163.class, L4_128167
local L2_128165, L3_128166 = L2_128165(L4_128167), L4_128167
L3_128166 = {}
L3_128166.reward_id = {type = "number"}
L2_128165.arguments_def = L3_128166

function L3_128166(A0_128168, A1_128169)
  local L3_128170 = L2_128165.baseclass._init, A0_128168, "clanwar_take_trophy_reward"
  local L4_128171 = A0_128168, "clanwar_take_trophy_reward", A1_128169
  L3_128170(L4_128171, "clanwar_take_trophy_reward", A1_128169)
  local L5_128172 = "clanwar_take_trophy_reward"
end

L2_128165._init = L3_128166

function L3_128166(A0_128173, A1_128174)
  local L2_128175, L3_128176
  L2_128175 = A0_128173.args
  L2_128175 = L2_128175.reward_id
  L3_128176 = A1_128174.ds
  L3_128176 = L3_128176.clanwar_road
  local L4_128177, L5_128178 = L3_128176.take_trophy_reward, L3_128176, A1_128174
  local L6_128179 = A1_128174, A0_128173
  local L7_128180 = A0_128173, L2_128175
  L4_128177(L5_128178, L6_128179, L7_128180, L2_128175)
  local L8_128181 = L2_128175
end

L2_128165.execute_impl = L3_128166
return L2_128165
