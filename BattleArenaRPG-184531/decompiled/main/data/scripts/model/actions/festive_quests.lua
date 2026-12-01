local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.show_id
    if L7_2 == A1_2 then
      return L6_2
    end
  end
end

L3_1.get_by_show_id = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = #A0_2
  while 0 < L3_2 do
    L5_2 = L2_2
    L4_2 = L2_2.random
    L6_2 = 1
    L7_2 = #A0_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L4_1
    L6_2 = A0_2
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
    L3_2 = L3_2 - 1
  end
  return A0_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  if not A1_2 then
    L3_2 = ipairs
    L4_2 = L0_1.festive_event_quests
    L4_2 = L4_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.disabled
      if not L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L2_2
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = L5_1
  L4_2 = L2_2
  L5_2 = A0_2.info
  L5_2 = L5_2.seed
  L3_2(L4_2, L5_2)
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L0_1.festive_event_settings
  L4_2 = L4_2.daily_quests
  L5_2 = #L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L2_2[L7_2]
    L10_2 = A0_2
    L9_2 = A0_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.start
    L12_2 = L7_2
    L10_2(L11_2, L12_2)
  end
end

L3_1.generate = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = A0_2.info
  L3_2 = A1_2.rand
  L4_2 = L3_2
  L3_2 = L3_2.rand32
  L3_2 = L3_2(L4_2)
  L2_2.seed = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.generate
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_seed
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_generate_time
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_season_start = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = A0_2.info
  L2_2 = L2_2.seed
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.info
  L4_2 = L1_2
  L3_2 = L1_2.rand32
  L3_2 = L3_2(L4_2)
  L2_2.seed = L3_2
end

L3_1.update_seed = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.start
  L5_2 = L2_2.show_id
  L3_2(L4_2, L5_2)
end

L3_1.try_restart = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.festive_event_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.disabled
    if not L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.get
      L11_2 = L8_2.id
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2.state
      L11_2 = L1_1.quest_state
      L11_2 = L11_2.inactive
      if L10_2 == L11_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = L9_2.show_id
        if L10_2 == 0 then
          L10_2 = L8_2.id
          if L10_2 ~= A1_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = L3_2
            L12_2 = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
  end
  L4_2 = L2_2[1]
  if not L4_2 then
    L2_2 = L3_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2[1]
  if L5_2 then
    L5_2 = L2_1
    L6_2 = A0_2.info
    L6_2 = L6_2.seed
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.random_element
    L8_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.start
    L9_2 = L4_2.show_id
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.update_seed
    L7_2(L8_2)
  end
  L4_2.show_id = 0
end

L3_1.try_add_quest = L6_1

function L6_1(A0_2)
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

L3_1.has_complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.festive_event_quests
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
      L8_2 = L7_2.show_id
      if L8_2 ~= 0 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L1_2
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  return L1_2
end

L3_1.get_visible_quests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.festive_event_settings
  L2_2 = L2_2.quest_reset_time
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_reset_time
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_begin_of_local_day
  L6_2 = L2_2
  L7_2 = A1_2.exec_time
  L7_2 = L7_2 + 86400
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L3_2 > L4_2 then
    L4_2 = L3_2
  end
  L5_2 = A0_2.info
  L5_2.next_generate = L4_2
end

L3_1.update_generate_time = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.next_generate
  return L1_2
end

L3_1.get_reset_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L3_1.need_reset = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.festive_event_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.disabled
    if not L10_2 then
      L10_2 = L9_2.state
      L11_2 = L1_1.quest_state
      L11_2 = L11_2.inactive
      if L10_2 == L11_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
    L11_2 = L9_2
    L10_2 = L9_2.reset
    L10_2(L11_2)
  end
  L4_2 = L0_1.festive_event_settings
  L4_2 = L4_2.daily_quests
  L5_2 = L2_1
  L6_2 = A0_2.info
  L6_2 = L6_2.seed
  L5_2 = L5_2(L6_2)
  L6_2 = #L2_2
  if L4_2 > L6_2 then
    L6_2 = 1
    L7_2 = #L2_2
    L7_2 = L4_2 - L7_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = L5_2
      L10_2 = L5_2.random
      L12_2 = 1
      L13_2 = #L3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L3_2[L10_2]
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
    L7_2 = A0_2
    L6_2 = A0_2.update_seed
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.generate
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_generate_time
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L3_1.update_daily_quests = L6_1
return L3_1
