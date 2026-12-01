local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = loadfile
L0_1.loadfile = L1_1
L1_1 = {}
L1_1.minX = 0
L1_1.maxX = 0
L1_1.minY = 5000
L1_1.maxY = 5000
L0_1.stage_rect = L1_1
L1_1 = L0_1.stage_rect
L2_1 = L0_1.stage_rect
L2_1 = L2_1.maxX
L3_1 = L0_1.stage_rect
L3_1 = L3_1.minX
L2_1 = L2_1 - L3_1
L1_1.width = L2_1
L0_1.tile_size = 45
L0_1.iso_aspect = 0.5
L1_1 = {}
L2_1 = 13
L3_1 = 4
L1_1[1] = L2_1
L1_1[2] = L3_1
L0_1.bridge_size = L1_1
L0_1.island_size = 15
L1_1 = {}
L2_1 = 10
L3_1 = 4
L1_1[1] = L2_1
L1_1[2] = L3_1
L0_1.tutor_bridge_size = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2 + A1_2
  L4_2 = L0_1.iso_aspect
  L4_2 = L4_2 * A1_2
  L5_2 = L0_1.iso_aspect
  L5_2 = L5_2 * A0_2
  L4_2 = L4_2 - L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.transform_to_iso = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.tile_size
  L2_2 = L2_2 / 2
  L3_2 = L0_1.tile_size
  L3_2 = A0_2 * L3_2
  L3_2 = L3_2 - L2_2
  L4_2 = L0_1.tile_size
  L4_2 = A1_2 * L4_2
  L4_2 = L4_2 - L2_2
  L5_2 = L0_1.transform_to_iso
  L6_2 = L3_2
  L7_2 = L4_2
  return L5_2(L6_2, L7_2)
end

L0_1.grid_to_iso = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.transform_to_orth
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.orth_to_grid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L3_2[1]
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 + 1
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L3_2[2]
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + 1
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L0_1.iso_to_grid = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = L0_1.iso_aspect
  L3_2 = L3_2 * A0_2
  L3_2 = L3_2 - A1_2
  L4_2 = L0_1.iso_aspect
  L4_2 = 2 * L4_2
  L3_2 = L3_2 / L4_2
  L4_2 = L0_1.iso_aspect
  L4_2 = L4_2 * A0_2
  L4_2 = L4_2 + A1_2
  L5_2 = L0_1.iso_aspect
  L5_2 = 2 * L5_2
  L4_2 = L4_2 / L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.transform_to_orth = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2[1]
  L3_2 = L0_1.tile_size
  L2_2 = L2_2 / L3_2
  L3_2 = A0_2[2]
  L4_2 = L0_1.tile_size
  L3_2 = L3_2 / L4_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L0_1.orth_to_grid = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2[1]
  L3_2 = A0_2[1]
  L2_2 = L2_2 - L3_2
  L3_2 = A1_2[2]
  L4_2 = A0_2[2]
  L3_2 = L3_2 - L4_2
  L4_2 = L2_2 * L2_2
  L5_2 = L3_2 * L3_2
  L4_2 = L4_2 + L5_2
  return L4_2
end

L0_1.calc_distance_sq = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A1_2[1]
  L4_2 = A0_2[1]
  L3_2 = L3_2 - L4_2
  return L2_2(L3_2)
end

L0_1.calc_distance_linear = L1_1

function L1_1(A0_2, A1_2)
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

L0_1.vec_sum = L1_1

function L1_1(A0_2, A1_2)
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

L0_1.vec_sub = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  A2_2[1] = L3_2
  L3_2 = A0_2[2]
  L4_2 = A1_2[2]
  L3_2 = L3_2 - L4_2
  A2_2[2] = L3_2
end

