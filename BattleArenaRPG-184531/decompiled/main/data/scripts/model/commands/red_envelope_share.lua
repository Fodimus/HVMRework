local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.type = "number"
L3_1.mail_id = L4_1
L2_1.arguments_def = L3_1
L3_1 = 5

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "red_envelope_share"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "red_envelope_share failed: not in guild"
    L2_2(L3_2)
    return
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = A0_2.args
  L3_2 = L3_2.mail_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.text_param_red_envelope_id
  L4_2 = L2_2.text_param_red_envelope_expire
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.red_envelope_id
  L6_2 = L6_2 + 1
  L5_2.red_envelope_id = L6_2
  L5_2 = A1_2.user_id
  L6_2 = "_"
  L7_2 = tostring
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.stats
  L8_2 = L8_2.red_envelope_id
  L7_2 = L7_2(L8_2)
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = A1_2.guild
  L6_2 = L6_2.ds
  L6_2 = L6_2.red_envelope
  L6_2 = L6_2[L5_2]
  L7_2 = L6_2
  L6_2 = L6_2.send_item
  L8_2 = L3_2
  L9_2 = A1_2.exec_time
  L10_2 = L4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.remove_mail
  L8_2 = A0_2.args
  L8_2 = L8_2.mail_id
  L6_2(L7_2, L8_2)
  L6_2 = {}
  L6_2.message = "red_envelope_share"
  L7_2 = {}
  L7_2.request_id = L5_2
  L7_2.item_id = L3_2
  L8_2 = A1_2.user_id
  L7_2.sender_uid = L8_2
  L6_2.params = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.add_chat_messages
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = 0
  L8_2 = pairs
  L9_2 = A1_2.guild
  L9_2 = L9_2.ds
  L9_2 = L9_2.red_envelope
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A1_2.guild
    L13_2 = L13_2.ds
    L13_2 = L13_2.red_envelope
    L13_2 = L13_2[L11_2]
    if L13_2 then
      L15_2 = L13_2
      L14_2 = L13_2.clear_old
      L16_2 = A1_2.exec_time
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L15_2 = L7_2 + 1
        L7_2 = L15_2 or L7_2
        if not L15_2 then
        end
      end
      L15_2 = L3_1
      if L7_2 >= L15_2 then
        break
      end
    end
  end
end

L2_1.execute_impl = L4_1
return L2_1
