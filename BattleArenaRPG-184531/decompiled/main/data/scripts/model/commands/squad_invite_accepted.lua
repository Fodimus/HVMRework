local L0_137083, L5_137088 = require, "utils.common"
L0_137083 = L0_137083(L5_137088)
L5_137088 = require
local L5_137088, L2_137085 = L5_137088("model.commands.base"), "model.commands.base"
L2_137085 = require
L2_137085 = L2_137085("model.constants")
local L3_137086 = L0_137083.class, L5_137088
local L3_137086, L4_137087 = L3_137086(L5_137088), L5_137088
L4_137087 = {}
L4_137087.squad_id = {type = "number", optional = true}
L4_137087.squad_name = {type = "string"}
L4_137087.delayed_apply_at = {type = "number", optional = true}
L3_137086.arguments_def = L4_137087

function L4_137087(A0_137089, A1_137090)
  local L3_137091 = L3_137086.baseclass._init, A0_137089, "squad_invite_accepted"
  local L4_137092 = A0_137089, "squad_invite_accepted", A1_137090
  L3_137091(L4_137092, "squad_invite_accepted", A1_137090)
  local L5_137093 = "squad_invite_accepted"
end

L3_137086._init = L4_137087

function L4_137087(A0_137094, A1_137095)
  local L2_137096
  L2_137096 = A1_137095.ds
  L2_137096 = L2_137096.user
  L2_137096 = L2_137096.stats
  L2_137096.guild_activity = 0
  L2_137096 = A0_137094.args
  L2_137096 = L2_137096.delayed_apply_at
  L2_137096 = L2_137096 or A1_137095.exec_time
  A1_137095.ds.user.stats.guild_join_time = L2_137096
  A1_137095.ds.user.stats.entered_guild = A1_137095.ds.user.stats.entered_guild + 1
  A0_137094:emmit_quest_event("squad_invite_accepted", {})
  local L3_137097, L4_137098 = A1_137095.ds.inbox.add_mail, A1_137095.ds.inbox, {
    text = "guild.mail.squad_invite_accepted.text",
    title = "guild.mail.squad_invite_accepted.title",
    sender = "guild.mail.squad_invite_accepted.sender",
    text_params = A0_137094.args,
    accept_action = "remove_mail",
    type = L2_137085.mail_type.default
  }
  local L6_137100 = {
    text = "guild.mail.squad_invite_accepted.text",
    title = "guild.mail.squad_invite_accepted.title",
    sender = "guild.mail.squad_invite_accepted.sender",
    text_params = A0_137094.args,
    accept_action = "remove_mail",
    type = L2_137085.mail_type.default
  }
  L3_137097(L4_137098, L6_137100)
end

L3_137086.execute_impl = L4_137087
return L3_137086
