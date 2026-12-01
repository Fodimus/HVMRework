local L0_129635, L4_129639 = require, "utils.common"
L0_129635 = L0_129635(L4_129639)
L4_129639 = require
L4_129639 = L4_129639("model.commands.base")
local L2_129637 = L0_129635.class, L4_129639
local L2_129637, L3_129638 = L2_129637(L4_129639), L4_129639
L3_129638 = {}
L3_129638.sender = {type = "string", optional = true}
L3_129638.sender_id = {type = "string", optional = true}
L3_129638.title = {type = "string"}
L3_129638.text = {type = "string", optional = true}
L3_129638.type = {type = "number", optional = true}
L3_129638.accept_action = {type = "string", optional = true}
L3_129638.text_params = {type = "table", optional = true}
L3_129638.rewards = {type = "table", optional = true}
L3_129638.created_at = {type = "number", optional = true}
L3_129638.remove_at = {type = "number", optional = true}
L3_129638.action = {type = "number", optional = true}
L2_129637.arguments_def = L3_129638

function L3_129638(A0_129640, A1_129641)
  local L3_129642 = L2_129637.baseclass._init, A0_129640, "create_message"
  local L4_129643 = A0_129640, "create_message", A1_129641
  L3_129642(L4_129643, "create_message", A1_129641)
  local L5_129644 = "create_message"
end

L2_129637._init = L3_129638

function L3_129638(A0_129645, A1_129646)
  local L2_129647, L3_129648 = A1_129646.ds.inbox.add_mail, A1_129646.ds.inbox, {
    sender = A0_129645.args.sender,
    sender_id = A0_129645.args.sender_id,
    title = A0_129645.args.title,
    type = A0_129645.args.type,
    text = A0_129645.args.text,
    accept_action = A0_129645.args.accept_action,
    text_params = A0_129645.args.text_params,
    rewards = A0_129645.args.rewards,
    created_at = A0_129645.args.created_at,
    remove_at = A0_129645.args.remove_at,
    action = A0_129645.args.action
  }
  local L5_129650 = {
    sender = A0_129645.args.sender,
    sender_id = A0_129645.args.sender_id,
    title = A0_129645.args.title,
    type = A0_129645.args.type,
    text = A0_129645.args.text,
    accept_action = A0_129645.args.accept_action,
    text_params = A0_129645.args.text_params,
    rewards = A0_129645.args.rewards,
    created_at = A0_129645.args.created_at,
    remove_at = A0_129645.args.remove_at,
    action = A0_129645.args.action
  }
  L2_129647(L3_129648, L5_129650)
end

L2_129637.execute_impl = L3_129638
return L2_129637
