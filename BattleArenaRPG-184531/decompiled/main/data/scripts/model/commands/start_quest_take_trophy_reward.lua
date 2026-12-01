local L0_137887, L4_137891 = require, "utils.common"
L0_137887 = L0_137887(L4_137891)
L4_137891 = require
L4_137891 = L4_137891("model.commands.base")
local L2_137889 = L0_137887.class, L4_137891
local L2_137889, L3_137890 = L2_137889(L4_137891), L4_137891
L3_137890 = {}
L3_137890.reward_id = {type = "number"}
L2_137889.arguments_def = L3_137890

function L3_137890(A0_137892, A1_137893)
  local L3_137894 = L2_137889.baseclass._init, A0_137892, "start_quest_take_trophy_reward"
  local L4_137895 = A0_137892, "start_quest_take_trophy_reward", A1_137893
  L3_137894(L4_137895, "start_quest_take_trophy_reward", A1_137893)
  local L5_137896 = "start_quest_take_trophy_reward"
end

L2_137889._init = L3_137890

function L3_137890(A0_137897, A1_137898)
  local L2_137899, L3_137900
  L2_137899 = A0_137897.args
  L2_137899 = L2_137899.reward_id
  L3_137900 = A1_137898.ds
  L3_137900 = L3_137900.start_quests_road
  local L4_137901, L5_137902 = L3_137900.take_trophy_reward, L3_137900, A1_137898
  local L6_137903 = A1_137898, A0_137897
  local L7_137904 = A0_137897, L2_137899
  L4_137901(L5_137902, L6_137903, L7_137904, L2_137899)
  local L8_137905 = L2_137899
end

L2_137889.execute_impl = L3_137890
return L2_137889
