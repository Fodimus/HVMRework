local L0_137101, L5_137106 = require, "utils.common"
L0_137101 = L0_137101(L5_137106)
L5_137106 = require
local L5_137106, L2_137103 = L5_137106("model.commands.base"), "model.commands.base"
L2_137103 = require
L2_137103 = L2_137103("model.constants")
local L3_137104 = L0_137101.class, L5_137106
local L3_137104, L4_137105 = L3_137104(L5_137106), L5_137106
L4_137105 = {}
L4_137105.squad_name = {type = "string"}
L4_137105.source = {type = "string", optional = true}
L3_137104.arguments_def = L4_137105

function L4_137105(A0_137107, A1_137108)
  local L3_137109 = L3_137104.baseclass._init, A0_137107, "squad_invite_rejected"
  local L4_137110 = A0_137107, "squad_invite_rejected", A1_137108
  L3_137109(L4_137110, "squad_invite_rejected", A1_137108)
  local L5_137111 = "squad_invite_rejected"
end

L3_137104._init = L4_137105

function L4_137105(A0_137112, A1_137113)
  local L2_137114, L3_137115 = A1_137113.ds.inbox.add_mail, A1_137113.ds.inbox, {
    text = "guild.mail.squad_invite_rejected.text",
    title = "guild.mail.squad_invite_rejected.title",
    sender = "guild.mail.squad_invite_rejected.sender",
    text_params = A0_137112.args,
    accept_action = "remove_mail",
    type = L2_137103.mail_type.default
  }
  local L5_137117 = {
    text = "guild.mail.squad_invite_rejected.text",
    title = "guild.mail.squad_invite_rejected.title",
    sender = "guild.mail.squad_invite_rejected.sender",
    text_params = A0_137112.args,
    accept_action = "remove_mail",
    type = L2_137103.mail_type.default
  }
  L2_137114(L3_137115, L5_137117)
end

L3_137104.execute_impl = L4_137105
return L3_137104
