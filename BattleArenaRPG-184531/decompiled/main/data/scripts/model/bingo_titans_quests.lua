local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.genetate_quest_list
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_difficulty_grid
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.start
    L12_2 = L3_2[L7_2]
    L13_2 = L7_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L3_1.generate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.generate
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_season_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.start
  L3_2(L4_2)
end

L3_1.try_restart = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.get_state
    L6_2 = L6_2(L7_2)
    L7_2 = L1_1.quest_state
    L7_2 = L7_2.complete
    if L6_2 == L7_2 then
      L7_2 = true
      return L7_2
    end
  end
end

L3_1.has_complete = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.bingo_titans_quests
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.state
    L9_2 = L1_1.quest_state
    L9_2 = L9_2.inactive
    if L8_2 ~= L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.position
    L3_3 = A1_3.position
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.get_visible_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_visible_quests
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L11_2 = L10_2.progress_type
    L4_2[L11_2] = true
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L0_1.bingo_titans_quests
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.progress_type
    L11_2 = L4_2[L11_2]
    if not L11_2 then
      L11_2 = L10_2.disabled
      if not L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L7_2 = L2_2
  L6_2 = L2_2.random
  L8_2 = 1
  L9_2 = #L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2[L6_2]
  return L7_2
end

L3_1.get_quest_for_replace = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L0_1.bingo_quest_categories
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.category
    L11_2 = {}
    L12_2 = L9_2.min
    L11_2.min = L12_2
    L12_2 = L9_2.max
    L11_2.max = L12_2
    L3_2[L10_2] = L11_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2.category
    L10_2(L11_2, L12_2)
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L0_1.bingo_titans_quests
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.disabled
    if not L11_2 then
      L11_2 = L10_2.quest_category
      L12_2 = L5_2[L11_2]
      if not L12_2 then
        L12_2 = {}
        L5_2[L11_2] = L12_2
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2[L11_2]
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
  
  function L6_2(A0_3, A1_3)
    local L2_3
    L2_3 = A1_3[A0_3]
    L2_3 = L2_3 == true
    return L2_3
  end
  
  L7_2 = {}
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L3_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L8_2[L12_2] = 0
  end
  L9_2 = {}
  L10_2 = 0
  L11_2 = L0_1.bingo_titans_settings
  L11_2 = L11_2.grid_size
  L12_2 = ipairs
  L13_2 = L4_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L3_2[L16_2]
    L18_2 = L5_2[L16_2]
    L19_2 = L17_2.min
    L20_2 = 1
    L21_2 = L19_2
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L25_2 = L2_2
      L24_2 = L2_2.random
      L26_2 = 1
      L27_2 = #L18_2
      L24_2 = L24_2(L25_2, L26_2, L27_2)
      L25_2 = L18_2[L24_2]
      while true do
        L26_2 = L6_2
        L27_2 = L25_2.progress_type
        L28_2 = L7_2
        L26_2 = L26_2(L27_2, L28_2)
        if not L26_2 then
          break
        end
        L27_2 = L2_2
        L26_2 = L2_2.random
        L28_2 = 1
        L29_2 = #L18_2
        L26_2 = L26_2(L27_2, L28_2, L29_2)
        L24_2 = L26_2
        L25_2 = L18_2[L24_2]
      end
      L26_2 = table
      L26_2 = L26_2.insert
      L27_2 = L9_2
      L28_2 = L25_2
      L26_2(L27_2, L28_2)
      L26_2 = L25_2.progress_type
      L7_2[L26_2] = true
      L26_2 = L8_2[L16_2]
      L26_2 = L26_2 + 1
      L8_2[L16_2] = L26_2
      L10_2 = L10_2 + 1
    end
  end
  while L11_2 > L10_2 do
    L12_2 = {}
    L13_2 = ipairs
    L14_2 = L4_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L3_2[L17_2]
      L19_2 = L8_2[L17_2]
      L20_2 = L18_2.max
      if L19_2 < L20_2 then
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L12_2
        L21_2 = L17_2
        L19_2(L20_2, L21_2)
      end
    end
    L14_2 = L2_2
    L13_2 = L2_2.random
    L15_2 = 1
    L16_2 = #L12_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L12_2[L13_2]
    L15_2 = L5_2[L14_2]
    L17_2 = L2_2
    L16_2 = L2_2.random
    L18_2 = 1
    L19_2 = #L15_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L15_2[L16_2]
    while true do
      L18_2 = L6_2
      L19_2 = L17_2.progress_type
      L20_2 = L7_2
      L18_2 = L18_2(L19_2, L20_2)
      if not L18_2 then
        break
      end
      L19_2 = L2_2
      L18_2 = L2_2.random
      L20_2 = 1
      L21_2 = #L15_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L16_2 = L18_2
      L17_2 = L15_2[L16_2]
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L9_2
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = L17_2.progress_type
    L7_2[L18_2] = true
    L18_2 = L8_2[L14_2]
    L18_2 = L18_2 + 1
    L8_2[L14_2] = L18_2
    L10_2 = L10_2 + 1
  end
  L12_2 = #L9_2
  L13_2 = 2
  L14_2 = -1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L2_2
    L16_2 = L2_2.random
    L18_2 = 1
    L19_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = L9_2[L16_2]
    L18_2 = L9_2[L15_2]
    L9_2[L16_2] = L18_2
    L9_2[L15_2] = L17_2
  end
  return L9_2
end

L3_1.genetate_quest_list = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = 1
  L5_2 = L0_1.bingo_titans_settings
  L5_2 = L5_2.easy_amount
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = 1
    L8_2(L9_2, L10_2)
  end
  L4_2 = 1
  L5_2 = L0_1.bingo_titans_settings
  L5_2 = L5_2.normal_amount
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = 2
    L8_2(L9_2, L10_2)
  end
  L4_2 = 1
  L5_2 = L0_1.bingo_titans_settings
  L5_2 = L5_2.hard_amount
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = 3
    L8_2(L9_2, L10_2)
  end
  L4_2 = #L3_2
  L5_2 = 2
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L2_2
    L8_2 = L2_2.random
    L10_2 = 1
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L3_2[L8_2]
    L10_2 = L3_2[L7_2]
    L3_2[L8_2] = L10_2
    L3_2[L7_2] = L9_2
  end
  return L3_2
end

L3_1.create_difficulty_grid = L4_1
return L3_1
