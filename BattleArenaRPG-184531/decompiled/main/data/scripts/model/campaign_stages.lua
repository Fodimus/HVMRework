local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L0_1.chapters
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.levels
  L6_2 = L6_2.by_level
  L6_2 = L6_2[A2_2]
  L6_2 = L6_2.stages
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = A0_2[L10_2]
    L10_2 = L10_2.stars
    L3_2 = L3_2 + L10_2
    L4_2 = L4_2 + 3
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L1_1.get_stars_progress = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L0_1.chapters
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.levels
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_stars_progress
    L10_2 = A1_2
    L11_2 = L7_2.level
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    if L9_2 <= L8_2 then
      L2_2 = L2_2 + 1
    end
  end
  return L2_2
end

L1_1.get_chapter_stars = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L0_1.chapters
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.levels
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_stars_progress
    L10_2 = A1_2
    L11_2 = L7_2.level
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L2_2 = L2_2 + L8_2
  end
  return L2_2
end

L1_1.get_chapter_stars_progress = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.chests
  L5_2 = A1_2
  L6_2 = "_"
  L7_2 = A2_2
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  if L4_2 == 0 then
    L6_2 = A0_2
    L5_2 = A0_2.get_stars_progress
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L6_2 <= L5_2 then
      L7_2 = A0_2.root
      L7_2 = L7_2.user
      L7_2 = L7_2.pvp_arena
      L8_2 = L7_2
      L7_2 = L7_2.get_current_league_level
      L9_2 = A3_2
      L7_2, L8_2 = L7_2(L8_2, L9_2)
      if L8_2 < 0 then
        L8_2 = 1
      end
      L9_2 = A0_2.chests
      L10_2 = A1_2
      L11_2 = "_"
      L12_2 = A2_2
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2[L10_2] = L8_2
    end
  end
end

L1_1.update_chest_state = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.chests
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  if L3_2 < 0 then
    return L3_2
  end
  if L3_2 < 1 then
    L4_2 = 1
    return L4_2
  end
  return L3_2
end

L1_1.get_chest_level = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.chests
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[L4_2] = -1
end

L1_1.set_chest_opened = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.chests
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2 < 0
  return L3_2
end

L1_1.get_chest_collected = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1.chapters
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.levels
    L7_2 = L7_2[A1_2]
    L7_2 = L7_2.stages
    L7_2 = L7_2[1]
    L7_2 = L7_2.id
    L8_2 = A0_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.is_available
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = A0_2[L7_2]
      L9_2 = L8_2
      L8_2 = L8_2.is_unlocked
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L1_1.is_hardness_available = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 1
  L2_2 = ipairs
  L3_2 = L0_1.chapters
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.levels
    L7_2 = L7_2[1]
    L7_2 = L7_2.stages
    L7_2 = L7_2[1]
    L7_2 = L7_2.id
    L8_2 = A0_2[L7_2]
    L10_2 = L8_2
    L9_2 = L8_2.is_available
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      break
    end
    L10_2 = L8_2
    L9_2 = L8_2.is_unlocked
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      break
    end
    L1_2 = L6_2.id
  end
  return L1_2
end

L1_1.get_current_chapter = L2_1
return L1_1