L0_1.vec_sub_x = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L3_2 = L3_2 * A1_2
  L4_2 = A0_2[2]
  L4_2 = L4_2 * A1_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.vec_mult = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 * L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.vec_comp_mult = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2[1]
  L2_2 = A0_2[2]
  L3_2 = L1_2 * L1_2
  L4_2 = L2_2 * L2_2
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 ^ 0.5
  L3_2 = 1 / L3_2
  L4_2 = {}
  L5_2 = L1_2 * L3_2
  L6_2 = L2_2 * L3_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L0_1.vec_normalize = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 + L3_2
  return L2_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2[1]
    L8_2 = A1_2[1]
    if L7_2 == L8_2 then
      L7_2 = L6_2[2]
      L8_2 = A1_2[2]
      if L7_2 == L8_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.position
  L5_2 = L5_2[1]
  if A3_2 then
    L6_2 = A3_2[1]
    if L6_2 then
      goto lbl_12
    end
  end
  L6_2 = 0
  ::lbl_12::
  L5_2 = L5_2 + L6_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  if A3_2 then
    L7_2 = A3_2[2]
    if L7_2 then
      goto lbl_21
    end
  end
  L7_2 = 0
  ::lbl_21::
  L6_2 = L6_2 + L7_2
  L7_2 = L6_2
  L8_2 = A1_2.size
  L8_2 = L8_2[2]
  L8_2 = L6_2 + L8_2
  L8_2 = L8_2 - 1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2[L10_2]
    if not L11_2 then
      L11_2 = {}
      A0_2[L10_2] = L11_2
    end
    L11_2 = L5_2
    L12_2 = A1_2.size
    L12_2 = L12_2[1]
    L12_2 = L5_2 + L12_2
    L12_2 = L12_2 - 1
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = A0_2[L10_2]
      L15_2[L14_2] = L4_2
    end
  end
end

L0_1.set_in_map = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  if not A2_2 then
    A2_2 = 1
  end
  L5_2 = A1_2.position
  L5_2 = L5_2[1]
  if A3_2 then
    L6_2 = A3_2[1]
    if L6_2 then
      goto lbl_13
    end
  end
  L6_2 = 0
  ::lbl_13::
  L5_2 = L5_2 + L6_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  if A3_2 then
    L7_2 = A3_2[2]
    if L7_2 then
      goto lbl_22
    end
  end
  L7_2 = 0
  ::lbl_22::
  L6_2 = L6_2 + L7_2
  L7_2 = L6_2
  L8_2 = A1_2.size
  L8_2 = L8_2[2]
  L8_2 = L6_2 + L8_2
  L8_2 = L8_2 - 1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2[L10_2]
    if not L11_2 then
      L11_2 = {}
      A0_2[L10_2] = L11_2
    end
    L11_2 = L4_2[L10_2]
    if not L11_2 then
      L11_2 = {}
      L4_2[L10_2] = L11_2
    end
    L11_2 = L5_2
    L12_2 = A1_2.size
    L12_2 = L12_2[1]
    L12_2 = L5_2 + L12_2
    L12_2 = L12_2 - 1
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L4_2[L10_2]
      L16_2 = A0_2[L10_2]
      L16_2 = L16_2[L14_2]
      L15_2[L14_2] = L16_2
      L15_2 = A0_2[L10_2]
      L15_2[L14_2] = A2_2
    end
  end
  return L4_2
end

