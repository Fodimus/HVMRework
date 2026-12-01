local L0_1, L1_1, L2_1, L3_1
L0_1 = {}

function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = 1
  
  function L2_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L0_3 = A0_2[L0_3]
    L1_3 = L1_2
    L1_3 = L1_3 + 1
    L1_2 = L1_3
    return L0_3
  end
  
  return L2_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  if A1_2 then
    L4_2 = setmetatable
    L5_2 = L3_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = nil
  L5_2 = nil
  L6_2 = type
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  if L6_2 == "function" then
    L6_2 = load
    L7_2 = A0_2
    L8_2 = "source"
    L9_2 = "bt"
    L10_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L7_2
    L4_2 = L6_2
  else
    L6_2 = type
    L7_2 = A0_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "table" then
      L6_2 = load
      L7_2 = L1_1
      L8_2 = A0_2
      L7_2 = L7_2(L8_2)
      L8_2 = "source"
      L9_2 = "bt"
      L10_2 = L3_2
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L5_2 = L7_2
      L4_2 = L6_2
    else
      L6_2 = type
      L7_2 = A0_2
      L6_2 = L6_2(L7_2)
      if L6_2 == "string" then
        L6_2 = loadfile
        L7_2 = A0_2
        L8_2 = "bt"
        L9_2 = L3_2
        L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
        L5_2 = L7_2
        L4_2 = L6_2
      else
        L6_2 = error
        L7_2 = "need source"
        L6_2(L7_2)
      end
    end
  end
  if not L4_2 then
    L6_2 = error
    L7_2 = L5_2
    L8_2 = 2
    L6_2(L7_2, L8_2)
  end
  L6_2 = type
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  if L6_2 ~= "function" then
    L6_2 = error
    L7_2 = "expected function, got "
    L8_2 = type
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L9_2 = "("
    L10_2 = tostring
    L11_2 = L4_2
    L10_2 = L10_2(L11_2)
    L11_2 = ")"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L8_2 = 2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L4_2
  L6_2 = L6_2()
  if A1_2 then
    L7_2 = setmetatable
    L8_2 = L3_2
    L9_2 = nil
    L7_2(L8_2, L9_2)
  end
  if L6_2 ~= nil then
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L3_2[L10_2] = L11_2
    end
  end
  return L3_2
end

L0_1.loadTable = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = loadfile
  L3_2 = A0_2
  L4_2 = "bt"
  L5_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if not L2_2 then
    L4_2 = nil
    L5_2 = L3_2
    return L4_2, L5_2
  end
  L4_2 = type
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 ~= "function" then
    L4_2 = nil
    L5_2 = "expected function, got "
    L6_2 = type
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L7_2 = "("
    L8_2 = tostring
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L9_2 = ")"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    return L4_2, L5_2
  end
  L4_2 = L2_2
  L4_2 = L4_2()
  if L4_2 ~= nil then
    L5_2 = pairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L1_2[L8_2] = L9_2
    end
  end
  return L1_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.resources
  L1_2 = L1_2.ResourcesPostfix
  if L1_2 == "" then
    L2_2 = assert
    L3_2 = L2_1
    L4_2 = A0_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L3_2 = false
    return L2_2, L3_2
  end
  L2_2 = assert
  L3_2 = string
  L3_2 = L3_2.match
  L4_2 = A0_2
  L5_2 = "(.+)%.lua"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L2_1
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = ".lua"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2
    L5_2 = true
    return L4_2, L5_2
  end
  L4_2 = assert
  L5_2 = L2_1
  L6_2 = A0_2
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = false
  return L4_2, L5_2
end

L0_1.load_variant = L3_1
return L0_1
