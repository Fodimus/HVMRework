local L0_139916 = require, "utils.common"
local L0_139916, L1_139917 = L0_139916("utils.common"), "utils.common"
L1_139917 = require
L1_139917 = L1_139917("model.commands.base")
local L2_139918 = L0_139916.class, L1_139917
local L2_139918, L3_139919 = L2_139918(L1_139917), L1_139917
L3_139919 = {}
L2_139918.arguments_def = L3_139919

function L3_139919(A0_139920, A1_139921)
  local L3_139922 = L2_139918.baseclass._init, A0_139920, "update_guild_battle_pass_quests"
  local L4_139923 = A0_139920, "update_guild_battle_pass_quests", A1_139921
  L3_139922(L4_139923, "update_guild_battle_pass_quests", A1_139921)
  local L5_139924 = "update_guild_battle_pass_quests"
end

L2_139918._init = L3_139919

function L3_139919(A0_139925, A1_139926)
  local L2_139927
  L2_139927 = A1_139926.ds
  L2_139927 = L2_139927.guild_battle_pass_daily_quests
  if not L2_139927:need_reset(A1_139926.exec_time) then
    A0_139925.throw("dnt need update")
  end
  L2_139927:reset()
  local L3_139928, L4_139929 = L2_139927.generate, L2_139927, A1_139926.exec_time
  L3_139928(L4_139929, A1_139926.exec_time)
  local L5_139930 = A1_139926.exec_time
end

L2_139918.execute_impl = L3_139919
return L2_139918
