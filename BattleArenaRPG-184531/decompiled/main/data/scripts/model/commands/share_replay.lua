local L0_136753, L5_136758 = require, "utils.common"
L0_136753 = L0_136753(L5_136758)
L5_136758 = require
local L5_136758, L2_136755 = L5_136758("model.commands.base"), "model.commands.base"
L2_136755 = require
L2_136755 = L2_136755("model.defs")
local L3_136756 = L0_136753.class, L5_136758
local L3_136756, L4_136757 = L3_136756(L5_136758), L5_136758
L4_136757 = {}
L4_136757.battle_id = {type = "number"}
L4_136757.text = {type = "string"}
L3_136756.arguments_def = L4_136757

function L4_136757(A0_136759, A1_136760)
  local L3_136761 = L3_136756.baseclass._init, A0_136759, "share_replay"
  local L4_136762 = A0_136759, "share_replay", A1_136760
  L3_136761(L4_136762, "share_replay", A1_136760)
  local L5_136763 = "share_replay"
end

L3_136756._init = L4_136757

function L4_136757(A0_136764, A1_136765)
  local L2_136766, L3_136767
  L2_136766 = A1_136765.ds
  L2_136766 = L2_136766.user
  L2_136766 = L2_136766.pvp_arena
  L3_136767 = A1_136765.exec_time
  L2_136766.last_replay_share_at = L3_136767
end

L3_136756.execute_impl = L4_136757
return L3_136756
