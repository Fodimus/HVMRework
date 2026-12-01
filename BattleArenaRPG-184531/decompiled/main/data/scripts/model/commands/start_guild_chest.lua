local L0_137643, L4_137647 = require, "utils.common"
L0_137643 = L0_137643(L4_137647)
L4_137647 = require
L4_137647 = L4_137647("model.commands.base")
local L2_137645 = L0_137643.class, L4_137647
local L2_137645, L3_137646 = L2_137645(L4_137647), L4_137647
L3_137646 = {}
L3_137646.action_id = {type = "number"}
L3_137646.action = {type = "string"}
L2_137645.arguments_def = L3_137646

function L3_137646(A0_137648, A1_137649)
  local L3_137650 = L2_137645.baseclass._init, A0_137648, "start_guild_chest"
  local L4_137651 = A0_137648, "start_guild_chest", A1_137649
  L3_137650(L4_137651, "start_guild_chest", A1_137649)
  local L5_137652 = "start_guild_chest"
end

L2_137645._init = L3_137646

function L3_137646(A0_137653, A1_137654)
  local L3_137655 = A1_137654.ds.actions[A0_137653.args.action].start, A1_137654.ds.actions[A0_137653.args.action], A1_137654
  local L4_137656 = A1_137654.ds.actions[A0_137653.args.action], A1_137654, A0_137653
  L3_137655(L4_137656, A1_137654, A0_137653)
  local L5_137657 = A1_137654
end

L2_137645.execute_impl = L3_137646
return L2_137645