L0_1.set_in_map_with_cache = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = #A0_2
  if L3_2 ~= 0 then
    L3_2 = A0_2[1]
    L3_2 = #L3_2
    if L3_2 ~= 0 then
      goto lbl_10
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_10::
  L3_2 = A1_2[2]
  L3_2 = A0_2[L3_2]
  if L3_2 then
    L3_2 = A1_2[2]
    L3_2 = A0_2[L3_2]
    L4_2 = A1_2[1]
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = A2_2[2]
      L3_2 = A0_2[L3_2]
      if L3_2 then
        L3_2 = A2_2[2]
        L3_2 = A0_2[L3_2]
        L4_2 = A2_2[1]
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L3_2 = A1_2[2]
          L3_2 = A0_2[L3_2]
          L4_2 = A1_2[1]
          L3_2 = L3_2[L4_2]
          if L3_2 == 0 then
            L3_2 = A2_2[2]
            L3_2 = A0_2[L3_2]
            L4_2 = A2_2[1]
            L3_2 = L3_2[L4_2]
            if L3_2 == 0 then
              goto lbl_44
            end
          end
        end
      end
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_44::
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 1
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = 1
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = -1
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = -1
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L4_2 = {}
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = A1_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2[1]
  L8_2 = ","
  L9_2 = A1_2[2]
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2[L7_2] = 0
  L7_2 = {}
  L8_2 = A1_2[1]
  L9_2 = ","
  L10_2 = A1_2[2]
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = L1_1
  L10_2 = A1_2
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L7_2[L8_2] = L9_2
  L8_2 = 0
  while true do
    L9_2 = #L4_2
    if not (0 < L9_2) then
      break
    end
    L8_2 = L8_2 + 1
    L9_2 = 1
    L10_2 = L4_2[1]
    L10_2 = L10_2[2]
    L11_2 = 2
    L12_2 = #L4_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L4_2[L14_2]
      L15_2 = L15_2[2]
      if L10_2 > L15_2 then
        L9_2 = L14_2
        L15_2 = L4_2[L14_2]
        L10_2 = L15_2[2]
      end
    end
    L11_2 = L4_2[L9_2]
    L11_2 = L11_2[1]
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L4_2
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
    L12_2 = L11_2[1]
    L13_2 = A2_2[1]
    if L12_2 == L13_2 then
      L12_2 = L11_2[2]
      L13_2 = A2_2[2]
      if L12_2 == L13_2 then
        L12_2 = {}
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L12_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
        while true do
          L13_2 = L11_2[1]
          L14_2 = ","
          L15_2 = L11_2[2]
          L13_2 = L13_2 .. L14_2 .. L15_2
          L13_2 = L5_2[L13_2]
          if not L13_2 then
            break
          end
          L13_2 = L11_2[1]
          L14_2 = ","
          L15_2 = L11_2[2]
          L13_2 = L13_2 .. L14_2 .. L15_2
          L11_2 = L5_2[L13_2]
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L12_2
          L15_2 = 1
          L16_2 = L11_2
          L13_2(L14_2, L15_2, L16_2)
        end
        return L12_2
      end
    end
    L12_2 = ipairs
    L13_2 = L3_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = {}
      L18_2 = L11_2[1]
      L19_2 = L16_2[1]
      L18_2 = L18_2 + L19_2
      L19_2 = L11_2[2]
      L20_2 = L16_2[2]
      L19_2 = L19_2 + L20_2
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L18_2 = L17_2[2]
      L18_2 = A0_2[L18_2]
      if L18_2 then
        L18_2 = L17_2[2]
        L18_2 = A0_2[L18_2]
        L19_2 = L17_2[1]
        L18_2 = L18_2[L19_2]
        if L18_2 == 0 then
          L18_2 = L11_2[1]
          L19_2 = ","
          L20_2 = L11_2[2]
          L18_2 = L18_2 .. L19_2 .. L20_2
          L18_2 = L6_2[L18_2]
          if not L18_2 then
            L18_2 = math
            L18_2 = L18_2.huge
          end
          L18_2 = L18_2 + 1
          L19_2 = L17_2[1]
          L20_2 = ","
          L21_2 = L17_2[2]
          L19_2 = L19_2 .. L20_2 .. L21_2
          L20_2 = L6_2[L19_2]
          if not L20_2 then
            L20_2 = math
            L20_2 = L20_2.huge
          end
          if L18_2 < L20_2 then
            L5_2[L19_2] = L11_2
            L6_2[L19_2] = L18_2
            L20_2 = L1_1
            L21_2 = L17_2
            L22_2 = A2_2
            L20_2 = L20_2(L21_2, L22_2)
            L20_2 = L18_2 + L20_2
            L7_2[L19_2] = L20_2
            L20_2 = L2_1
            L21_2 = L4_2
            L22_2 = L17_2
            L20_2 = L20_2(L21_2, L22_2)
            if not L20_2 then
              L20_2 = table
              L20_2 = L20_2.insert
              L21_2 = L4_2
              L22_2 = {}
              L23_2 = L17_2
              L24_2 = L7_2[L19_2]
              L22_2[1] = L23_2
              L22_2[2] = L24_2
              L20_2(L21_2, L22_2)
            end
          end
        end
      end
    end
  end
  L9_2 = nil
  return L9_2
end

