local L0_138677, L3_138680 = require, "utils.common"
L0_138677 = L0_138677(L3_138680)
L3_138680 = require
local L3_138680, L2_138679 = L3_138680("model.commands.base"), "model.commands.base"
L2_138679 = L0_138677.class
local L4_138681 = require("model.commands.take_season_quest")
L2_138679 = L2_138679(L4_138681, require("model.commands.take_season_quest"))
L4_138681 = {}
L4_138681.id = "number"
L2_138679.arguments_def = L4_138681

function L4_138681(A0_138682, A1_138683)
  local L3_138684 = L1_138678._init, A0_138682, "take_season_daily_quest"
  local L4_138685 = A0_138682, "take_season_daily_quest", A1_138683
  L3_138684(L4_138685, "take_season_daily_quest", A1_138683)
  local L5_138686 = "take_season_daily_quest"
end

L2_138679._init = L4_138681

function L4_138681(A0_138687, A1_138688)
  local L2_138689, L3_138690
  L2_138689 = A1_138688.ds
  L2_138689 = L2_138689.season_daily_quests
  L3_138690 = A0_138687.args
  L3_138690 = L3_138690.id
  L2_138689 = L2_138689[L3_138690]
  return L2_138689
end

L2_138679.get_linked_quest = L4_138681
return L2_138679
