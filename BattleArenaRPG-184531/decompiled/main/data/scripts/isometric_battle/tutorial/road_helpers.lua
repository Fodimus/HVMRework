local L0_1, L1_1, L2_1
L0_1 = {}

function L1_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  L2_2.x = A0_2
  L2_2.y = A1_2
  return L2_2
end

L0_1.vec = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.vec
  L3_2 = A0_2.x
  L4_2 = A1_2.x
  L3_2 = L3_2 + L4_2
  L4_2 = A0_2.y
  L5_2 = A1_2.y
  L4_2 = L4_2 + L5_2
  return L2_2(L3_2, L4_2)
end

L0_1.add = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.vec
  L3_2 = A0_2.x
  L4_2 = A1_2.x
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.y
  L5_2 = A1_2.y
  L4_2 = L4_2 - L5_2
  return L2_2(L3_2, L4_2)
end

L0_1.sub = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.vec
  L3_2 = A0_2.x
  L3_2 = L3_2 * A1_2
  L4_2 = A0_2.y
  L4_2 = L4_2 * A1_2
  return L2_2(L3_2, L4_2)
end

L0_1.mul = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.sqrt
  L2_2 = A0_2.x
  L3_2 = A0_2.x
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.y
  L4_2 = A0_2.y
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2 + L3_2
  return L1_2(L2_2)
end

L0_1.length = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.length
  L3_2 = L0_1.sub
  L4_2 = A1_2
  L5_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L0_1.distance = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.vec
  L4_2 = A0_2.x
  L5_2 = A1_2.x
  L6_2 = A0_2.x
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 * A2_2
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2.y
  L6_2 = A1_2.y
  L7_2 = A0_2.y
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 * A2_2
  L5_2 = L5_2 + L6_2
  return L3_2(L4_2, L5_2)
end

L0_1.lerp = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = 1 - A3_2
  L5_2 = L0_1.vec
  L6_2 = L4_2 * L4_2
  L7_2 = A0_2.x
  L6_2 = L6_2 * L7_2
  L7_2 = 2 * L4_2
  L7_2 = L7_2 * A3_2
  L8_2 = A1_2.x
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L7_2 = A3_2 * A3_2
  L8_2 = A2_2.x
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2 * L4_2
  L8_2 = A0_2.y
  L7_2 = L7_2 * L8_2
  L8_2 = 2 * L4_2
  L8_2 = L8_2 * A3_2
  L9_2 = A1_2.y
  L8_2 = L8_2 * L9_2
  L7_2 = L7_2 + L8_2
  L8_2 = A3_2 * A3_2
  L9_2 = A2_2.y
  L8_2 = L8_2 * L9_2
  L7_2 = L7_2 + L8_2
  return L5_2(L6_2, L7_2)
end

L0_1.quadratic_Bezier = L1_1

function L1_1()
  local L0_2, L1_2
  L0_2 = true
  return L0_2
end

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L0_1.is_segment_walkable = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = #A0_2
  if L1_2 <= 2 then
    return A0_2
  end
  L1_2 = {}
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = L1_2
  L4_2 = A0_2[1]
  L2_2(L3_2, L4_2)
  L2_2 = 1
  while true do
    L3_2 = #A0_2
    if not (L2_2 < L3_2) then
      break
    end
    L3_2 = L2_2 + 1
    L4_2 = #A0_2
    L5_2 = L2_2 + 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L0_1.is_segment_walkable
      L9_2 = A0_2[L2_2]
      L10_2 = A0_2[L7_2]
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L3_2 = L7_2
        break
      end
    end
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L1_2
    L6_2 = A0_2[L3_2]
    L4_2(L5_2, L6_2)
    L2_2 = L3_2
  end
  return L1_2
end

