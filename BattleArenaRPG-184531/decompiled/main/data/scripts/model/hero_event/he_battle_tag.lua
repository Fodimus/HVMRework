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
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = {}
  L3_2 = L1_2.id
  L2_2.buff_id = L3_2
  L3_2 = L1_2.quality
  L2_2.quality = L3_2
  L2_2.def = L1_2
  L4_2 = A0_2
  L3_2 = A0_2.get_all_tags
  L3_2 = L3_2(L4_2)
  L2_2.tags = L3_2
  return L2_2
end

L2_1.dump = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2.tags
  if L2_2 ~= 0 then
    L2_2 = string
    L2_2 = L2_2.gmatch
    L3_2 = A0_2.tags
    L4_2 = "([^;]+)"
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  return L1_2
end

L2_1.get_all_tags = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_all_tags
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = A1_2.tag
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.tags = L3_2
end

L2_1.set_data = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_all_tags
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A1_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.tags = L3_2
end

L2_1.delete_buff = L3_1
return L2_1
