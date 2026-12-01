local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L0_1.season_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L9_2 = A0_2[L9_2]
    L10_2 = L9_2.state
    L11_2 = L1_1.quest_state
    L11_2 = L11_2.inactive
    if L10_2 ~= L11_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_video_quest
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L3_2 = L9_2
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L2_1.get_visible_quests = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L0_1.season_quests
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    L6_2 = A0_2[L6_2]
    L7_2 = L6_2.state
    L8_2 = L1_1.quest_state
    L8_2 = L8_2.complete
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L1_2 = false
  return L1_2
end

L2_1.has_complete = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.quests_processor
  L4_2 = false
  L5_2 = {}
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L7_2 = A1_2 - 86400
  L8_2 = L2_2.model
  L8_2 = L8_2.season_battle
  L9_2 = L8_2
  L8_2 = L8_2.get_daily_quests_available
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.id
    L14_2 = A0_2[L14_2]
    L15_2 = L14_2.started_at
    if L7_2 > L15_2 then
      L15_2 = L14_2.state
      L16_2 = L1_1.quest_state
      L16_2 = L16_2.inactive
      if L15_2 == L16_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L5_2
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
    end
    else
      L15_2 = L1_1.quest_state
      L15_2 = L15_2.inactive
      L14_2.state = L15_2
    end
  end
  L9_2 = 1
  L10_2 = L0_1.season_battle_settings
  L10_2 = L10_2.daily_quests_count
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = #L5_2
    if L13_2 < 1 then
      break
    end
    L13_2 = L2_2.rand
    L14_2 = L13_2
    L13_2 = L13_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2.id
    L15_2 = A0_2[L15_2]
    L17_2 = L15_2
    L16_2 = L15_2.select_variant
    L18_2 = "daily"
    L19_2 = L6_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if L16_2 then
      L17_2 = L1_1.quest_state
      L17_2 = L17_2.active
      L15_2.state = L17_2
      L15_2.progress = 0
      L15_2.started_at = A1_2
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.try_start_video_quest
  L11_2 = A1_2
  L9_2(L10_2, L11_2)
end

L2_1.generate = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.state
  L2_2 = L2_2.daily_generated_at
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L2_1.is_active = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
end

L2_1.reset = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.season_quests
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L0_1.season_quests
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.variants
    if L7_2 then
      L7_2 = L6_2.variants
      L7_2 = L7_2[1]
    end
    if L7_2 then
      L8_2 = L7_2.category
      if L8_2 == "video" then
        L8_2 = L6_2.id
        L8_2 = A0_2[L8_2]
        L9_2 = L7_2.id
        L8_2.variant = L9_2
        L9_2 = L1_1.quest_state
        L9_2 = L9_2.active
        L8_2.state = L9_2
        L8_2.progress = 0
        L8_2.started_at = A1_2
        break
      end
    end
  end
end

L2_1.try_start_video_quest = L3_1
return L2_1