L0_1.a_star_search = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = {}
  end
  L5_2 = A2_2[1]
  L6_2 = A2_2[2]
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L5_2 - A1_2
  L9_2 = L0_1.tile_size
  L8_2 = L8_2 / L9_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L5_2 + A1_2
  L10_2 = L0_1.tile_size
  L9_2 = L9_2 / L10_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 + 1
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L6_2 - A1_2
  L11_2 = L0_1.tile_size
  L10_2 = L10_2 / L11_2
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2 + 1
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L6_2 + A1_2
  L12_2 = L0_1.tile_size
  L11_2 = L11_2 / L12_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 + 1
  L11_2 = 0
  L12_2 = 0
  L13_2 = nil
  L14_2 = L0_1.tile_size
  L14_2 = 0.5 * L14_2
  L15_2 = L7_2
  L16_2 = L8_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = L9_2
    L20_2 = L10_2
    L21_2 = 1
    for L22_2 = L19_2, L20_2, L21_2 do
      L23_2 = A0_2[L22_2]
      if L23_2 then
        L23_2 = A0_2[L22_2]
        L23_2 = L23_2[L18_2]
        if L23_2 == 0 then
          goto lbl_111
        end
        L23_2 = A0_2[L22_2]
        L23_2 = L23_2[L18_2]
        L23_2 = L4_2[L23_2]
        if L23_2 then
          goto lbl_111
        end
      end
      L23_2 = L18_2 - 0.5
      L24_2 = L0_1.tile_size
      L23_2 = L23_2 * L24_2
      L24_2 = L22_2 - 0.5
      L25_2 = L0_1.tile_size
      L24_2 = L24_2 * L25_2
      L25_2 = L5_2 - L23_2
      L26_2 = L6_2 - L24_2
      L27_2 = A1_2 + L14_2
      L28_2 = math
      L28_2 = L28_2.abs
      L29_2 = L25_2
      L28_2 = L28_2(L29_2)
      L27_2 = L27_2 - L28_2
      L28_2 = A1_2 + L14_2
      L29_2 = math
      L29_2 = L29_2.abs
      L30_2 = L26_2
      L29_2 = L29_2(L30_2)
      L28_2 = L28_2 - L29_2
      if 0 < L27_2 and 0 < L28_2 then
        if 0 < L25_2 then
          L29_2 = 1
          if L29_2 then
            goto lbl_89
          end
        end
        L29_2 = -1
        ::lbl_89::
        if 0 < L26_2 then
          L30_2 = 1
          if L30_2 then
            goto lbl_95
          end
        end
        L30_2 = -1
        ::lbl_95::
        L11_2 = L29_2 * L27_2
        L12_2 = L30_2 * L28_2
        L31_2 = A0_2[L22_2]
        if L31_2 then
          L31_2 = A0_2[L22_2]
          L31_2 = L31_2[L18_2]
          if L31_2 ~= 1 then
            L31_2 = {}
            L32_2 = {}
            L33_2 = L18_2
            L34_2 = L22_2
            L32_2[1] = L33_2
            L32_2[2] = L34_2
            L31_2.grid_position = L32_2
            L13_2 = L31_2
          end
        end
      end
      ::lbl_111::
    end
  end
  L15_2 = L11_2
  L16_2 = L12_2
  L17_2 = L13_2
  return L15_2, L16_2, L17_2
end

