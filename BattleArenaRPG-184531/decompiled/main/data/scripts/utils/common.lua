local L0_1, L1_1, L2_1, L3_1
L0_1 = {}

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2[1]
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= 1 then
      L1_2[L5_2] = L6_2
    end
  end
  return L1_2
end

L0_1.new = L1_1

function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = coroutine
  L1_2 = L1_2.yield
  L2_2 = A0_2
  return L1_2(L2_2)
end

L0_1.pause = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = {}
  end
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L1_2[L6_2] = L7_2
  end
  L3_2 = L1_2
  L4_2 = {}
  L4_2[L1_2] = true
  L1_2.is_a = L4_2
  L1_2.__index = L3_2
  L3_2 = pairs
  L4_2 = L2_2.is_a
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L1_2.is_a
    L7_2[L6_2] = true
  end
  L3_2 = L1_2.is_a
  L3_2[L2_2] = true
  L1_2.baseclass = L2_2
  L3_2 = setmetatable
  L4_2 = L1_2
  L5_2 = {}
  
  function L6_2(A0_3, ...)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = setmetatable
    L2_3 = {}
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3._init
    if L2_3 then
      L3_3 = L2_3
      L4_3 = L1_3
      L5_3 = ...
      L3_3(L4_3, L5_3)
    end
    return L1_3
  end
  
  L5_2.__call = L6_2
  L3_2(L4_2, L5_2)
  return L1_2
end

L0_1.class = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    A0_2[L6_2] = nil
  end
end

L0_1.clear_fields = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    A0_2[L5_2] = L6_2
  end
  return A0_2
end

L0_1.extend = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  return L2_2
end

L0_1.extend_list = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = UTF8
  L2_2 = L2_2.GetChar
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  while true do
    L3_2 = #L2_2
    if not (0 < L3_2) then
      break
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = string
    L3_2 = L3_2.sub
    L4_2 = A0_2
    L5_2 = #L2_2
    L5_2 = L5_2 + 1
    L3_2 = L3_2(L4_2, L5_2)
    A0_2 = L3_2
    L3_2 = UTF8
    L3_2 = L3_2.GetChar
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  return L1_2
end

L0_1.utf8_list = L1_1

function L1_1(A0_2, A1_2, A2_2)
  if A0_2 then
    return A1_2
  else
    return A2_2
  end
end

L0_1.iif = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "table" then
    L2_2 = {}
    L3_2 = pairs
    L4_2 = A0_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L0_1.copy
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L2_2[L6_2] = L8_2
    end
    L3_2 = setmetatable
    L4_2 = L2_2
    L5_2 = getmetatable
    L6_2 = A0_2
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return L2_2
  elseif L1_2 == "userdata" then
    L2_2 = error
    L3_2 = "copying userdata"
    L4_2 = 2
    L2_2(L3_2, L4_2)
  end
  return A0_2
end

L0_1.copy = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = type
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "table" then
    L4_2 = L2_2[A0_2]
    if L4_2 then
      L4_2 = error
      L5_2 = "recursion at table"
      L4_2(L5_2)
    end
    L4_2 = {}
    L5_2 = pairs
    L6_2 = A0_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L0_1.copy
      L11_2 = L9_2
      L12_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2)
      L4_2[L8_2] = L10_2
    end
    L5_2 = setmetatable
    L6_2 = L4_2
    L7_2 = getmetatable
    L8_2 = A0_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2[A0_2] = L4_2
    return L4_2
  end
  return A0_2
end

L0_1.copy_safe = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A0_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = setmetatable
  L3_2 = L1_2
  L4_2 = getmetatable
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  return L1_2
end

L0_1.copy_list = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A0_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L1_2[L5_2] = L6_2
  end
  L2_2 = setmetatable
  L3_2 = L1_2
  L4_2 = getmetatable
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  return L1_2
end

L0_1.copy_table = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2 or L4_2
  if not A0_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L6_2] = L7_2
  end
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L6_2] = L7_2
  end
  return L2_2
end

L0_1.merge = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L3_2[L13_2]
      if not L14_2 then
        L3_2[L13_2] = true
        L14_2 = #L2_2
        L14_2 = L14_2 + 1
        L2_2[L14_2] = L13_2
      end
    end
  end
  return L2_2
end

L0_1.merge_unique_items = L1_1

function L1_1(...)
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = {}
  L1_2 = ipairs
  L2_2 = table
  L2_2 = L2_2.pack
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L0_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L0_2
end

