local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)
L3_1.name = "kicked_from_squad"

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.kicked_by = nil
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  if not A2_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == "kicked_from_squad" then
      L8_2 = L7_2.kicked_by
      A0_2.kicked_by = L8_2
      A0_2.triggered = true
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = "kicked_from_squad triggered"
      L8_2(L9_2)
    end
  end
end

L3_1.process = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "kicked_from_squad triggered"
  L1_2(L2_2)
  L1_2 = L2_1.show
  L2_2 = {}
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["guild.kicked_from_squad_format"]
  L6_2 = A0_2.kicked_by
  L4_2.kicked_by = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.text = L3_2
  L1_2(L2_2)
end

L3_1.present = L4_1
return L3_1
