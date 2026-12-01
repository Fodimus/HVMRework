local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.specs"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = nx
  L2_2 = L2_2.Defs
  L2_2 = L2_2()
  A0_2._bin_defs = L2_2
  L0_1._bin_defs = L2_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = log
    L4_3 = L4_3.info
    L5_3 = "modify"
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3
    L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = type
    L5_3 = A1_3
    L4_3 = L4_3(L5_3)
    if L4_3 == "table" then
      A1_3[A2_3] = A3_3
    else
      L4_3 = A0_3._bin_defs
      L5_3 = L4_3
      L4_3 = L4_3.modify
      L6_3 = A1_3
      L7_3 = A2_3
      L8_3 = A3_3
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    if A2_3 == "extra_data" then
      L4_3 = {}
      A0_3._action_extra_data = L4_3
    end
  end
  
  L0_1.modify = L3_2
  L3_2 = A0_2._bin_defs
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = A1_2
  L6_2 = application
  L6_2 = L6_2.resources
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = error
    L4_2 = "failed loading binary defs"
    L3_2(L4_2)
  end
  L3_2 = {}
  L5_2 = L2_2
  L4_2 = L2_2.get_tables
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = require
  L5_2 = "utils.common"
  L4_2 = L4_2(L5_2)
  L5_2 = assert
  L6_2 = L3_2.empty_array
  L5_2 = L5_2(L6_2)
  L0_1._empty_array = L5_2
  L5_2 = ipairs
  L6_2 = L3_2.configs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_settings
    if L10_2 then
      L10_2 = L9_2.name
      L11_2 = setmetatable
      L12_2 = L9_2
      L13_2 = {}
      L14_2 = L9_2.data
      L13_2.__index = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L0_1[L10_2] = L11_2
    else
      L10_2 = L9_2.name
      L0_1[L10_2] = L9_2
    end
    L10_2 = assert
    L11_2 = L9_2.spec
    L11_2 = L1_1[L11_2]
    L12_2 = "not found spec "
    L13_2 = tostring
    L14_2 = L9_2.spec
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.spec = L10_2
  end
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.post_load_modify_tables
  L5_2(L6_2)
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.build_drop_filters
  L5_2(L6_2)
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.collect_from_tables
  L5_2(L6_2)
  L0_1.loaded = true
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.load_tests
  L7_2 = L3_2.ab_tests
  L5_2(L6_2, L7_2)
end

L2_1.load = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._bin_defs
  L1_2 = L1_2.mem_usage
  L1_2 = L1_2 / 1024
  return L1_2
end

L2_1.get_mem_usage = L3_1
return L2_1
