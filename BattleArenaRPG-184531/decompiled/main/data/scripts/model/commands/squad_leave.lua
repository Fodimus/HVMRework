local L0_137161 = require, "utils.common"
local L0_137161, L1_137162 = L0_137161("utils.common"), "utils.common"
L1_137162 = require
local L1_137162, L2_137163 = L1_137162("model.commands.guild_base"), "model.commands.guild_base"
L2_137163 = require
L2_137163 = L2_137163("model.commands.leave_guild")
local L3_137164 = L0_137161.class, L1_137162
local L3_137164, L4_137165 = L3_137164(L1_137162), L1_137162
L3_137164.need_guild_world = false
L4_137165 = {}
L3_137164.arguments_def = L4_137165

function L4_137165(A0_137166, A1_137167)
  local L3_137168 = L3_137164.baseclass._init, A0_137166, "squad_leave"
  local L4_137169 = A0_137166, "squad_leave", A1_137167
  L3_137168(L4_137169, "squad_leave", A1_137167)
  local L5_137170 = "squad_leave"
end

L3_137164._init = L4_137165

function L4_137165(A0_137171, A1_137172)
  if A1_137172.guild:is_valid() then
    L2_137163.mark_not_member(A1_137172.guild, A1_137172.user_id)
    A0_137171.need_guild_world = true
    A1_137172.guild.ds.clanwar:on_guild_leave(A1_137172.user_id, A1_137172.exec_time)
    local L5_137176 = A1_137172.guild.ds.clanwar.on_guild_leave
  end
  L5_137176 = A1_137172.ds
  L5_137176 = L5_137176.clanwar
  L5_137176 = L5_137176.on_guild_leave
  L5_137176(L5_137176, A1_137172)
  L5_137176 = A1_137172.ds
  L5_137176 = L5_137176.actions
  L5_137176 = L5_137176.festive_event
  L5_137176 = L5_137176.on_guild_leave
  L5_137176(L5_137176)
  L5_137176 = A1_137172.ds
  L5_137176 = L5_137176.depths_chaos_event
  L5_137176 = L5_137176.on_guild_leave
  L5_137176(L5_137176)
  local L3_137174 = L5_137176
end

L3_137164.execute_impl = L4_137165
return L3_137164