L0_1.iconcat = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "table" then
    L3_2 = {}
    L4_2 = {}
    L5_2 = A1_2 or L5_2
    if not A1_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 + 1
    if 5 < L5_2 then
      L6_2 = tostring
      if L6_2 then
        goto lbl_18
      end
    end
    L6_2 = L0_1.tostring
    ::lbl_18::
    L7_2 = ipairs
    L8_2 = A0_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L6_2
      L15_2 = L11_2
      L16_2 = L5_2
      L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2)
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L3_2[L10_2] = true
    end
    L7_2 = pairs
    L8_2 = A0_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L3_2[L10_2]
      if not L12_2 then
        L12_2 = nil
        L13_2 = type
        L14_2 = L10_2
        L13_2 = L13_2(L14_2)
        if L13_2 == "string" then
          L13_2 = L10_2
          L14_2 = "="
          L12_2 = L13_2 .. L14_2
        else
          L13_2 = "["
          L14_2 = tostring
          L15_2 = L10_2
          L14_2 = L14_2(L15_2)
          L15_2 = "]="
          L12_2 = L13_2 .. L14_2 .. L15_2
        end
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2
        L15_2 = L12_2
        L16_2 = L6_2
        L17_2 = L11_2
        L18_2 = L5_2
        L16_2 = L16_2(L17_2, L18_2)
        L15_2 = L15_2 .. L16_2
        L13_2(L14_2, L15_2)
      end
    end
    L7_2 = "{"
    L8_2 = table
    L8_2 = L8_2.concat
    L9_2 = L4_2
    L10_2 = ","
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "}"
    L7_2 = L7_2 .. L8_2 .. L9_2
    return L7_2
  elseif L2_2 == "string" then
    L3_2 = "\""
    L4_2 = A0_2
    L5_2 = "\""
    L3_2 = L3_2 .. L4_2 .. L5_2
    return L3_2
  else
    L3_2 = tostring
    L4_2 = A0_2
    return L3_2(L4_2)
  end
end

L0_1.tostring = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = ""
  end
  L4_2 = type
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L5_2 = {}
    L6_2 = {}
    L7_2 = A2_2 or L7_2
    if not A2_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 + 1
    if 5 < L7_2 then
      L8_2 = tostring
      if L8_2 then
        goto lbl_21
      end
    end
    L8_2 = L0_1.tostringf
    ::lbl_21::
    L9_2 = ipairs
    L10_2 = A0_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2
      L16_2 = L8_2
      L17_2 = L13_2
      L18_2 = L3_2
      L19_2 = "  "
      L18_2 = L18_2 .. L19_2
      L19_2 = L7_2
      L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L16_2(L17_2, L18_2, L19_2)
      L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L5_2[L12_2] = true
    end
    L9_2 = pairs
    L10_2 = A0_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L5_2[L12_2]
      if not L14_2 then
        L14_2 = nil
        L15_2 = type
        L16_2 = L12_2
        L15_2 = L15_2(L16_2)
        if L15_2 == "string" then
          L15_2 = L12_2
          L16_2 = "="
          L14_2 = L15_2 .. L16_2
        else
          L15_2 = "["
          L16_2 = L12_2
          L17_2 = "]="
          L14_2 = L15_2 .. L16_2 .. L17_2
        end
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L6_2
        L17_2 = L14_2
        L18_2 = L8_2
        L19_2 = L13_2
        L20_2 = L3_2
        L21_2 = "  "
        L20_2 = L20_2 .. L21_2
        L21_2 = L7_2
        L18_2 = L18_2(L19_2, L20_2, L21_2)
        L17_2 = L17_2 .. L18_2
        L15_2(L16_2, L17_2)
      end
    end
    L9_2 = "{\n"
    L10_2 = L3_2
    L11_2 = "  "
    L12_2 = table
    L12_2 = L12_2.concat
    L13_2 = L6_2
    L14_2 = ",\n"
    L15_2 = L3_2
    L16_2 = "  "
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = "\n"
    L14_2 = L3_2
    L15_2 = "}"
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    return L9_2
  elseif L4_2 == "string" then
    L5_2 = "\""
    L6_2 = string
    L6_2 = L6_2.format
    L7_2 = "%s"
    L8_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "\""
    L5_2 = L5_2 .. L6_2 .. L7_2
    return L5_2
  elseif L4_2 == "nil" then
    L5_2 = "nil"
    return L5_2
  else
    L5_2 = tostring
    L6_2 = A0_2
    return L5_2(L6_2)
  end
end

L0_1.tostringf = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L2_2 ~= L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "table" then
    L2_2 = pairs
    L3_2 = A0_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L0_1.compare
      L8_2 = L6_2
      L9_2 = A1_2[L5_2]
      L7_2 = L7_2(L8_2, L9_2)
      if not L7_2 then
        L7_2 = false
        return L7_2
      end
    end
    L2_2 = pairs
    L3_2 = A1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = type
      L8_2 = A0_2[L5_2]
      L7_2 = L7_2(L8_2)
      if L7_2 == "nil" then
        L7_2 = false
        return L7_2
      end
    end
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2 == A1_2
  return L2_2
