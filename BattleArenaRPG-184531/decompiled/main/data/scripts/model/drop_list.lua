local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = load
  L2_2 = "return filters."
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = "filter"
  L4_2 = "t"
  L5_2 = {}
  L6_2 = L2_1.filters
  L5_2.filters = L6_2
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if not L1_2 then
    L3_2 = error
    L4_2 = L2_2
    L5_2 = 2
    L3_2(L4_2, L5_2)
  end
  L3_2 = type
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  if L3_2 ~= "function" then
    L3_2 = error
    L4_2 = "expected function, got "
    L5_2 = type
    L6_2 = L1_2
    L5_2 = L5_2(L6_2)
    L6_2 = "("
    L7_2 = tostring
    L8_2 = L1_2
    L7_2 = L7_2(L8_2)
    L8_2 = ")"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
    L5_2 = 2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L1_2
  L3_2 = L3_2()
  return L3_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_1
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  
  function L2_2(...)
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = ipairs
    L1_3 = L1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L4_3
      L6_3 = ...
      L5_3 = L5_3(L6_3)
      if not L5_3 then
        L5_3 = false
        return L5_3
      end
    end
    L0_3 = true
    return L0_3
  end
  
  return L2_2
end

L4_1.build_filter = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2 / A1_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2 / A1_2
  L3_2 = L3_2(L4_2)
  if L2_2 == L3_2 then
    return A0_2
  end
  L2_2 = A1_2 / A0_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2 / A0_2
  L3_2 = L3_2(L4_2)
  if L2_2 == L3_2 then
    return A1_2
  end
  L2_2 = A0_2 * A1_2
  return L2_2
end

L4_1.min_common = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.probe
    L1_2 = L1_2 + L8_2
    L8_2 = math
    L8_2 = L8_2.modf
    L9_2 = L7_2.probe
    L8_2, L9_2 = L8_2(L9_2)
    if L9_2 ~= 0 then
      L10_2 = 1 / L9_2
      L11_2 = L4_1.min_common
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L2_2 = L11_2
    end
  end
  L1_2 = L1_2 * L2_2
  L3_2 = L1_1
  L4_2 = 100500
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = 1
  L7_2 = L1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L6_2 = ipairs
  L7_2 = A0_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = 1
    L12_2 = L10_2.probe
    L12_2 = L12_2 * L2_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L3_2
      L15_2 = L3_2.random
      L17_2 = 1
      L18_2 = #L5_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L16_2 = assert
      L17_2 = L5_2[L15_2]
      L16_2 = L16_2(L17_2)
      L4_2[L16_2] = L10_2
      L16_2 = table
      L16_2 = L16_2.remove
      L17_2 = L5_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L6_2 = assert
  L7_2 = #L4_2
  L7_2 = L7_2 == L1_2
  L8_2 = "expected "
  L9_2 = L1_2
  L10_2 = " generated "
  L11_2 = #L4_2
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  L6_2(L7_2, L8_2)
  L6_2 = 1
  L7_2 = L1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = assert
    L11_2 = L4_2[L9_2]
    L10_2(L11_2)
  end
  return L4_2
end

L4_1.build = L6_1
return L4_1
