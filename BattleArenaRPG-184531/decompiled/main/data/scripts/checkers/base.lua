local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()
L1_1.name = "base"

function L2_1(A0_2)
  local L1_2
  A0_2.triggered = false
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2, A2_2)
end

L1_1.process = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.process
  L4_2 = A1_2
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
end

L1_1.load_state = L2_1

function L2_1(A0_2)
  local L1_2
  A0_2.triggered = false
end

L1_1.present = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 then
      L8_2 = L7_2.name
      if L8_2 == A2_2 then
        return L7_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L1_1.has_event = L2_1
return L1_1
