local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.fb_notifications_model"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.canvas_notifications"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2 or nil
  if A1_2 then
    L3_2 = A1_2.model
  end
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = L3_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L2_1.UTCOffset = L5_2
  L5_2 = L2_1.get_sheduled_events
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = {}
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.get_user_name
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.config
    L12_2 = L12_2.id
    if L12_2 == "game_events" then
      L12_2 = "action."
      L13_2 = L11_2.action_name
      L14_2 = ".anonce.text"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2.description = L12_2
    else
      L12_2 = "notification."
      L13_2 = L11_2.name
      L14_2 = ".descr"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2.description = L12_2
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2
    L14_2 = {}
    L15_2 = L11_2.time
    L14_2.at = L15_2
    L15_2 = L11_2.name
    L14_2.category = L15_2
    L15_2 = L1_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L18_2 = L11_2.description
    L17_2 = L17_2[L18_2]
    L16_2.name = L6_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L14_2.text = L15_2
    L12_2(L13_2, L14_2)
  end
  return L4_2
end

L5_1.schedule_notifications = L6_1
return L5_1