L0_1.map_collision = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = L0_1.island_size
  end
  L5_2 = A2_2[1]
  L6_2 = A2_2[2]
  L7_2 = A1_2[1]
  L8_2 = A1_2[2]
  if 0 < L5_2 then
    L9_2 = 1
    if L9_2 then
      goto lbl_14
    end
  end
  L9_2 = -1
  ::lbl_14::
  if 0 < L6_2 then
    L10_2 = 1
    if L10_2 then
      goto lbl_20
    end
  end
  L10_2 = -1
  ::lbl_20::
  L11_2 = math
  L11_2 = L11_2.abs
  L12_2 = 1 / L5_2
  L11_2 = L11_2(L12_2)
  L12_2 = math
  L12_2 = L12_2.abs
  L13_2 = 1 / L6_2
  L12_2 = L12_2(L13_2)
  L13_2 = nil
  L14_2 = nil
  if L5_2 < 0 then
    L15_2 = math
    L15_2 = L15_2.floor
    L16_2 = L7_2
    L15_2 = L15_2(L16_2)
    L15_2 = L7_2 - L15_2
    L13_2 = L15_2 * L11_2
  else
    L15_2 = math
    L15_2 = L15_2.floor
    L16_2 = L7_2
    L15_2 = L15_2(L16_2)
    L15_2 = L15_2 + 1
    L15_2 = L15_2 - L7_2
    L13_2 = L15_2 * L11_2
  end
  if L6_2 < 0 then
    L15_2 = math
    L15_2 = L15_2.floor
    L16_2 = L8_2
    L15_2 = L15_2(L16_2)
    L15_2 = L8_2 - L15_2
    L14_2 = L15_2 * L12_2
  else
    L15_2 = math
    L15_2 = L15_2.floor
    L16_2 = L8_2
    L15_2 = L15_2(L16_2)
    L15_2 = L15_2 + 1
    L15_2 = L15_2 - L8_2
    L14_2 = L15_2 * L12_2
  end
  L15_2 = math
  L15_2 = L15_2.ceil
  L16_2 = L7_2
  L15_2 = L15_2(L16_2)
  L16_2 = math
  L16_2 = L16_2.ceil
  L17_2 = L8_2
  L16_2 = L16_2(L17_2)
  L17_2 = false
  L18_2 = nil
  L19_2 = 0
  while not L17_2 do
    if L13_2 < L14_2 then
      L19_2 = L13_2
      L13_2 = L13_2 + L11_2
      L15_2 = L15_2 + L9_2
      L18_2 = 1
    else
      L19_2 = L14_2
      L14_2 = L14_2 + L12_2
      L16_2 = L16_2 + L10_2
      L18_2 = 2
    end
    if L4_2 < L19_2 then
      break
    end
    L20_2 = A0_2[L16_2]
    if L20_2 then
      L20_2 = A0_2[L16_2]
      L20_2 = L20_2[L15_2]
      if L20_2 then
        L20_2 = A0_2[L16_2]
        L20_2 = L20_2[L15_2]
        if L20_2 == 0 then
          goto lbl_99
        end
      end
    end
    L17_2 = true
    ::lbl_99::
  end
  if L17_2 then
    L20_2 = L15_2
    L21_2 = L16_2
    L22_2 = L19_2
    L23_2 = L18_2
    return L20_2, L21_2, L22_2, L23_2
  end
  L20_2 = nil
  return L20_2
end

L0_1.raycast = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = L0_1.raycast
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if L5_2 then
    L9_2 = L5_2
    L10_2 = L6_2
    L11_2 = L7_2
    L12_2 = L8_2
    return L9_2, L10_2, L11_2, L12_2
  end
  L9_2 = A2_2[2]
  L9_2 = -L9_2
  L10_2 = A2_2[1]
  L11_2 = L0_1.vec_sum
  L12_2 = A1_2
  L13_2 = {}
  L14_2 = L9_2 * A4_2
  L15_2 = L10_2 * A4_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.raycast
  L13_2 = A0_2
  L14_2 = L11_2
  L15_2 = A2_2
  L16_2 = A3_2
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L8_2 = L15_2
  L7_2 = L14_2
  L6_2 = L13_2
  L5_2 = L12_2
  if L5_2 then
    L12_2 = L5_2
    L13_2 = L6_2
    L14_2 = L7_2
    L15_2 = L8_2
    return L12_2, L13_2, L14_2, L15_2
  end
  L12_2 = L0_1.vec_sum
  L13_2 = A1_2
  L14_2 = {}
  L15_2 = -L9_2
  L15_2 = L15_2 * A4_2
  L16_2 = -L10_2
  L16_2 = L16_2 * A4_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.raycast
  L14_2 = A0_2
  L15_2 = L12_2
  L16_2 = A2_2
  L17_2 = A3_2
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L8_2 = L16_2
  L7_2 = L15_2
  L6_2 = L14_2
  L5_2 = L13_2
  if L5_2 then
    L13_2 = L5_2
    L14_2 = L6_2
    L15_2 = L7_2
    L16_2 = L8_2
    return L13_2, L14_2, L15_2, L16_2
  end
  L13_2 = nil
  return L13_2
end