L0_1.simplify_way = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = #A0_2
  if L3_2 <= 2 then
    return A0_2
  end
  L3_2 = {}
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = A0_2[1]
  L4_2(L5_2, L6_2)
  L4_2 = 2
  L5_2 = #A0_2
  L5_2 = L5_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L7_2 - 1
    L8_2 = A0_2[L8_2]
    L9_2 = A0_2[L7_2]
    L10_2 = L7_2 + 1
    L10_2 = A0_2[L10_2]
    L11_2 = L0_1.distance
    L12_2 = L8_2
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L0_1.distance
    L13_2 = L9_2
    L14_2 = L10_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = math
    L13_2 = L13_2.min
    L14_2 = A1_2
    L15_2 = L11_2 * 0.4
    L16_2 = L12_2 * 0.4
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L13_2 / L11_2
    L15_2 = L13_2 / L12_2
    L16_2 = L0_1.lerp
    L17_2 = L9_2
    L18_2 = L8_2
    L19_2 = L14_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L0_1.lerp
    L18_2 = L9_2
    L19_2 = L10_2
    L20_2 = L15_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = {}
    L19_2 = true
    L20_2 = 0
    L21_2 = A2_2
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L24_2 = L23_2 / A2_2
      L25_2 = L0_1.quadratic_Bezier
      L26_2 = L16_2
      L27_2 = L9_2
      L28_2 = L17_2
      L29_2 = L24_2
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
      L26_2 = L1_1
      L27_2 = L25_2.x
      L28_2 = L25_2.y
      L26_2 = L26_2(L27_2, L28_2)
      if not L26_2 then
        L19_2 = false
        break
      end
      L26_2 = table
      L26_2 = L26_2.insert
      L27_2 = L18_2
      L28_2 = L25_2
      L26_2(L27_2, L28_2)
    end
    if L19_2 then
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = L3_2
      L22_2 = L16_2
      L20_2(L21_2, L22_2)
      L20_2 = 2
      L21_2 = #L18_2
      L22_2 = 1
      for L23_2 = L20_2, L21_2, L22_2 do
        L24_2 = table
        L24_2 = L24_2.insert
        L25_2 = L3_2
        L26_2 = L18_2[L23_2]
        L24_2(L25_2, L26_2)
      end
    else
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = L3_2
      L22_2 = L9_2
      L20_2(L21_2, L22_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = #A0_2
  L6_2 = A0_2[L6_2]
  L4_2(L5_2, L6_2)
  return L3_2
end

L0_1.build_rounded_way = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = #A0_2
  if L4_2 < 2 then
    return A0_2
  end
  L4_2 = {}
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = A0_2[1]
  L5_2(L6_2, L7_2)
  L5_2 = 0
  L6_2 = A0_2[1]
  L7_2 = 2
  L8_2 = #A0_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2[L10_2]
    L12_2 = L0_1.distance
    L13_2 = L11_2
    L14_2 = A2_2
    L12_2 = L12_2(L13_2, L14_2)
    if A3_2 >= L12_2 then
      break
    end
    while true do
      L13_2 = L0_1.distance
      L14_2 = L6_2
      L15_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 == 0 then
        break
      end
      L14_2 = A1_2 - L5_2
      if L13_2 >= L14_2 then
        L15_2 = L14_2 / L13_2
        L16_2 = L0_1.lerp
        L17_2 = L6_2
        L18_2 = L11_2
        L19_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L4_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
        L6_2 = L16_2
        L5_2 = 0
      else
        L5_2 = L5_2 + L13_2
        L6_2 = L11_2
        break
      end
    end
  end
  return L4_2
end

L0_1.resample_way = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = #A0_2
  L2_2 = A0_2[L2_2]
  if not A1_2 then
    L3_2 = {}
    A1_2 = L3_2
  end
  L3_2 = A1_2.spacing
  if not L3_2 then
    L3_2 = 5
  end
  L4_2 = A1_2.cornerDistance
  if not L4_2 then
    L4_2 = L3_2 * 3
  end
  L5_2 = A1_2.curveSamples
  if not L5_2 then
    L5_2 = 10
  end
  L6_2 = A1_2.targetDistance
  if not L6_2 then
    L6_2 = 40
  end
  L7_2 = L0_1.simplify_way
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.build_rounded_way
  L9_2 = L7_2
  L10_2 = L4_2
  L11_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L0_1.resample_way
  L10_2 = L8_2
  L11_2 = L3_2
  L12_2 = L2_2
  L13_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  return L9_2
end

L0_1.make_smooth_way = L2_1
return L0_1
