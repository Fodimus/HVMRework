local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = nil
  return L3_2
end

L1_1.schedule_notifications = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.schedule_notifications
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = #L3_2
    if L4_2 ~= 0 then
      goto lbl_15
    end
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[canvas_notifications] no notifications to schedule"
  L4_2(L5_2)
  do return end
  ::lbl_15::
  L4_2 = L1_1.send_pushes
  L5_2 = A1_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L1_1.schedule = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = require
  L3_2 = "loader.protocol"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "client.social"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.server_field
  if not L4_2 then
    L4_2 = "fb"
  end
  L5_2 = nil
  L6_2 = L3_2.get_player_for_social
  L6_2 = L6_2()
  if L6_2 then
    L5_2 = L6_2.id
  else
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "[canvas_notifications] no social_user. Stop notifications"
    L7_2(L8_2)
    return
  end
  L7_2 = {}
  L7_2.social_id = L5_2
  L8_2 = A0_2.user_id
  L7_2.uid = L8_2
  L7_2.delete_old = 1
  L7_2.push_messages = A1_2
  L7_2.type = L4_2
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "["
  L10_2 = L4_2
  L11_2 = "_notifications] send events"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2(L9_2)
  L8_2 = {}
  L9_2 = L2_2.server
  L10_2 = "/"
  L11_2 = "push_v1g"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.url = L9_2
  L9_2 = Sandbox
  L9_2 = L9_2.utils
  L9_2 = L9_2.Base64Encode
  L10_2 = application
  L10_2 = L10_2.network
  L11_2 = L10_2
  L10_2 = L10_2.PackData
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L7_2
  L12_2, L13_2 = L12_2(L13_2)
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L8_2.params = L9_2
  L9_2 = application
  L9_2 = L9_2.app
  L10_2 = L9_2
  L9_2 = L9_2.CallExtension
  L11_2 = "sendOncloseRequest"
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L8_2
  L12_2, L13_2 = L12_2(L13_2)
  L9_2(L10_2, L11_2, L12_2, L13_2)
end

L1_1.send_pushes = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.send_pushes
  L3_2 = A1_2
  L4_2 = nil
  L2_2(L3_2, L4_2)
end

L1_1.cancel_all = L2_1

function L2_1(A0_2, A1_2, A2_2)
end

L1_1.process = L2_1
return L1_1
