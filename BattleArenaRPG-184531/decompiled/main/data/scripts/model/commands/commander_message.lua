local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "table"
L5_1.recipients = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.title = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.text = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.sender = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.icon = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "commander_message"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.commander_message_cooldown
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.throw
    L4_2 = "cooldown limit"
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.exec_time
  L3_2 = L2_1.settings
  L3_2 = L3_2.commander_message_ttl
  if not L3_2 then
    L3_2 = 168
  end
  L3_2 = L3_2 * 60
  L3_2 = L3_2 * 60
  L2_2 = L2_2 + L3_2
  L3_2 = ipairs
  L4_2 = A0_2.args
  L4_2 = L4_2.recipients
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2.user_id
    if L7_2 == L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.inbox
      L9_2 = L8_2
      L8_2 = L8_2.add_mail
      L10_2 = {}
      L11_2 = A1_2.user_id
      L10_2.sender_id = L11_2
      L10_2.title = "commander_message.mail.title"
      L11_2 = L3_1.mail_type
      L11_2 = L11_2.anonce
      L10_2.type = L11_2
      L11_2 = A0_2.args
      L11_2 = L11_2.text
      L10_2.text = L11_2
      L11_2 = A1_2.exec_time
      L10_2.created_at = L11_2
      L10_2.remove_at = L2_2
      L11_2 = {}
      L12_2 = A0_2.args
      L12_2 = L12_2.title
      L11_2.title = L12_2
      L12_2 = A0_2.args
      L12_2 = L12_2.sender
      L11_2.sender = L12_2
      L12_2 = A0_2.args
      L12_2 = L12_2.icon
      L11_2.guild_icon = L12_2
      L10_2.text_params = L11_2
      L8_2(L9_2, L10_2)
    else
      L9_2 = A0_2
      L8_2 = A0_2.add_delayed_action
      L10_2 = "create_message"
      L11_2 = L7_2
      L12_2 = {}
      L13_2 = A1_2.user_id
      L12_2.sender_id = L13_2
      L13_2 = L3_1.mail_type
      L13_2 = L13_2.anonce
      L12_2.type = L13_2
      L12_2.title = "commander_message.mail.title"
      L13_2 = A0_2.args
      L13_2 = L13_2.text
      L12_2.text = L13_2
      L13_2 = A1_2.exec_time
      L12_2.created_at = L13_2
      L12_2.remove_at = L2_2
      L13_2 = {}
      L14_2 = A0_2.args
      L14_2 = L14_2.title
      L13_2.title = L14_2
      L14_2 = A0_2.args
      L14_2 = L14_2.sender
      L13_2.sender = L14_2
      L14_2 = A0_2.args
      L14_2 = L14_2.icon
      L13_2.guild_icon = L14_2
      L12_2.text_params = L13_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.send_push_notifications
  L5_2 = A0_2.args
  L5_2 = L5_2.recipients
  L6_2 = {}
  L6_2.text = "commander_message.push_notification"
  L6_2.action = "open_inbox"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L4_2 = A1_2.exec_time
  L3_2.commander_message_at = L4_2
end

L4_1.execute_impl = L5_1
return L4_1
