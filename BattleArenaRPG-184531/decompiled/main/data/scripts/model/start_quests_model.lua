local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_1.start_quests
  L4_2 = L4_2.by_sorted_line_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = L7_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.id
      L15_2 = A0_2[L15_2]
      L17_2 = A0_2
      L16_2 = A0_2.get_stage
      L18_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L1_1.settings
      L17_2 = L17_2.start_quests_max_day
      if L16_2 <= L17_2 then
        L16_2 = L15_2.state
        L17_2 = L2_1.quest_state
        L17_2 = L17_2.taken
        if L16_2 == L17_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L9_2
          L18_2 = L15_2
          L16_2(L17_2, L18_2)
        else
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L8_2
          L18_2 = L15_2
          L16_2(L17_2, L18_2)
        end
      end
    end
    L10_2 = L0_1.extend_list
    L11_2 = L8_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = ipairs
    L11_2 = L8_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L2_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  return L2_2
end

L4_1.get_sorted_visible_quests = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_1.start_quests
  L4_2 = L4_2.by_sorted_line_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.id
      L13_2 = A0_2[L13_2]
      L14_2 = L13_2.state
      L15_2 = L2_1.quest_state
      L15_2 = L15_2.taken
      if L14_2 == L15_2 then
        L2_2 = L2_2 + 1
      end
    end
    if L2_2 == 5 then
      L1_2[L6_2] = true
    end
    L2_2 = 0
  end
  return L1_2
end

L4_1.get_taken_groups = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = L1_1.settings
    L3_2 = L3_2.start_quests_max_day
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.start_quests_at
  L4_2 = 86400
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L5_2 = A1_2 + L5_2
  L5_2 = L5_2 - L3_2
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L5_2 / L4_2
  L6_2 = L6_2(L7_2)
  L2_2 = L6_2
  return L2_2
end

L4_1.get_stage = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L3_2 = L3_2.tutorial
    L3_2 = L3_2.intro
    L3_2 = 100 <= L3_2
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1.settings
  L4_2 = L4_2.start_quests_max_level
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.start_quests_at
  if L5_2 == 0 and L2_2 > L4_2 then
    L6_2 = false
    return L6_2
  end
  if L5_2 == 0 then
    L6_2 = L3_1.day_start_time
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2.root
    L7_2 = L7_2.user
    L7_2 = L7_2.stats
    L7_2 = L7_2.tz
    L5_2 = L6_2 + L7_2
  end
  L6_2 = L1_1.settings
  L6_2 = L6_2.start_quests_max_day
  L6_2 = L6_2 * 86400
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  L7_2 = A1_2 + L7_2
  L7_2 = L7_2 - L5_2
  L8_2 = L6_2 > L7_2
  return L8_2
end

L4_1.is_active = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.state
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.complete
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L4_1.has_complete = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.start_quests_at
  if L2_2 ~= 0 then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.stats
    L2_2 = L2_2.start_quests_at
    L3_2 = L1_1.settings
    L3_2 = L3_2.start_quests_max_day
    L3_2 = L3_2 * 86400
    L2_2 = L2_2 + L3_2
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L3_2 = L3_2.stats
    L3_2 = L3_2.tz
    L2_2 = L2_2 - L3_2
    return L2_2
  else
    L2_2 = L1_1.settings
    L2_2 = L2_2.start_quests_max_day
    L2_2 = L2_2 * 86400
    L2_2 = A1_2 + L2_2
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L3_2 = L3_2.stats
    L3_2 = L3_2.tz
    L2_2 = L2_2 - L3_2
    return L2_2
  end
end

L4_1.get_end_time = L5_1
return L4_1
