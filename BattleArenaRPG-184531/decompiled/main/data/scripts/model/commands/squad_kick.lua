local L0_137146, L5_137151 = require, "utils.common"
L0_137146 = L0_137146(L5_137151)
L5_137151 = require
local L5_137151, L2_137148 = L5_137151("model.commands.guild_base"), "model.commands.guild_base"
L2_137148 = require
L2_137148 = L2_137148("model.commands.leave_guild")
local L3_137149 = L0_137146.class, L5_137151
local L3_137149, L4_137150 = L3_137149(L5_137151), L5_137151
L4_137150 = {}
L4_137150.uid = {type = "string"}
L3_137149.arguments_def = L4_137150

function L4_137150(A0_137152, A1_137153)
  local L3_137154 = L3_137149.baseclass._init, A0_137152, "squad_kick"
  local L4_137155 = A0_137152, "squad_kick", A1_137153
  L3_137154(L4_137155, "squad_kick", A1_137153)
  local L5_137156 = "squad_kick"
end

L3_137149._init = L4_137150

function L4_137150(A0_137157, A1_137158)
  local L3_137159 = L2_137148.mark_not_member, A1_137158.guild, A0_137157.args
  L3_137159(A1_137158.guild, A0_137157.args.uid)
  local L4_137160 = A1_137158.guild
end

L3_137149.execute_impl = L4_137150
return L3_137149
