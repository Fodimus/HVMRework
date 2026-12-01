local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = {}
L7_1 = {}
L8_1 = {}
L9_1 = 0
L10_1 = -1
L8_1[1] = L9_1
L8_1[2] = L10_1
L9_1 = {}
L10_1 = 1
L11_1 = 0
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = 0
L12_1 = 1
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = -1
L13_1 = 1
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = -1
L14_1 = 0
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = -1
L15_1 = -1
L13_1[1] = L14_1
L13_1[2] = L15_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L7_1[5] = L12_1
L7_1[6] = L13_1
L8_1 = {}
L9_1 = {}
L10_1 = 1
L11_1 = -1
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = 1
L12_1 = 0
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = 1
L13_1 = 1
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = 0
L14_1 = 1
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = -1
L15_1 = 0
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = 0
L16_1 = -1
L14_1[1] = L15_1
L14_1[2] = L16_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L8_1[5] = L13_1
L8_1[6] = L14_1
L6_1[1] = L7_1
L6_1[2] = L8_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 - L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 + L4_2
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 + L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2[1]
    L8_2 = A1_2[1]
    if L7_2 == L8_2 then
      L7_2 = L6_2[2]
      L8_2 = A1_2[2]
      if L7_2 == L8_2 then
        return L6_2
      end
    end
  end
  L2_2 = error
  L3_2 = "not found pos "
  L4_2 = A1_2[1]
  L5_2 = ","
  L6_2 = A1_2[2]
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A0_2 == A1_2 then
    L3_2 = true
    return L3_2
  end
  A2_2[A0_2] = true
  L3_2 = ipairs
  L4_2 = A0_2.nb
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A2_2[L7_2]
    if not L8_2 then
      L8_2 = L10_1
      L9_2 = L7_2
      L10_2 = A1_2
      L11_2 = A2_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = A0_2.height
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = 1
    L7_2 = A0_2.width
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = A0_2
      L10_2 = A0_2.get
      L12_2 = L9_2
      L13_2 = L5_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L1_2[L10_2]
      if not L11_2 then
        L11_2 = {}
        L12_2 = {}
        L13_2 = L9_2
        L14_2 = L5_2
        L15_2 = {}
        L12_2.nb = L15_2
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2[1] = L12_2
        L1_2[L10_2] = L11_2
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2[L10_2]
        L13_2 = {}
        L14_2 = L9_2
        L15_2 = L5_2
        L16_2 = {}
        L13_2.nb = L16_2
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2[2]
      L12_2 = L12_2 % 2
      L12_2 = 2 - L12_2
      L12_2 = L6_1[L12_2]
      L13_2 = ipairs
      L14_2 = L12_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = {}
        L19_2 = L11_2[1]
        L20_2 = L17_2[1]
        L19_2 = L19_2 + L20_2
        L20_2 = L11_2[2]
        L21_2 = L17_2[2]
        L20_2 = L20_2 + L21_2
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L20_2 = A0_2
        L19_2 = A0_2.get
        L21_2 = L18_2[1]
        L22_2 = L18_2[2]
        L19_2 = L19_2(L20_2, L21_2, L22_2)
        if L19_2 == L5_2 then
          L19_2 = L9_1
          L20_2 = L6_2
          L21_2 = L18_2
          L19_2 = L19_2(L20_2, L21_2)
          L20_2 = assert
          L21_2 = L19_2 ~= L11_2
          L20_2(L21_2)
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = L11_2.nb
          L22_2 = L19_2
          L20_2(L21_2, L22_2)
        end
      end
    end
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = ipairs
      L13_2 = L6_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = L10_1
        L18_2 = L11_2
        L19_2 = L16_2
        L20_2 = {}
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        if not L17_2 then
          L17_2 = error
          L18_2 = "not found move "
          L19_2 = L11_2[1]
          L20_2 = ","
          L21_2 = L11_2[2]
          L22_2 = "->"
          L23_2 = L16_2[1]
          L24_2 = ","
          L25_2 = L16_2[2]
          L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2
          L17_2(L18_2)
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L2_2.width = A0_2
  L2_2.height = A1_2
  L3_2 = 1
  L4_2 = 100
  L5_2 = 1
  L6_2 = A1_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = 1
    L10_2 = A0_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L4_2 * L8_2
      L13_2 = L13_2 + L12_2
      L2_2[L13_2] = -1
    end
  end
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3
    L4_3 = L4_2
    L4_3 = L4_3 * A2_3
    L4_3 = L4_3 + A1_3
    A0_3[L4_3] = A3_3
  end
  
  L2_2.set = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3
    L3_3 = L4_2
    L3_3 = L3_3 * A2_3
    L3_3 = L3_3 + A1_3
    L3_3 = A0_3[L3_3]
    return L3_3
  end
  
  L2_2.get = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L3_3 = ipairs
    L4_3 = A1_3
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L9_3 = A0_3
      L8_3 = A0_3.set
      L10_3 = L7_3[1]
      L11_3 = L7_3[2]
      L12_3 = A2_3
      L8_3(L9_3, L10_3, L11_3, L12_3)
    end
  end
  
  L2_2.set_cells = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = 1
    L2_3 = A1_2
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = 1
      L6_3 = A0_2
      L7_3 = 1
      for L8_3 = L5_3, L6_3, L7_3 do
        L9_3 = L4_2
        L9_3 = L9_3 * L4_3
        L9_3 = L9_3 + L8_3
        L2_2[L9_3] = -1
      end
    end
  end
  
  L2_2.reset = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L1_3 = "._*123456789abcdefghijklmnopqrsuvwABCDEFG"
    L2_3 = log
    L2_3 = L2_3.info
    L3_3 = "map"
    L4_3 = A0_2
    L5_3 = "x"
    L6_3 = A1_2
    L4_3 = L4_3 .. L5_3 .. L6_3
    L2_3(L3_3, L4_3)
    L2_3 = 1
    L3_3 = A1_2
    L4_3 = 1
    for L5_3 = L2_3, L3_3, L4_3 do
      L6_3 = {}
      L7_3 = 1
      L8_3 = A0_2
      L9_3 = 1
      for L10_3 = L7_3, L8_3, L9_3 do
        L11_3 = assert
        L13_3 = A0_3
        L12_3 = A0_3.get
        L14_3 = L10_3
        L15_3 = L5_3
        L12_3, L13_3, L14_3, L15_3, L16_3, L17_3 = L12_3(L13_3, L14_3, L15_3)
        L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3)
        L11_3 = L11_3 + 3
        L12_3 = table
        L12_3 = L12_3.insert
        L13_3 = L6_3
        L14_3 = string
        L14_3 = L14_3.sub
        L15_3 = L1_3
        L16_3 = L11_3
        L17_3 = L11_3
        L14_3, L15_3, L16_3, L17_3 = L14_3(L15_3, L16_3, L17_3)
        L12_3(L13_3, L14_3, L15_3, L16_3, L17_3)
      end
      L7_3 = L5_3 % 2
      if L7_3 == 0 then
        L7_3 = log
        L7_3 = L7_3.info
        L8_3 = L5_3
        L9_3 = "  "
        L10_3 = table
        L10_3 = L10_3.concat
        L11_3 = L6_3
        L12_3 = " "
        L10_3 = L10_3(L11_3, L12_3)
        L9_3 = L9_3 .. L10_3
        L7_3(L8_3, L9_3)
      else
        L7_3 = log
        L7_3 = L7_3.info
        L8_3 = L5_3
        L9_3 = " "
        L10_3 = table
        L10_3 = L10_3.concat
        L11_3 = L6_3
        L12_3 = " "
        L10_3 = L10_3(L11_3, L12_3)
        L9_3 = L9_3 .. L10_3
        L7_3(L8_3, L9_3)
      end
    end
  end
  
  L2_2.dump = L5_2
  L5_2 = L11_1
  L2_2.validate = L5_2
  return L2_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3[1]
    L3_3 = A1_3[1]
    if L2_3 == L3_3 then
      L2_3 = A0_3[2]
      L3_3 = A1_3[2]
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3[1]
    L3_3 = A1_3[1]
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2[1]
    L10_2 = ":"
    L11_2 = L6_2[2]
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = L1_2
  L4_2 = ";"
  return L2_2(L3_2, L4_2)
