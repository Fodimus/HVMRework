local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.quests_processor"
L4_1 = L4_1(L5_1)
L5_1 = {}

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.fix_time
  if L2_2 then
    L2_2 = A0_2.fix_time
    if 0 < L2_2 then
      L2_2 = L4_1.day_reset_time
      L2_2 = L2_2()
      L3_2 = A0_2.root
      L3_2 = L3_2.user
      L3_2 = L3_2.stats
      L3_2 = L3_2.tz
      L4_2 = L3_1.day_of_time
      L5_2 = A0_2.fix_time
      L5_2 = L5_2 + L3_2
      L5_2 = L5_2 - L2_2
      L4_2 = L4_2(L5_2)
      L5_2 = L3_1.day_of_time
      L6_2 = A1_2 + L3_2
      L6_2 = L6_2 - L2_2
      L5_2 = L5_2(L6_2)
      if L4_2 >= L5_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.fixed_today = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.fixed_today
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.group_id
    return L2_2
  else
    L2_2 = nil
    L3_2 = ipairs
    L4_2 = L2_1.chests_daily
    L4_2 = L4_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.root
      L8_2 = L8_2.user
      L8_2 = L8_2.team
      L8_2 = L8_2.level
      L9_2 = L7_2.min_level
      if L8_2 < L9_2 then
        break
      end
      L2_2 = L7_2.id
    end
    return L2_2
  end
end

L5_1.get_group = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.fixed_today
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.max_quests
    return L2_2
  else
    L2_2 = 0
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_context
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L2_1.quests_daily
    L5_2 = L5_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L9_2 = L9_2.quests_daily
      L10_2 = tostring
      L11_2 = L8_2.id
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2[L10_2]
      L10_2 = L8_2.chest_point
      if L10_2 then
        L10_2 = L9_2.state
        L11_2 = L0_1.quest_state
        L11_2 = L11_2.inactive
        if L10_2 == L11_2 then
          L10_2 = L8_2.show_locked
          if not L10_2 then
            goto lbl_44
          end
          L10_2 = L3_2.quests_processor
          L11_2 = L10_2
          L10_2 = L10_2.check_triggers
          L12_2 = L9_2
          L13_2 = A1_2
          L14_2 = true
          L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
          if not L10_2 then
            goto lbl_44
          end
        end
        L2_2 = L2_2 + 1
      end
      ::lbl_44::
    end
    return L2_2
  end
end

L5_1.get_max_availavle_quests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.fixed_today
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2.root
  L4_2 = L4_2.quests_daily
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.chest_point
    if L8_2 then
      L8_2 = L7_2.state
      L9_2 = L0_1.quest_state
      L9_2 = L9_2.taken
      if L8_2 == L9_2 then
        L2_2 = L2_2 + 1
      end
    end
  end
  return L2_2
end

L5_1.get_curr_progress = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_group
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.group_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_max_availavle_quests
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.max_quests = L2_2
  A0_2.fix_time = A1_2
  A0_2.chest_id_taken = 0
end

L5_1.fix = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.fixed_today
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.group_id
    L2_2.group_id = L4_2
    L4_2 = A0_2.max_quests
    L2_2.max_quests = L4_2
    L4_2 = A0_2.chest_id_taken
    L2_2.chest_id_taken = L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.get_group
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.group_id = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_max_availavle_quests
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.max_quests = L4_2
    L2_2.chest_id_taken = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_curr_progress
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.curr_progress = L4_2
  L4_2 = L2_2.curr_progress
  L5_2 = L2_2.max_quests
  if L4_2 > L5_2 then
    L4_2 = L2_2.max_quests
    L2_2.curr_progress = L4_2
  end
  L4_2 = L2_1.chests_daily
  L4_2 = L4_2.by_id
  L5_2 = L2_2.group_id
  L4_2 = L4_2[L5_2]
  L5_2 = 1
  L6_2 = L2_2.chest_id_taken
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = {}
    L10_2 = L0_1.chest_daily_state
    L10_2 = L10_2.taken
    L9_2.state = L10_2
    L10_2 = L4_2.chests
    L10_2 = L10_2.by_chest_id
    L10_2 = L10_2[L8_2]
    L10_2 = L10_2.progress_target
    L9_2.progress_target = L10_2
    L10_2 = L4_2.chests
    L10_2 = L10_2.by_chest_id
    L10_2 = L10_2[L8_2]
    L9_2.def = L10_2
    L3_2[L8_2] = L9_2
  end
  L5_2 = L2_2.chest_id_taken
  L5_2 = L5_2 + 1
  L6_2 = L4_2.chests
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = {}
    L10_2 = L0_1.chest_daily_state
    L10_2 = L10_2.active
    L9_2.state = L10_2
    L10_2 = L4_2.chests
    L10_2 = L10_2.by_chest_id
    L10_2 = L10_2[L8_2]
    L10_2 = L10_2.progress_target
    L9_2.progress_target = L10_2
    L10_2 = L4_2.chests
    L10_2 = L10_2.by_chest_id
    L10_2 = L10_2[L8_2]
    L9_2.def = L10_2
    L3_2[L8_2] = L9_2
  end
  L5_2 = L4_2.chests
  L5_2 = #L5_2
  L5_2 = L3_2[L5_2]
  L6_2 = L2_2.max_quests
  L5_2.progress_target = L6_2
  L5_2 = L2_2.chest_id_taken
  L5_2 = L5_2 + 1
  L6_2 = L3_2[L5_2]
  if L6_2 then
    L6_2 = L2_2.curr_progress
    L7_2 = L3_2[L5_2]
    L7_2 = L7_2.progress_target
    if L6_2 >= L7_2 then
      L6_2 = L3_2[L5_2]
      L7_2 = L0_1.chest_daily_state
      L7_2 = L7_2.ready
      L6_2.state = L7_2
    end
  end
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L5_1.get_info = L6_1
return L5_1
