local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "cjson"
L1_1 = L1_1(L2_1)

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = nil
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.find
  L7_2 = "="
  L8_2 = 1
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.sub
  L8_2 = L5_2 + 1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2 = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.sub
  L8_2 = 1
  L9_2 = L5_2 - 1
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L1_2 = L6_2
  L8_2 = L6_2
  L7_2 = L6_2.find
  L9_2 = "/"
  L10_2 = 1
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L9_2 = L6_2
    L8_2 = L6_2.sub
    L10_2 = 1
    L11_2 = L7_2 - 1
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L1_2 = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.sub
    L10_2 = L7_2 + 1
    L8_2 = L8_2(L9_2, L10_2)
    L2_2 = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.find
    L10_2 = "/"
    L11_2 = L7_2 + 1
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L10_2 = L6_2
      L9_2 = L6_2.sub
      L11_2 = L7_2 + 1
      L12_2 = L8_2 - 1
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L2_2 = L9_2
      L10_2 = L6_2
      L9_2 = L6_2.sub
      L11_2 = L8_2 + 1
      L9_2 = L9_2(L10_2, L11_2)
      L3_2 = L9_2
    end
  end
  L8_2 = L1_2
  L9_2 = L2_2
  L10_2 = L3_2
  L11_2 = tonumber
  L12_2 = L4_2
  L11_2 = L11_2(L12_2)
  if not L11_2 then
    L11_2 = L4_2
  end
  return L8_2, L9_2, L10_2, L11_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = tostring
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = "/"
  L5_2 = tostring
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = "/"
  L7_2 = tostring
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2
  return L3_2
end

L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A0_2.changes = L2_2
  if A1_2 then
    L2_2 = type
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 == "string" then
      L2_2 = L1_1.decode
      L3_2 = A1_2
      L2_2 = L2_2(L3_2)
      A0_2.root = L2_2
    else
      L2_2 = type
      L3_2 = A1_2
      L2_2 = L2_2(L3_2)
      if L2_2 == "table" then
        L2_2 = L0_1.copy
        L3_2 = A1_2
        L2_2 = L2_2(L3_2)
        A0_2.root = L2_2
      else
        L2_2 = error
        L3_2 = "unexpected argument type"
        L2_2(L3_2)
      end
    end
  else
    L2_2 = {}
    A0_2.root = L2_2
  end
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.encode
  L2_2 = A0_2.root
  L3_2 = nil
  L4_2 = true
  return L1_2(L2_2, L3_2, L4_2)
end

L4_1.json = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = assert
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 == "string"
  L4_2(L5_2)
  L4_2 = tostring
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A2_2 = L4_2
  L4_2 = assert
  L5_2 = type
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 == "string"
  L4_2(L5_2)
  L4_2 = tostring
  L5_2 = A3_2
  L4_2 = L4_2(L5_2)
  A3_2 = L4_2
  L4_2 = assert
  L5_2 = type
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 == "string"
  L4_2(L5_2)
  L4_2 = A0_2.root
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L5_2 = L4_2[A2_2]
    if L5_2 then
      L6_2 = L5_2[A3_2]
      if not L6_2 then
        L6_2 = 0
      end
      return L6_2
    end
  end
  L5_2 = 0
  return L5_2
end

L4_1.get = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = assert
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 == "string"
  L4_2(L5_2)
  if A1_2 and A2_2 and A3_2 then
    L4_2 = tostring
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    A2_2 = L4_2
    L4_2 = assert
    L5_2 = type
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = tostring
    L5_2 = A3_2
    L4_2 = L4_2(L5_2)
    A3_2 = L4_2
    L4_2 = assert
    L5_2 = type
    L6_2 = A3_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = A0_2.root
    L4_2 = L4_2[A1_2]
    if L4_2 then
      L5_2 = L4_2[A2_2]
      if L5_2 then
        L6_2 = L5_2[A3_2]
        if L6_2 then
          L6_2 = true
          return L6_2
        end
      end
    end
  elseif A1_2 and A2_2 then
    L4_2 = tostring
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    A2_2 = L4_2
    L4_2 = assert
    L5_2 = type
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = A0_2.root
    L4_2 = L4_2[A1_2]
    if L4_2 then
      L5_2 = L4_2[A2_2]
      if L5_2 then
        L6_2 = true
        return L6_2
      end
    end
  elseif A1_2 then
    L4_2 = A0_2.root
    L4_2 = L4_2[A1_2]
    if L4_2 then
      L5_2 = true
      return L5_2
    end
  end
  L4_2 = false
  return L4_2