end

L0_1.compare = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L0_1.is_element_in_table = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = setmetatable
  L3_2 = A1_2
  L4_2 = {}
  L4_2.__index = A0_2
  return L2_2(L3_2, L4_2)
end

L0_1.wraptable = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
      return
    end
  end
end

L0_1.remove = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
      return
    end
  end
end

L0_1.removeif = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = #A0_2
  L3_2 = L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A1_2
    L8_2 = A0_2[L6_2]
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L0_1.filter = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "table" then
    L2_2 = L0_1.tostring
    L3_2 = A0_2
    return L2_2(L3_2)
  end
  L2_2 = tostring
  L3_2 = A0_2
  return L2_2(L3_2)
end

L0_1.safestring = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A1_2
  L4_2 = "^(.-)%.(.+)"
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  while L2_2 and L3_2 do
    A0_2 = A0_2[L2_2]
    if not A0_2 then
      L4_2 = nil
      return L4_2
    end
    A1_2 = L3_2
    L4_2 = string
    L4_2 = L4_2.match
    L5_2 = A1_2
    L6_2 = "^(.-)%.(.+)"
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2 = L5_2
    L2_2 = L4_2
  end
  L4_2 = L0_1.safestring
  L5_2 = A0_2[A1_2]
  return L4_2(L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A0_2 then
    L2_2 = ""
    return L2_2
  end
  L2_2 = ""
  L3_2 = {}
  L4_2 = type
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "string" then
    L2_2 = A0_2
    L3_2 = A1_2 or L3_2
    if not A1_2 then
      L4_2 = {}
      L3_2 = L4_2
    end
  else
    L4_2 = A0_2[1]
    L2_2 = L4_2 or L2_2
    if not L4_2 then
      L2_2 = ""
    end
    L3_2 = A1_2 or L3_2
    L3_2 = A0_2 or L3_2
    if not A1_2 and not A0_2 then
      L4_2 = {}
      L3_2 = L4_2
    end
  end
  L4_2 = string
  L4_2 = L4_2.gsub
  L5_2 = L2_2
  L6_2 = "%${(.-)}"
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L1_1
    L2_3 = L3_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L1_3 = ""
    end
    return L1_3
  end
  
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L2_2 = L4_2
  L4_2 = string
  L4_2 = L4_2.gsub
  L5_2 = L2_2
  L6_2 = "#{(.-)}"
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = TRSTR
    L1_3 = L1_3[A0_3]
    if not L1_3 then
      L1_3 = A0_3
    end
    return L1_3
  end
  
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L2_2 = L4_2
  return L2_2
end

L0_1.format = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  if not A1_2 then
    return A0_2
  end
  if A1_2 == 0 then
    return A0_2
  end
  L2_2 = A0_2 * A1_2
  L2_2 = L2_2 / 100
  return L2_2
end

L0_1.apply_mod = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L5_2
      L8_2 = L6_2
      return L7_2, L8_2
    end
  end
end

L0_1.ifind = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 == L6_2 then
      return L5_2
    end
  end
  L2_2 = nil
  return L2_2
end

L0_1.indexof = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = #A0_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    if A1_2 == L6_2 then
      return L5_2
    end
  end
end

L0_1.last_indexof = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L5_2
      L8_2 = L6_2
      return L7_2, L8_2
    end
  end
end

L0_1.find = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = 0
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L2_2
    L2_3 = L2_3 + 1
    L2_2 = L2_3
    L2_3 = L2_2
    L2_3 = L1_2[L2_3]
    L3_3 = L2_3
    L4_3 = A0_3[L2_3]
    return L3_3, L4_3
  end
  
  L4_2 = A0_2
  L5_2 = nil
  return L3_2, L4_2, L5_2
end

L0_1.sorted_pairs = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L0_1.append = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = A1_2
    L11_2 = L7_2
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  return L2_2
end

L0_1.transformi = L2_1

function L2_1(A0_2)
  local L1_2
  if A0_2 == "" then
    return
  end
  return A0_2
end

L0_1.nil_if_empty = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[1]
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2[A1_2]
  if not L2_2 then
    L2_2 = #A0_2
    L2_2 = A0_2[L2_2]
  end
  return L2_2
end

L0_1.at_index_or_last = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L3_2 = 10 ^ L3_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2 * L3_2
  L5_2 = L5_2 + 0.5
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 / L3_2
  return L4_2
end

L0_1.round = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = string
  L2_2 = L2_2.format
  L3_2 = "%.3f"
  L4_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end

L0_1.str_round = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
end

L0_1.shake_list = L3_1
return L0_1
