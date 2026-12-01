local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "bit32"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.md5"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = 2463534242
  end
  A0_2.seed = L2_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.bor
  L2_2 = tonumber
  L3_2 = A0_2
  L4_2 = 16
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  return L1_2(L2_2, L3_2)
end

L5_1 = "0123456789abcdef"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L5_1
  L3_2 = A0_2
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = L2_1.sum
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L7_2 = L1_1.bxor
  L8_2 = L1_1.bxor
  L9_2 = L1_1.bxor
  L10_2 = L3_2
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  return L7_2
end

L3_1.hash_random32 = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1
  L1_2 = L1_2()
  L2_2 = A0_2.seed
  L1_2.seed = L2_2
  return L1_2
end

L3_1.clone = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.seed
  L2_2 = L1_1.bxor
  L3_2 = L1_2
  L4_2 = L1_1.lshift
  L5_2 = L1_2
  L6_2 = 13
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L2_2
  L2_2 = L1_1.bxor
  L3_2 = L1_2
  L4_2 = L1_1.rshift
  L5_2 = L1_2
  L6_2 = 17
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L2_2
  L2_2 = L1_1.bxor
  L3_2 = L1_2
  L4_2 = L1_1.lshift
  L5_2 = L1_2
  L6_2 = 5
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L2_2
  A0_2.seed = L1_2
  return L1_2
end

L3_1.xorshift32 = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.xorshift32
  return L1_2(L2_2)
end

L3_1.rand32 = L6_1
L6_1 = L1_1.bnot
L7_1 = 0
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.rand32
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1
  L1_2 = L1_2 / L2_2
  return L1_2
end

L3_1.rand = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A2_2 <= A1_2 then
    return A1_2
  end
  L3_2 = assert
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L4_2 = A1_2 == L4_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L4_2 = A2_2 == L4_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.rand32
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2 - A1_2
  L4_2 = L4_2 + 1
  L4_2 = L3_2 % L4_2
  L4_2 = A1_2 + L4_2
  return L4_2
end

L3_1.random = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = #A1_2
  if L2_2 < 1 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.random
  L5_2 = 1
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2[L3_2]
  return L3_2
end

L3_1.random_element = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = assert
  L4_2 = #A1_2
  L4_2 = 0 < L4_2
  L3_2(L4_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.p
    L3_2 = L3_2 + L9_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.rand
  L4_2 = L4_2(L5_2)
  L4_2 = L3_2 * L4_2
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.p
    if L4_2 <= L10_2 then
      if A2_2 then
        L10_2 = table
        L10_2 = L10_2.remove
        L11_2 = A1_2
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
      L10_2 = L9_2.v
      L11_2 = L8_2
      return L10_2, L11_2
    end
    L10_2 = L9_2.p
    L4_2 = L4_2 - L10_2
  end
  L5_2 = error
  L6_2 = "Rand:probe failed"
  L5_2(L6_2)
end

L3_1.probe = L7_1
return L3_1
