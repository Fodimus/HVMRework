local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.chat.chat_controller"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.global_chat
  L2_2 = L1_2
  L1_2 = L1_2.get_room
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.room = L1_2
end

L7_1.join_room = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.user_id
  if L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.chat
    L3_2 = L2_2
    L2_2 = L2_2.is_user_blocked
    L4_2 = A1_2.user_id
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2, L6_2 = L5_2(L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L2_2 = nil
      return L2_2
    end
  end
  L2_2 = A1_2.msg_type
  if L2_2 == "moderator_message" then
    L2_2 = A1_2.recipient
    if not L2_2 then
      L2_2 = ""
    end
    L3_2 = L1_1.instance
    L3_2 = L3_2.user_id
    if L2_2 ~= L3_2 then
      L2_2 = nil
      return L2_2
    end
  end
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.add_message
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L7_1.add_message = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = A0_2._messages
  if L3_2 then
    L3_2 = A0_2._messages
    L3_2 = #L3_2
    if 0 < L3_2 then
      L3_2 = A0_2._messages
      L3_2 = #L3_2
      L4_2 = false
      L5_2 = L3_2
      L6_2 = 1
      L7_2 = -1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = A0_2._messages
        L9_2 = L9_2[L8_2]
        L10_2 = L9_2.user_id
        L11_2 = A1_2.user_id
        if L10_2 == L11_2 then
          L10_2 = L9_2.time
          L11_2 = A1_2.time
          if L10_2 == L11_2 then
            L4_2 = true
          end
        end
        if L4_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L2_2
          L12_2 = {}
          L13_2 = L9_2.user_id
          L12_2.uid = L13_2
          L13_2 = L9_2.user_name
          if not L13_2 then
            L13_2 = ""
          end
          L12_2.name = L13_2
          L13_2 = L9_2.time
          L12_2.time = L13_2
          L13_2 = L9_2.text
          L12_2.text = L13_2
          L10_2(L11_2, L12_2)
        end
        L10_2 = #L2_2
        if 20 <= L10_2 then
          break
        end
      end
    end
  end
  return L2_2
end

L7_1.get_last_messages = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.message
  L3_2 = A1_2.sender
  L3_2 = L3_2.uid
  if L3_2 == "-1" and (L2_2 == "chat.user_notice.message" or L2_2 == "chat.user_ban.message") then
    L3_2 = {}
    L3_2.is_bot = true
    L4_2 = TRSTR
    L4_2 = L4_2[L2_2]
    L3_2.text = L4_2
    L3_2.msg_type = "moderator_message"
    L4_2 = A1_2.data
    if L4_2 then
      L4_2 = A1_2.data
      L4_2 = L4_2.sent_at
    end
    L3_2.time = L4_2
    L4_2 = A1_2.data
    if L4_2 then
      L4_2 = A1_2.data
      L4_2 = L4_2.recipient
    end
    L3_2.recipient = L4_2
    return L3_2
  else
    L3_2 = L7_1.baseclass
    L3_2 = L3_2.parse_message
    L4_2 = A0_2
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L7_1.parse_message = L8_1
return L7_1