L0_1.radius_raycast = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if A2_2 then
    L5_2 = A2_2[1]
    L6_2 = A1_2[1]
    L5_2 = L5_2 - L6_2
    if L5_2 then
      goto lbl_9
    end
  end
  L5_2 = A3_2
  ::lbl_9::
  if A2_2 then
    L6_2 = A2_2[2]
    L7_2 = A1_2[2]
    L6_2 = L6_2 - L7_2
    if L6_2 then
      goto lbl_17
    end
  end
  L6_2 = A4_2
  ::lbl_17::
  L7_2 = L0_1.transform_to_orth
  L8_2 = A1_2[1]
  L9_2 = A1_2[2]
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.orth_to_grid
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L0_1.transform_to_orth
  L10_2 = L5_2
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.orth_to_grid
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.calc_distance_sq
  L12_2 = {}
  L13_2 = 0
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2 ^ 0.5
  L12_2 = L0_1.raycast
  L13_2 = A0_2
  L14_2 = L8_2
  L15_2 = {}
  L16_2 = L10_2[1]
  L16_2 = L16_2 / L11_2
  L17_2 = L10_2[2]
  L17_2 = L17_2 / L11_2
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L16_2 = L11_2
  return L12_2(L13_2, L14_2, L15_2, L16_2)
end

L0_1.isometric_raycast = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = ""
  if A1_2 == "hp" then
    if A0_2 then
    else
    end
    L5_2 = L4_2
    L6_2 = "#FF3321"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "mp" then
    L5_2 = L4_2
    L6_2 = "#FFF942"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "cure" then
    L5_2 = L4_2
    L6_2 = "#05e001"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "energy" then
    L5_2 = L4_2
    L6_2 = "#FFF942"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "kill" then
    L5_2 = L4_2
    L6_2 = "#FB8216"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "damage" then
    L5_2 = L4_2
    L6_2 = "#FFFFFF"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "action" then
    L5_2 = "#FFFFFF"
    L6_2 = A2_2
    L4_2 = L5_2 .. L6_2
  elseif A1_2 == "buff" then
    L5_2 = "#9CDAFA"
    L6_2 = A2_2
    L4_2 = L5_2 .. L6_2
  elseif A1_2 == "bonus_hp" or A1_2 == "bonus_mp" then
    L5_2 = TRSTR
    L5_2 = L5_2.icon_bonus_atk
    L6_2 = L4_2
    L7_2 = "#ffe21d"
    L8_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  else
    L4_2 = A2_2
  end
  return L4_2
end

L0_1.format_unit_popup = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = require
  L5_2 = "model.defs"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "model.constants"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "model.battle.buff"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "model.isometric_battle.unit"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "utils.common"
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L9_2.baseclass = A1_2
  L9_2[A2_2] = A3_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = assert
    L3_3 = A0_3
    L4_3 = "original nil"
    L2_3(L3_3, L4_3)
    L2_3 = assert
    L3_3 = A1_3
    L4_3 = "new nil"
    L2_3(L3_3, L4_3)
    
    function L2_3(...)
      local L0_4, L1_4, L2_4
      L0_4 = A1_3
      L1_4 = A0_3
      L2_4 = ...
      return L0_4(L1_4, L2_4)
    end
    
    return L2_3
  end
  
  L9_2.override_method = L10_2
  L10_2 = L0_1
  L9_2.Engine = L10_2
  L9_2.common = L8_2
  L9_2.Defs = L4_2
  L9_2.Constants = L5_2
  L10_2 = log
  L9_2.log = L10_2
  L9_2.Unit = L7_2
  L9_2.Buff = L6_2
  L10_2 = math
  L9_2.math = L10_2
  L10_2 = assert
  L9_2.assert = L10_2
  L10_2 = ipairs
  L9_2.ipairs = L10_2
  L10_2 = pairs
  L9_2.pairs = L10_2
  L10_2 = table
  L9_2.table = L10_2
  L10_2 = print
  L9_2.print = L10_2
  L10_2 = TRSTR
  L9_2.TRSTR = L10_2
  L10_2 = require
  L9_2.require = L10_2
  L10_2 = L0_1.loadfile
  L11_2 = "gamedata/scripts/"
  L12_2 = A0_2
  L13_2 = ".lua"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L12_2 = "bt"
  L13_2 = L9_2
  return L10_2(L11_2, L12_2, L13_2)
end

L0_1.load_script = L3_1
return L0_1
