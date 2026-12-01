local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.notifications"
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = L0_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L2_1.UTCOffset = L4_2
  L4_2 = L2_1.get_sheduled_events
  L5_2 = L0_1.instance
  L6_2 = A2_2
  L7_2 = {}
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L0_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_user_name
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.config
    L11_2 = L11_2.id
    if L11_2 == "game_events" then
      L11_2 = "action."
      L12_2 = L10_2.action_name
      L13_2 = ".anonce.text"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2.description = L11_2
    else
      L11_2 = "notification."
      L12_2 = L10_2.name
      L13_2 = ".descr"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2.description = L11_2
    end
    L11_2 = L3_1.mailru_template_list
    L11_2 = L11_2.by_template
    L12_2 = L10_2.description
    L11_2 = L11_2[L12_2]
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L14_2 = {}
      L15_2 = L10_2.time
      L14_2.at = L15_2
      L15_2 = L11_2.mailru_id
      L14_2.category = L15_2
      L15_2 = json
      L15_2 = L15_2.encode
      L16_2 = {}
      L16_2.name = L5_2
      L15_2 = L15_2(L16_2)
      L14_2.text = L15_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = log
      L12_2 = L12_2.info
      L13_2 = "empty template for key = "
      L14_2 = L10_2.description
      L12_2(L13_2, L14_2)
    end
  end
  return L3_2
end

L5_1.schedule_notifications = L6_1
return L5_1
