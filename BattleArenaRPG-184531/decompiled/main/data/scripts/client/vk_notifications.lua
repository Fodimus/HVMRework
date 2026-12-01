local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L5_1 = 3600
L6_1 = L5_1 * 24
L7_1 = L1_1.class
L8_1 = L4_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = L6_1
  L4_2 = A2_2 + L4_2
  L5_2 = 1
  L6_2 = 1
  L7_2 = 14
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = {}
    L10_2.at = L4_2
    L10_2.category = "return"
    L11_2 = TRSTR
    L12_2 = "notification.vk."
    L13_2 = L5_2
    L14_2 = ".text"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L10_2.text = L11_2
    L5_2 = L5_2 + 1
    if 3 < L5_2 then
      L5_2 = 1
    end
    L11_2 = L6_1
    L4_2 = L4_2 + L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L3_2
end

L7_1.schedule_notifications = L8_1
return L7_1
