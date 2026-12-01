local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2.key
  L3_2 = "(%S+)_(%d+)"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L4_2 = tonumber
  L5_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2)
  return L3_2, L4_2, L5_2
end

L0_1.get_id = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = 3
  L5_2 = A1_2 - L3_2
  if L4_2 < L5_2 then
    L5_2 = A0_2
    L7_2 = L5_2
    L6_2 = L5_2.clear
    L6_2(L7_2)
  end
end

L0_1.clear_old = L1_1

function L1_1(A0_2)
  local L1_2
  L1_2 = A0_2.v
  L1_2 = L1_2 ~= 0
  return L1_2
end

L0_1.exist = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = A1_2
  L4_2 = ";"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.v = L2_2
end

L0_1.set_variants = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = type
  L3_2 = A0_2.v
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2.v
    if L2_2 == 0 then
      L2_2 = nil
      return L2_2
    end
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = A0_2.v
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = string
    L8_2 = L8_2.match
    L9_2 = L7_2
    L10_2 = "^([%d_]+):([%d_]+)"
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L3_2[L9_2]
    if not L10_2 then
      L10_2 = tonumber
      L11_2 = L8_2
      L10_2 = L10_2(L11_2)
      L11_2 = tonumber
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L2_2[L10_2] = L11_2
    end
    if A1_2 then
      L3_2[L9_2] = true
    end
  end
  return L2_2
end

L0_1.get_variants = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_variants
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[A1_2]
  return L3_2
end

L0_1.get_variant = L1_1
return L0_1