end

L4_1.exists_key = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = assert
  L7_2 = type
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 == "string"
  L6_2(L7_2)
  L6_2 = tostring
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  A2_2 = L6_2
  L6_2 = assert
  L7_2 = type
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 == "string"
  L6_2(L7_2)
  L6_2 = tostring
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  A3_2 = L6_2
  L6_2 = assert
  L7_2 = type
  L8_2 = A3_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 == "string"
  L6_2(L7_2)
  L6_2 = tonumber
  L7_2 = A4_2
  L6_2 = L6_2(L7_2)
  if L6_2 ~= 0 and A4_2 ~= "" then
    if not A5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.save_initial_value
      L8_2 = A1_2
      L9_2 = A2_2
      L10_2 = A3_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A0_2.root
    L6_2 = L6_2[A1_2]
    if not L6_2 then
      L7_2 = {}
      L6_2 = L7_2
      L7_2 = A0_2.root
      L7_2[A1_2] = L6_2
    end
    L7_2 = L6_2[A2_2]
    if not L7_2 then
      L8_2 = {}
      L7_2 = L8_2
      L6_2[A2_2] = L7_2
    end
    L7_2[A3_2] = A4_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.remove_key
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L4_1.set = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = assert
  L6_2 = type
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 == "string"
  L5_2(L6_2)
  if not A4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.save_initial_value
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  if A1_2 and A2_2 and A3_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2[A1_2]
    if L5_2 then
      L6_2 = tostring
      L7_2 = A2_2
      L6_2 = L6_2(L7_2)
      L6_2 = L5_2[L6_2]
      if L6_2 then
        L7_2 = tostring
        L8_2 = A3_2
        L7_2 = L7_2(L8_2)
        L6_2[L7_2] = nil
        L7_2 = next
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        if L7_2 == nil then
          L7_2 = tostring
          L8_2 = A2_2
          L7_2 = L7_2(L8_2)
          L5_2[L7_2] = nil
          L7_2 = next
          L8_2 = L5_2
          L7_2 = L7_2(L8_2)
          if L7_2 == nil then
            L7_2 = A0_2.root
            L7_2[A1_2] = nil
          end
        end
      end
    end
  elseif A1_2 and A2_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2[A1_2]
    if L5_2 then
      L6_2 = tostring
      L7_2 = A2_2
      L6_2 = L6_2(L7_2)
      L5_2[L6_2] = nil
      L6_2 = next
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      if L6_2 == nil then
        L6_2 = A0_2.root
        L6_2[A1_2] = nil
      end
    end
  elseif A1_2 then
    L5_2 = A0_2.root
    L5_2[A1_2] = nil
  end
end

L4_1.remove_key = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A3_2 then
    A3_2 = -1
  end
  L4_2 = A0_2.root
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  if A1_2 then
    L5_2 = tostring
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2[L5_2]
  end
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  if A2_2 then
    L5_2 = tostring
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2[L5_2]
  end
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = {}
  L6_2 = pairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  L6_2(L7_2)
  if A3_2 ~= -1 then
    L6_2 = A3_2 + 1
    L6_2 = L5_2[L6_2]
    return L6_2
  end
  return L5_2
end

