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
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.depths_chaos_quests
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.disabled
    if not L8_2 then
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
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.show_id
    L3_3 = A1_3.show_id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.get_visible_quests = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.progress_type
  L6_2 = L5_2
  L5_2 = L5_2.match
  L7_2 = "^depths_chaos_"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 ~= nil
  L6_2 = ipairs
  L7_2 = L0_1.depths_chaos_quests
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get
    L13_2 = L10_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L10_2.disabled
    if not L12_2 then
      L12_2 = L10_2.id
      if L12_2 ~= A1_2 then
        L12_2 = L11_2.show_id
        if L12_2 == 0 then
          L12_2 = L10_2.progress_type
          L13_2 = L12_2
          L12_2 = L12_2.match
          L14_2 = "^depths_chaos_"
          L12_2 = L12_2(L13_2, L14_2)
          L12_2 = L12_2 ~= nil
          if L12_2 == L5_2 then
            L12_2 = L10_2.quest_config
            L12_2 = L12_2.by_variant
            L13_2 = L11_2.variant
            L13_2 = L13_2 + 1
            L12_2 = L12_2[L13_2]
            if L12_2 then
              L12_2 = L11_2.state
              L13_2 = L1_1.quest_state
              L13_2 = L13_2.inactive
              if L12_2 == L13_2 then
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = L2_2
                L14_2 = L11_2
                L12_2(L13_2, L14_2)
              else
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = L3_2
                L14_2 = L11_2
                L12_2(L13_2, L14_2)
              end
            end
          end
        end
      end
    end
  end
  L6_2 = L2_2[1]
  L6_2 = L2_2 or L6_2
  if not L6_2 or not L2_2 then
    L6_2 = L3_2
  end
  L7_2 = L6_2[1]
  if L7_2 then
    L7_2 = L2_1
    L8_2 = A0_2.info
    L8_2 = L8_2.seed
    L7_2 = L7_2(L8_2)
    L9_2 = L7_2
    L8_2 = L7_2.random_element
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.start
    L11_2 = L4_2.show_id
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.info
    L10_2 = L2_1
    L11_2 = A0_2.info
    L11_2 = L11_2.seed
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2
    L10_2 = L10_2.rand32
    L10_2 = L10_2(L11_2)
    L9_2.seed = L10_2
  end
  L4_2.show_id = 0
end

L3_1.try_add_quest = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L0_1.depths_chaos_quests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.disabled
    if not L8_2 then
      L8_2 = L7_2.progress_type
      L9_2 = L8_2
      L8_2 = L8_2.match
      L10_2 = "^depths_chaos_"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L1_2 or L8_2
      if not L8_2 or not L1_2 then
        L8_2 = L2_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L8_2
      L11_2 = L7_2.id
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = L2_1
  L4_2 = A0_2.info
  L4_2 = L4_2.seed
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = math
    L2_3 = L2_3.min
    L3_3 = A1_3
    L4_3 = #A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = 1
    L4_3 = L2_3
    L5_3 = 1
    for L6_3 = L3_3, L4_3, L5_3 do
      L7_3 = table
      L7_3 = L7_3.remove
      L8_3 = A0_3
      L9_3 = L3_2
      L10_3 = L9_3
      L9_3 = L9_3.random
      L11_3 = 1
      L12_3 = #A0_3
      L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3, L11_3, L12_3)
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
      L8_3 = L4_2
      L8_3 = L8_3 + 1
      L4_2 = L8_3
      L8_3 = A0_2
      L9_3 = L8_3
      L8_3 = L8_3.get
      L10_3 = L7_3
      L8_3 = L8_3(L9_3, L10_3)
      L10_3 = L8_3
      L9_3 = L8_3.start
      L11_3 = L4_2
      L9_3(L10_3, L11_3)
    end
  end
  
  L6_2 = L5_2
  L7_2 = L1_2
  L8_2 = L0_1.depths_chaos_settings
  L8_2 = L8_2.daily_depths_quests
  L6_2(L7_2, L8_2)
  L6_2 = L5_2
  L7_2 = L2_2
  L8_2 = L0_1.depths_chaos_settings
  L8_2 = L8_2.daily_general_quests
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.info
  L8_2 = L3_2
  L7_2 = L3_2.rand32
  L7_2 = L7_2(L8_2)
  L6_2.seed = L7_2
end

L3_1.generate = L4_1

function L4_1(A0_2, A1_2)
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
  L2_2 = A0_2.update_generate_time
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_season_start = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.next_generate
  return L1_2
end

L3_1.get_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_time
  L2_2 = L2_2(L3_2)
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L3_1.need_reset = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.get_begin_of_local_day
  L4_2 = L0_1.depths_chaos_settings
  L4_2 = L4_2.quest_reset_time
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 + 86400
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.info
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = A0_2.info
  L5_2 = L5_2.next_generate
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.next_generate = L4_2
end

L3_1.update_generate_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.info
  L2_2 = L2_2.next_generate
  if L2_2 == 0 then
    L3_2 = A0_2
    L2_2 = A0_2.on_season_start
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.seed
  L3_2 = A0_2.info
  L3_2 = L3_2.next_generate
  L5_2 = A0_2
  L4_2 = A0_2.clear
  L4_2(L5_2)
  L4_2 = A0_2.info
  L4_2.seed = L2_2
  L4_2 = A0_2.info
  L4_2.next_generate = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.generate
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_generate_time
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L3_1.update_daily_quests = L4_1
return L3_1
