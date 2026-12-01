local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.def
  L2_2 = {}
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2.id = L3_2
  L3_2 = setmetatable
  L4_2 = {}
  L5_2 = tonumber
  L6_2 = A0_2.value
  L5_2 = L5_2(L6_2)
  L4_2.value = L5_2
  L5_2 = {}
  L5_2.__index = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_quality_list
  L3_2 = L3_2(L4_2)
  L2_2.quality = L3_2
  return L2_2
end

L2_1.dump = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.def
  L3_2 = L2_2.quality_value
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 1
  end
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = L2_2.quality_value
    L3_2 = L3_2[1]
  end
  L4_2 = A0_2.value
  L4_2 = L4_2 + L3_2
  A0_2.value = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_quality_list
  L4_2 = L4_2(L5_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L4_2
  L7_2 = ";"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.quality = L5_2
end

L2_1.set_data = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.value
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.exist = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = A0_2.quality
  if L2_2 == 0 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2.quality
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2)
  end
  return L1_2
end

L2_1.get_quality_list = L3_1
return L2_1