L4_1.get_key = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if not A1_2 then
    L4_2 = pairs
    L5_2 = A0_2.root
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.save_initial_value
      L11_2 = L7_2
      L12_2 = A2_2
      L13_2 = A3_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  elseif not A2_2 then
    L4_2 = assert
    L5_2 = type
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = A0_2.root
    L5_2 = tostring
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = pairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = A0_2
        L10_2 = A0_2.save_initial_value
        L12_2 = A1_2
        L13_2 = L8_2
        L14_2 = A3_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    else
      L6_2 = A0_2
      L5_2 = A0_2.save_initial_value
      L7_2 = A1_2
      L8_2 = "."
      L9_2 = A3_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  elseif not A3_2 then
    L4_2 = assert
    L5_2 = type
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = A0_2.root
    L4_2 = L4_2[A1_2]
    if L4_2 then
      L5_2 = tostring
      L6_2 = A2_2
      L5_2 = L5_2(L6_2)
      L5_2 = L4_2[L5_2]
      if L5_2 then
        L6_2 = pairs
        L7_2 = L5_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L12_2 = A0_2
          L11_2 = A0_2.save_initial_value
          L13_2 = A1_2
          L14_2 = A2_2
          L15_2 = L9_2
          L11_2(L12_2, L13_2, L14_2, L15_2)
        end
      else
        L7_2 = A0_2
        L6_2 = A0_2.save_initial_value
        L8_2 = A1_2
        L9_2 = A2_2
        L10_2 = "."
        L6_2(L7_2, L8_2, L9_2, L10_2)
      end
    else
      L6_2 = A0_2
      L5_2 = A0_2.save_initial_value
      L7_2 = A1_2
      L8_2 = "."
      L9_2 = "."
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  else
    L4_2 = assert
    L5_2 = type
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "string"
    L4_2(L5_2)
    L4_2 = L3_1
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2.changes
    L5_2 = L5_2[L4_2]
    if L5_2 then
      return
    end
    L6_2 = A0_2
    L5_2 = A0_2.get
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = A0_2.changes
    L7_2 = {}
    L8_2 = {}
    L9_2 = tostring
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    L10_2 = tostring
    L11_2 = A2_2
    L10_2 = L10_2(L11_2)
    L11_2 = tostring
    L12_2 = A3_2
    L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2)
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L8_2[5] = L13_2
    L8_2[6] = L14_2
    L8_2[7] = L15_2
    L7_2.path = L8_2
    L7_2.old = L5_2
    L6_2[L4_2] = L7_2
  end
end

L4_1.save_initial_value = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.changes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get
    L9_2 = table
    L9_2 = L9_2.unpack
    L10_2 = L6_2.path
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = L6_2.old
    if L7_2 ~= L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L5_2
      L11_2 = "="
      L12_2 = tostring
      L13_2 = L7_2
      L12_2 = L12_2(L13_2)
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = L1_2
  L4_2 = ","
  return L2_2(L3_2, L4_2)
end

L4_1.get_changes = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.changes
  return L1_2
end

L4_1.get_raw_changes = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.changes = L1_2
end

L4_1.commit = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = pairs
  L2_2 = A0_2.changes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.unpack
    L7_2 = L5_2.path
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L10_2 = A0_2
    L9_2 = A0_2.set
    L11_2 = L6_2
    L12_2 = L7_2
    L13_2 = L8_2
    L14_2 = L5_2.old
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L1_2 = {}
  A0_2.changes = L1_2
end