end

L5_1.pack_cells = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2
  L4_2 = "%d+:%d+"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "(%d+):(%d+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = {}
    L11_2 = tonumber
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L12_2 = tonumber
    L13_2 = L7_2
    L12_2, L13_2 = L12_2(L13_2)
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L5_1.unpack_cells = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 + 1
  L2_2 = L2_2 % 2
  L2_2 = L2_2 * 0.5
  L2_2 = A0_2 + L2_2
  return L2_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2[1]
    L8_2 = L13_1
    L9_2 = L6_2[1]
    L10_2 = L6_2[2]
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2 + L8_2
    L1_2[1] = L7_2
    L7_2 = L1_2[2]
    L8_2 = L6_2[2]
    L7_2 = L7_2 + L8_2
    L1_2[2] = L7_2
  end
  L2_2 = L1_2[1]
  L3_2 = #A0_2
  L2_2 = L2_2 / L3_2
  L1_2[1] = L2_2
  L2_2 = L1_2[2]
  L3_2 = #A0_2
  L2_2 = L2_2 / L3_2
  L1_2[2] = L2_2
  return L1_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1
  L3_2 = A1_2[1]
  L4_2 = A1_2[2]
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2[2]
  L4_2 = A1_2[2]
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 ^ 2
  L3_2 = L3_2 * 0.75
  L4_2 = A0_2[1]
  L4_2 = L4_2 - L2_2
  L4_2 = L4_2 ^ 2
  L3_2 = L3_2 + L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2 * 1000
  L5_2 = L5_2 + 0.5
  return L4_2(L5_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = A1_2 % 2
  L4_2 = L4_2 == 0
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L3_2
  L9_2 = {}
  L10_2 = L5_2
  L11_2 = L6_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2(L8_2, L9_2)
  while true do
    L5_2 = L5_2 + 2
    L8_2 = A0_2
    L7_2 = A0_2.get
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L3_2
      L9_2 = {}
      L10_2 = L5_2
      L11_2 = L6_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L7_2(L8_2, L9_2)
    else
      L6_2 = L6_2 + 2
      L4_2 = not L4_2
      if L4_2 then
        L7_2 = 2
        if L7_2 then
          goto lbl_41
          L5_2 = L7_2 or L5_2
        end
      end
      L5_2 = 1
      ::lbl_41::
      L8_2 = A0_2
      L7_2 = A0_2.get
      L9_2 = L5_2
      L10_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L3_2
        L9_2 = {}
        L10_2 = L5_2
        L11_2 = L6_2
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L7_2(L8_2, L9_2)
      else
        break
      end
    end
  end
  return L3_2
end

L17_1 = L0_1.class
L17_1 = L17_1()

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.rand = A2_2
  L3_2 = L3_1.spaceport_map_height
  A0_2.height = L3_2
  L3_2 = A1_2.map_size
  A0_2.width = L3_2
  L3_2 = A1_2.opponents
  L3_2 = #L3_2
  A0_2.opponent_amount = L3_2
  L3_2 = A0_2.height
  L4_2 = A0_2.width
  L3_2 = L3_2 * L4_2
  A0_2.free_cells = L3_2
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.check_size
  L1_2(L2_2)
  L1_2 = A0_2.height
  L2_2 = A0_2.width
  L1_2 = L1_2 * L2_2
  A0_2.free_cells = L1_2
  L1_2 = {}
  A0_2.groups = L1_2
  L1_2 = L12_1
  L2_2 = A0_2.width
  L3_2 = A0_2.height
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.grid = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.choose_first_pack
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_first_cells
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_first_pairs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.distribute_left_cells
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.sort_areas
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.grid
  L4_2 = L2_2
  return L3_2, L4_2
end

L17_1.generate = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.height
  L3_2 = L3_2 * 0.5
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.width
  L2_2 = L2_2 * L3_2
  L2_2 = L2_2 * 0.5
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = A0_2.opponent_amount
  L3_2 = L3_2 + 1
  L3_2 = L1_2 >= L3_2
  L2_2(L3_2)
end

L17_1.check_size = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = 1
  L4_2 = 1
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = {}
  L4_2 = 1
  L5_2 = 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = 2
  L6_2 = 1
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = 2
  L7_2 = 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = A0_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.random_element
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L16_1
  L4_2 = A0_2.grid
  L5_2 = L2_2[1]
  L6_2 = L2_2[2]
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  return L3_2
end

L17_1.choose_first_pack = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = 0
  L3_2 = A0_2.opponent_amount
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = #A1_2
    L7_2 = A0_2.rand
    L8_2 = L7_2
    L7_2 = L7_2.random
    L9_2 = 1
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = A1_2[L7_2]
    L9_2 = A0_2.groups
    L10_2 = {}
    L11_2 = L8_2
    L10_2[1] = L11_2
    L9_2[L5_2] = L10_2
    L9_2 = A0_2.grid
    L10_2 = L9_2
    L9_2 = L9_2.set
    L11_2 = L8_2[1]
    L12_2 = L8_2[2]
    L13_2 = L5_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = table
    L9_2 = L9_2.remove
    L10_2 = A1_2
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.free_cells
    L9_2 = L9_2 - 1
    A0_2.free_cells = L9_2
  end
end

L17_1.set_first_cells = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = 0
  L2_2 = A0_2.opponent_amount
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.groups
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2[1]
    L6_2 = A0_2.rand
    L7_2 = L6_2
    L6_2 = L6_2.random
    L8_2 = 1
    L9_2 = 6
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = 1
    L8_2 = 6
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L8_1
      L12_2 = L5_2
      L13_2 = L5_2[2]
      L13_2 = L13_2 % 2
      L13_2 = 2 - L13_2
      L13_2 = L6_1[L13_2]
      L14_2 = L6_2 + L10_2
      L14_2 = L14_2 % 6
      L14_2 = L14_2 + 1
      L13_2 = L13_2[L14_2]
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = A0_2.grid
      L13_2 = L12_2
      L12_2 = L12_2.get
      L14_2 = L11_2[1]
      L15_2 = L11_2[2]
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 and L12_2 < 0 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.groups
        L14_2 = L14_2[L4_2]
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
        L13_2 = A0_2.grid
        L14_2 = L13_2
        L13_2 = L13_2.set
        L15_2 = L11_2[1]
        L16_2 = L11_2[2]
        L17_2 = L4_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
        L13_2 = A0_2.free_cells
        L13_2 = L13_2 - 1
        A0_2.free_cells = L13_2
        break
      end
    end
  end
  L1_2 = 0
  L2_2 = A0_2.opponent_amount
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.groups
    L5_2 = L5_2[L4_2]
    L5_2 = #L5_2
    if L5_2 < 2 then
      L5_2 = A0_2.groups
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2[1]
      L6_2 = A0_2.rand
      L7_2 = L6_2
      L6_2 = L6_2.random
      L8_2 = 1
      L9_2 = 6
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = 1
      L8_2 = 6
      L9_2 = 1
      for L10_2 = L7_2, L8_2, L9_2 do
        L11_2 = L8_1
        L12_2 = L5_2
        L13_2 = L5_2[2]
        L13_2 = L13_2 % 2
        L13_2 = 2 - L13_2
        L13_2 = L6_1[L13_2]
        L14_2 = L6_2 + L10_2
        L14_2 = L14_2 % 6
        L14_2 = L14_2 + 1
        L13_2 = L13_2[L14_2]
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = A0_2.grid
        L13_2 = L12_2
        L12_2 = L12_2.get
        L14_2 = L11_2[1]
        L15_2 = L11_2[2]
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if L12_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.groups
          L14_2 = L14_2[L4_2]
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
          L13_2 = A0_2.grid
          L14_2 = L13_2
          L13_2 = L13_2.set
          L15_2 = L11_2[1]
          L16_2 = L11_2[2]
          L17_2 = L4_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
          L13_2 = table
          L13_2 = L13_2.remove
          L14_2 = A0_2.groups
          L14_2 = L14_2[L12_2]
          L15_2 = 2
          L13_2(L14_2, L15_2)
          L13_2 = A0_2.groups
          L13_2 = L13_2[L12_2]
          L13_2 = L13_2[1]
          L14_2 = A0_2.rand
          L15_2 = L14_2
          L14_2 = L14_2.random
          L16_2 = 1
          L17_2 = 6
          L14_2 = L14_2(L15_2, L16_2, L17_2)
          L15_2 = 1
          L16_2 = 6
          L17_2 = 1
          for L18_2 = L15_2, L16_2, L17_2 do
            L19_2 = L8_1
            L20_2 = L13_2
            L21_2 = L13_2[2]
            L21_2 = L21_2 % 2
            L21_2 = 2 - L21_2
            L21_2 = L6_1[L21_2]
            L22_2 = L14_2 + L18_2
            L22_2 = L22_2 % 6
            L22_2 = L22_2 + 1
            L21_2 = L21_2[L22_2]
            L19_2 = L19_2(L20_2, L21_2)
            L20_2 = A0_2.grid
            L21_2 = L20_2
            L20_2 = L20_2.get
            L22_2 = L19_2[1]
            L23_2 = L19_2[2]
            L20_2 = L20_2(L21_2, L22_2, L23_2)
            if L20_2 and L20_2 < 0 then
              L21_2 = table
              L21_2 = L21_2.insert
              L22_2 = A0_2.groups
              L22_2 = L22_2[L12_2]
              L23_2 = L19_2
              L21_2(L22_2, L23_2)
              L21_2 = A0_2.grid
              L22_2 = L21_2
              L21_2 = L21_2.set
              L23_2 = L19_2[1]
              L24_2 = L19_2[2]
              L25_2 = L12_2
              L21_2(L22_2, L23_2, L24_2, L25_2)
              L21_2 = A0_2.free_cells
              L21_2 = L21_2 - 1
              A0_2.free_cells = L21_2
            end
          end
        end
      end
    end
  end
end

L17_1.set_first_pairs = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  while true do
    L1_2 = A0_2.free_cells
    if not (0 < L1_2) then
      break
    end
    L1_2 = {}
    L2_2 = 1
    L3_2 = A0_2.height
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = 1
      L7_2 = A0_2.width
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = A0_2.grid
        L11_2 = L10_2
        L10_2 = L10_2.get
        L12_2 = L9_2
        L13_2 = L5_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if L10_2 < 0 then
          L11_2 = {}
          L12_2 = 1
          L13_2 = 6
          L14_2 = 1
          for L15_2 = L12_2, L13_2, L14_2 do
            L16_2 = L8_1
            L17_2 = {}
            L18_2 = L9_2
            L19_2 = L5_2
            L17_2[1] = L18_2
            L17_2[2] = L19_2
            L18_2 = L5_2 % 2
            L18_2 = 2 - L18_2
            L18_2 = L6_1[L18_2]
            L18_2 = L18_2[L15_2]
            L16_2 = L16_2(L17_2, L18_2)
            L17_2 = A0_2.grid
            L18_2 = L17_2
            L17_2 = L17_2.get
            L19_2 = L16_2[1]
            L20_2 = L16_2[2]
            L17_2 = L17_2(L18_2, L19_2, L20_2)
            if L17_2 and 0 <= L17_2 then
              L18_2 = L11_2[L17_2]
              if not L18_2 then
                L18_2 = 0
              end
              L18_2 = L18_2 + 1
              L11_2[L17_2] = L18_2
            end
          end
          L12_2 = next
          L13_2 = L11_2
          L12_2 = L12_2(L13_2)
          if L12_2 then
            L12_2 = nil
            L13_2 = nil
            L14_2 = pairs
            L15_2 = L11_2
            L14_2, L15_2, L16_2 = L14_2(L15_2)
            for L17_2, L18_2 in L14_2, L15_2, L16_2 do
              if L12_2 then
                L19_2 = L12_2.value
                if L18_2 > L19_2 then
                  L19_2 = {}
                  L20_2 = {}
                  L21_2 = L17_2
                  L20_2[1] = L21_2
                  L19_2.keys = L20_2
                  L19_2.value = L18_2
                  L12_2 = L19_2
                else
                  L19_2 = L12_2.value
                  if L18_2 == L19_2 then
                    L19_2 = table
                    L19_2 = L19_2.insert
                    L20_2 = L12_2.keys
                    L21_2 = L17_2
                    L19_2(L20_2, L21_2)
                  end
                end
              else
                L19_2 = {}
                L20_2 = {}
                L21_2 = L17_2
                L20_2[1] = L21_2
                L19_2.keys = L20_2
                L19_2.value = L18_2
                L12_2 = L19_2
              end
            end
            L14_2 = L12_2.keys
            L14_2 = #L14_2
            if L14_2 == 1 then
              L14_2 = L12_2.keys
              L13_2 = L14_2[1]
            else
              L14_2 = table
              L14_2 = L14_2.sort
              L15_2 = L12_2.keys
              
              function L16_2(A0_3, A1_3)
                local L2_3
                L2_3 = A0_3 < A1_3
                return L2_3
              end
              
              L14_2(L15_2, L16_2)
              L14_2 = A0_2.rand
              L15_2 = L14_2
              L14_2 = L14_2.random_element
              L16_2 = L12_2.keys
              L14_2 = L14_2(L15_2, L16_2)
              L13_2 = L14_2
            end
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = L1_2
            L16_2 = {}
            L16_2.group = L13_2
            L17_2 = {}
            L18_2 = L9_2
            L19_2 = L5_2
            L17_2[1] = L18_2
            L17_2[2] = L19_2
            L16_2.cell = L17_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.groups
      L9_2 = L6_2.group
      L8_2 = L8_2[L9_2]
      L9_2 = L6_2.cell
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.grid
      L8_2 = L7_2
      L7_2 = L7_2.set
      L9_2 = L6_2.cell
      L9_2 = L9_2[1]
      L10_2 = L6_2.cell
      L10_2 = L10_2[2]
      L11_2 = L6_2.group
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = A0_2.free_cells
      L7_2 = L7_2 - 1
      A0_2.free_cells = L7_2
    end
  end
end

L17_1.distribute_left_cells = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = 1
  L5_2 = 1
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = 1
  L6_2 = A0_2.height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = A0_2.width
  L7_2 = 1
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A0_2.width
  L8_2 = A0_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L3_2 = A0_2.rand
  L4_2 = L3_2
  L3_2 = L3_2.random_element
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.grid
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = L3_2[1]
  L7_2 = L3_2[2]
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L1_2[1] = L4_2
  L5_2 = {}
  L5_2[L4_2] = true
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2.groups
  L8_2 = L8_2[L4_2]
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = 1
  while true do
    L8_2 = #L1_2
    L9_2 = A0_2.opponent_amount
    L9_2 = L9_2 + 1
    if not (L8_2 < L9_2) then
      break
    end
    L7_2 = L7_2 + 1
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L6_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = 1
      L15_2 = 6
      L16_2 = 1
      for L17_2 = L14_2, L15_2, L16_2 do
        L18_2 = L8_1
        L19_2 = L13_2
        L20_2 = L13_2[2]
        L20_2 = L20_2 % 2
        L20_2 = 2 - L20_2
        L20_2 = L6_1[L20_2]
        L20_2 = L20_2[L17_2]
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = A0_2.grid
        L20_2 = L19_2
        L19_2 = L19_2.get
        L21_2 = L18_2[1]
        L22_2 = L18_2[2]
        L19_2 = L19_2(L20_2, L21_2, L22_2)
        if L19_2 then
          L20_2 = L5_2[L19_2]
          if not L20_2 then
            L5_2[L19_2] = true
            L20_2 = table
            L20_2 = L20_2.insert
            L21_2 = L8_2
            L22_2 = L19_2
            L20_2(L21_2, L22_2)
          end
        end
      end
    end
    L9_2 = {}
    L6_2 = L9_2
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = #L1_2
      L14_2 = L14_2 + 1
      L1_2[L14_2] = L13_2
      L14_2 = ipairs
      L15_2 = A0_2.groups
      L15_2 = L15_2[L13_2]
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L6_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
    end
  end
  L8_2 = {}
  L9_2 = 0
  L10_2 = A0_2.opponent_amount
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = A0_2.groups
    L14_2 = L12_2 + 1
    L14_2 = L1_2[L14_2]
    L13_2 = L13_2[L14_2]
    L8_2[L12_2] = L13_2
  end
  return L8_2
end

L17_1.sort_areas = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.remove_key
  L5_2 = "spaceport_map"
  L3_2(L4_2, L5_2)
  L3_2 = L4_1
  L4_2 = L2_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.rand32
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L4_2 = L1_1.spaceport_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L6_2 = A0_2
  L5_2 = A0_2._create_map
  L7_2 = L4_2
  L8_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.spaceport
  L7_2.level = A1_2
  L7_2 = L0_1.copy_list
  L8_2 = L4_2.opponents
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.sort_opponents
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2[0]
  L9_2 = L5_1.pack_cells
  L10_2 = L6_2[0]
  L9_2 = L9_2(L10_2)
  L8_2.cells = L9_2
  L9_2 = L5_2
  L8_2 = L5_2.set_cells
  L10_2 = L6_2[0]
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.opponent_id
    L13_2 = A0_2[L13_2]
    L14_2 = L5_1.pack_cells
    L15_2 = L6_2[L11_2]
    L14_2 = L14_2(L15_2)
    L13_2.cells = L14_2
    L13_2 = L12_2.opponent_id
    L13_2 = A0_2[L13_2]
    L14_2 = L3_1.hex_state
    L14_2 = L14_2.not_conquered
    L13_2.state = L14_2
    L14_2 = L5_2
    L13_2 = L5_2.set_cells
    L15_2 = L6_2[L11_2]
    L16_2 = L7_2[L11_2]
    L16_2 = L16_2.opponent_id
    L13_2(L14_2, L15_2, L16_2)
  end
  L8_2 = L1_1.spaceport_map_hexes
  L8_2 = L8_2.by_y
  L8_2 = L8_2[1]
  L8_2 = L8_2.row
  L8_2 = #L8_2
  L9_2 = L4_2.map_size
  L8_2 = L8_2 - L9_2
  L9_2 = A0_2.root
  L9_2 = L9_2.user
  L9_2 = L9_2.spaceport
  L11_2 = L3_2
  L10_2 = L3_2.random
  L12_2 = 0
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.map_offset = L10_2
  L10_2 = L5_2
  L9_2 = L5_2.dump
  L9_2(L10_2)
end

L5_1.create_map = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2._create_map
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = 0
  L6_2 = A1_2.opponents
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L3_2
    L9_2 = L3_2.set_cells
    L11_2 = L4_2[L8_2]
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  return L3_2
end

L5_1.create_grid = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.opponent_team_power_from
    L3_3 = A1_3.opponent_team_power_from
    if L2_3 == L3_3 then
      L2_3 = A0_3.opponent_team_power_to
      L3_3 = A1_3.opponent_team_power_to
      if L2_3 == L3_3 then
        L2_3 = A0_3.opponent_id
        L3_3 = A1_3.opponent_id
        L2_3 = L2_3 < L3_3
        return L2_3
      else
        L2_3 = A0_3.opponent_team_power_to
        L3_3 = A1_3.opponent_team_power_to
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    else
      L2_3 = A0_3.opponent_team_power_from
      L3_3 = A1_3.opponent_team_power_from
      L2_3 = L2_3 < L3_3
      return L2_3
    end
  end
  
  L2_2(L3_2, L4_2)
end

L5_1.sort_opponents = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L17_1
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.generate
  return L4_2(L5_2)
end

L5_1._create_map = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2[A1_2]
  L2_2 = L2_2.cells
  L3_2 = L5_1.unpack_cells
  L4_2 = L2_2
  return L3_2(L4_2)
end

L5_1.get_cells = L18_1
L5_1.create_empty_map = L12_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.spaceport_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L2_2 = L2_2.level
  L1_2 = L1_2[L2_2]
  L2_2 = L3_1.spaceport_map_height
  L3_2 = L1_2.map_size
  L4_2 = L12_1
  L5_2 = L3_2
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L1_2.opponents
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L4_2
    L9_2 = L4_2.set_cells
    L12_2 = A0_2
    L11_2 = A0_2.get_cells
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.set_cells
  L8_2 = A0_2
  L7_2 = A0_2.get_cells
  L9_2 = 0
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end

L5_1.get_grid = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2[A1_2]
  L3_2.state = A2_2
end

L5_1.set_state = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_state
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 == A2_2
  return L3_2
end

L5_1.check_state = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  if A1_2 == 0 then
    L2_2 = L3_1.hex_state
    L2_2 = L2_2.conquered
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A0_2[A1_2]
  L2_2 = L2_2.state
  ::lbl_9::
  return L2_2
end

L5_1.get_state = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_state
  L4_2 = A1_2
  L5_2 = L3_1.hex_state
  L5_2 = L5_2.conquered
  return L2_2(L3_2, L4_2, L5_2)
end

L5_1.check_neighbour = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2
  L3_2 = A0_2.check_state
  L5_2 = A1_2
  L6_2 = L3_1.hex_state
  L6_2 = L6_2.conquered
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_grid
    L3_2 = L3_2(L4_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_cells
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = 1
    L11_2 = L6_1[1]
    L11_2 = #L11_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = L8_1
      L15_2 = L9_2
      L16_2 = L9_2[2]
      L16_2 = L16_2 % 2
      L16_2 = 2 - L16_2
      L16_2 = L6_1[L16_2]
      L16_2 = L16_2[L13_2]
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L3_2
      L15_2 = L3_2.get
      L17_2 = L14_2[1]
      L18_2 = L14_2[2]
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      if L15_2 and L15_2 ~= A1_2 then
        if L15_2 ~= 0 then
          L17_2 = A0_2
          L16_2 = A0_2.check_neighbour
          L18_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2)
          if not L16_2 then
            goto lbl_51
          end
        end
        L16_2 = true
        return L16_2
      end
      ::lbl_51::
    end
  end
  L5_2 = false
  return L5_2
end

L5_1.opponent_available = L18_1
return L5_1