L4_1.rollback = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L5_2 = 0
  end
  L7_2 = A0_2
  L6_2 = A0_2.set
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = L5_2 + A4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L4_1.add = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L5_2 - A4_2
  if L6_2 < 0 then
    L6_2 = error
    L7_2 = {}
    L7_2.code = "insufficient_resource"
    L7_2.text = "subtract failed"
    L8_2 = debug
    L8_2 = L8_2.traceback
    L9_2 = nil
    L10_2 = 2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.backtrace = L8_2
    L8_2 = {}
    L9_2 = L3_1
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = A3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L8_2.path = L9_2
    L8_2.required = A4_2
    L8_2.have = L5_2
    L7_2.data = L8_2
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.set
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = L5_2 - A4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L4_1.subtract = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.set
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = L5_2 * A4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L4_1.multiply = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.set
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L5_2 / A4_2
  L11_2, L12_2 = L11_2(L12_2)
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L4_1.divide = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = assert
  L6_2 = A1_2
  L5_2(L6_2)
  L5_2 = assert
  L6_2 = A2_2
  L5_2(L6_2)
  L5_2 = assert
  L6_2 = A3_2
  L5_2(L6_2)
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.remove_key
  L7_2 = A3_2
  L8_2 = A4_2
  L9_2 = nil
  L10_2 = false
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_key
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = -1
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.set
    L13_2 = A3_2
    L14_2 = A4_2
    L15_2 = L10_2
    L17_2 = A0_2
    L16_2 = A0_2.get
    L18_2 = A1_2
    L19_2 = A2_2
    L20_2 = L10_2
    L16_2, L17_2, L18_2, L19_2, L20_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
end

L4_1.copy_node2 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L1_1.decode
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
  end
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "data_storage:apply_updates"
  L4_2 = L0_1.tostring
  L5_2 = A1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.remove_key
    L9_2 = L5_2
    L10_2 = nil
    L11_2 = nil
    L12_2 = true
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = type
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      if L12_2 == "table" then
        L12_2 = pairs
        L13_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = log
          L17_2 = L17_2.debug
          L18_2 = "set "
          L19_2 = L5_2
          L20_2 = "/"
          L21_2 = L10_2
          L22_2 = "/"
          L23_2 = L15_2
          L24_2 = "="
          L25_2 = L16_2
          L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2
          L17_2(L18_2)
          L18_2 = A0_2
          L17_2 = A0_2.set
          L19_2 = L5_2
          L20_2 = L10_2
          L21_2 = L15_2
          L22_2 = L16_2
          L23_2 = true
          L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        end
      end
    end
  end
end

L4_1.apply_updates = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = nil
  L5_2 = nil
  while true do
    L7_2 = A1_2
    L6_2 = A1_2.find
    L8_2 = ","
    L9_2 = L3_2
    L10_2 = true
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L7_2
    L4_2 = L6_2
    if L4_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L9_2 = A1_2
      L8_2 = A1_2.sub
      L10_2 = L3_2
      L11_2 = L4_2 - 1
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L8_2(L9_2, L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L3_2 = L5_2 + 1
    else
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L2_2
      L9_2 = A1_2
      L8_2 = A1_2.sub
      L10_2 = L3_2
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L8_2(L9_2, L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      break
    end
  end
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1
    L12_2 = L10_2
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
    L15_2 = tonumber
    L16_2 = L14_2
    L15_2 = L15_2(L16_2)
    if L15_2 ~= 0 then
      L16_2 = A0_2
      L15_2 = A0_2.set
      L17_2 = L11_2
      L18_2 = L12_2
      L19_2 = L13_2
      L20_2 = L14_2
      L21_2 = true
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L15_2 = log
      L15_2 = L15_2.debug
      L16_2 = "set "
      L17_2 = L11_2
      L18_2 = "/"
      L19_2 = L12_2
      L20_2 = "/"
      L21_2 = L13_2
      L22_2 = "="
      L23_2 = L14_2
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2
      L15_2(L16_2)
    else
      L16_2 = A0_2
      L15_2 = A0_2.remove_key
      L17_2 = L11_2
      L18_2 = L12_2
      L19_2 = L13_2
      L20_2 = true
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = log
      L15_2 = L15_2.debug
      L16_2 = "remove_key "
      L17_2 = L11_2
      L18_2 = "/"
      L19_2 = tostring
      L20_2 = L12_2
      L19_2 = L19_2(L20_2)
      L20_2 = "/"
      L21_2 = tostring
      L22_2 = L13_2
      L21_2 = L21_2(L22_2)
      L22_2 = "="
      L23_2 = L14_2
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2
      L15_2(L16_2)
    end
  end
end

L4_1.apply_changes = L5_1
return L4_1
