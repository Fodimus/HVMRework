local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.timetable_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.rune_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.endless_bank_model"
L7_1 = L7_1(L8_1)
L8_1 = L2_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "titans_story"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.titans_story
  L4_2 = A0_2
  L3_2 = A0_2.get_active_def_at
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.titans_story
  L4_2 = L4_2.by_id_sorted
  L5_2 = #L4_2
  L5_2 = L4_2[L5_2]
  if L2_2 then
    L6_2 = L2_2.level
    if L6_2 then
      L6_2 = L2_2.level
      if L6_2 ~= 0 then
        L6_2 = A0_2.root
        L6_2 = L6_2.user
        L6_2 = L6_2.team
        L6_2 = L6_2.level
        L7_2 = L2_2.level
        if L6_2 < L7_2 then
          L6_2 = {}
          L7_2 = L2_2.name
          L6_2.name = L7_2
          L6_2.def = L2_2
          L6_2.active = false
          return L6_2
        end
      end
    end
  end
  L6_2 = A0_2.started_at
  if 0 < L6_2 then
    if L3_2 then
      L6_2 = A0_2.started_at
      L7_2 = L3_2.start_at
      if L6_2 == L7_2 then
        goto lbl_77
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.get_active_def_at
    L8_2 = A0_2.started_at
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = false
    if L6_2 then
      L9_2 = A0_2
      L8_2 = A0_2.has_donate_reward
      L10_2 = L6_2.start_at
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L8_2 or L7_2
      if L8_2 then
        L8_2 = A0_2.started_at
        L9_2 = L6_2.length
        L8_2 = L8_2 + L9_2
        L9_2 = L0_1.titans_story_settings
        L9_2 = L9_2.donate_reward_take_time
        L8_2 = L8_2 + L9_2
        L7_2 = A1_2 < L8_2
      end
    end
    L8_2 = {}
    L9_2 = L2_2.name
    L8_2.name = L9_2
    L9_2 = L3_2 or L9_2
    if not L3_2 then
      L9_2 = L5_2
    end
    L8_2.def = L9_2
    L8_2.active = false
    L8_2.need_complete = true
    L8_2.need_collect_rewards = L7_2
    L10_2 = A0_2
    L9_2 = A0_2.get_next_start
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.start_at = L9_2
    return L8_2
  end
  ::lbl_77::
  if L3_2 then
    L6_2 = {}
    L7_2 = L3_2.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L7_2 = L3_2.start_at
    L6_2.start_at = L7_2
    L7_2 = L3_2.start_at
    L8_2 = L3_2.length
    L7_2 = L7_2 + L8_2
    L6_2.end_at = L7_2
    L7_2 = A0_2.started_at
    L8_2 = L3_2.start_at
    L7_2 = L7_2 == L8_2
    L6_2.active = L7_2
    L7_2 = A0_2.started_at
    L8_2 = L3_2.start_at
    L7_2 = L7_2 ~= L8_2
    L6_2.need_start = L7_2
    return L6_2
  end
  if L5_2 then
    L6_2 = {}
    L7_2 = L5_2.name
    L6_2.name = L7_2
    L6_2.def = L5_2
    L7_2 = L5_2.start_at
    L6_2.start_at = L7_2
    L6_2.active = false
    return L6_2
  end
end

L8_1.get_info = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L8_1.is_active = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.titans_story
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 >= L8_2 then
      L8_2 = L7_2.start_at
      L9_2 = L7_2.length
      L8_2 = L8_2 + L9_2
      if A1_2 <= L8_2 then
        return L7_2
      end
    end
  end
end

L8_1.get_active_def_at = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.titans_story
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.titans_story
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2.start_at
    else
      break
    end
  end
  return L2_2
end

L8_1.get_next_start = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_start
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need start titans_story"
  L4_2(L5_2)
  ::lbl_13::
  A0_2.rewards = 0
  A0_2.progress = 0
  L4_2 = L3_2.start_at
  A0_2.started_at = L4_2
end

L8_1.start = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_complete
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need complete titans_story"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = L3_2.need_collect_rewards
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.take_left_rewards
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  A0_2.progress = 0
  A0_2.rewards = 0
  A0_2.started_at = 0
  A0_2.endless_chest_taken = 0
end

L8_1.complete = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_def_at
  L5_2 = A0_2.started_at
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_taken_rewards
  L4_2, L5_2 = L4_2(L5_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_action_rewards
  L8_2 = L3_2.start_at
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2.donate
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.num
    L12_2 = L5_2[L12_2]
    if not L12_2 then
      L12_2 = L11_2.type
      L13_2 = L3_1.reward_type
      L13_2 = L13_2.synergy
      if L12_2 ~= L13_2 then
        L13_2 = A0_2
        L12_2 = A0_2.can_take_reward
        L14_2 = A0_2.started_at
        L15_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if L12_2 then
          L13_2 = A0_2
          L12_2 = A0_2.take_one_reward
          L14_2 = A1_2
          L15_2 = A2_2
          L16_2 = L11_2
          L12_2(L13_2, L14_2, L15_2, L16_2)
        end
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A2_2.chests_rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A2_2
    L12_2 = A2_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L7_2 = ipairs
  L8_2 = A2_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A2_2
    L12_2 = A2_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
end

L8_1.take_left_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L2_2.free = L3_2
  L3_2 = {}
  L2_2.donate = L3_2
  L3_2 = {}
  L2_2.def_list = L3_2
  L3_2 = {}
  L2_2.def = L3_2
  L3_2 = {}
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  L6_2 = L6_2.rewards
  L7_2 = ipairs
  L8_2 = L6_2.list
  L8_2 = L8_2.by_num_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.need_donate
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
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
  L2_2.free = L3_2
  L2_2.donate = L4_2
  L7_2 = L6_2.list
  L7_2 = L7_2.by_num_sorted
  L2_2.def_list = L7_2
  L7_2 = L6_2.list
  L7_2 = L7_2.by_num
  L2_2.def = L7_2
  return L2_2
end

L8_1.get_action_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_action_rewards
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = {}
  return L3_2
end

L8_1.get_main_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = #A1_2
    if 0 < L2_2 then
      L2_2 = table
      L2_2 = L2_2.concat
      L3_2 = A1_2
      L4_2 = ";"
      L2_2 = L2_2(L3_2, L4_2)
      A0_2.rewards = L2_2
  end
  else
    A0_2.rewards = 0
  end
end

L8_1.save_completed_rewards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.rewards
  if L3_2 == 0 then
    L3_2 = L1_2
    L4_2 = L2_2
    return L3_2, L4_2
  end
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A0_2.rewards
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L2_2[L7_2] = true
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L8_1.get_taken_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L8_1.is_trophy_reward_taken = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L8_1.has_trophy_reward = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.progress
  return L1_2
end

L8_1.get_progress = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.progress
  L2_2 = L2_2 + A1_2
  A0_2.progress = L2_2
end

L8_1.add_synergy = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.titans_story_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L8_1.get_pass_donate_id = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.titans_story_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L8_1.get_advanced_pass_donate_id = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.need_complete
    if not L4_2 then
      L4_2 = L2_2.start_at
      L5_2 = L2_2.def
      L5_2 = L5_2.length
      L4_2 = L4_2 + L5_2
      if A1_2 < L4_2 then
        L4_2 = 0 < L3_2
        return L4_2
    end
  end
  else
    L4_2 = L2_2.need_collect_rewards
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_active_def_at
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2 or L5_2
      L5_2 = L4_2 and 0 < L3_2
      return L5_2
    else
      L4_2 = false
      return L4_2
    end
  end
end

L8_1.has_donate_pass = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_advanced_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.need_complete
    if not L4_2 then
      L4_2 = L2_2.start_at
      L5_2 = L2_2.def
      L5_2 = L5_2.length
      L4_2 = L4_2 + L5_2
      if A1_2 < L4_2 then
        L4_2 = 0 < L3_2
        return L4_2
    end
  end
  else
    L4_2 = L2_2.need_collect_rewards
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_active_def_at
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2 or L5_2
      L5_2 = L4_2 and 0 < L3_2
      return L5_2
    else
      L4_2 = false
      return L4_2
    end
  end
end

L8_1.has_advance_donate_pass = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_taken_rewards
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = ipairs
  L6_2 = L2_2.donate
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.progress_target
    L12_2 = A0_2
    L11_2 = A0_2.get_progress
    L11_2 = L11_2(L12_2)
    if L10_2 > L11_2 then
      break
    end
    L11_2 = A0_2
    L10_2 = A0_2.can_take_reward
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L10_2 = L9_2.num
      L10_2 = L4_2[L10_2]
      if not L10_2 then
        L10_2 = true
        L11_2 = L9_2.num
        return L10_2, L11_2
      end
    end
  end
  L5_2 = false
  return L5_2
end

L8_1.has_donate_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_taken_rewards
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = ipairs
  L6_2 = L2_2.def_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.progress_target
    L12_2 = A0_2
    L11_2 = A0_2.get_progress
    L11_2 = L11_2(L12_2)
    if L10_2 > L11_2 then
      break
    end
    L11_2 = A0_2
    L10_2 = A0_2.can_take_reward
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L10_2 = L9_2.num
      L10_2 = L4_2[L10_2]
      if not L10_2 then
        L10_2 = true
        L11_2 = L9_2.num
        return L10_2, L11_2
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.endless_bank_ready
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L8_1.has_reward = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_progress
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.progress_target
  if L3_2 < L4_2 then
    L3_2 = false
    L4_2 = "not enough progress"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_advanced_pass_donate_id
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.need_donate
  if L4_2 then
    L4_2 = A2_2.need_donate
    L6_2 = A0_2
    L5_2 = A0_2.get_pass_donate_id
    L5_2 = L5_2(L6_2)
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.has_donate_pass
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.has_advance_donate_pass
        L6_2 = A1_2
        L4_2 = L4_2(L5_2, L6_2)
        if not L4_2 then
          L4_2 = false
          L5_2 = "doesnt have pass"
          return L4_2, L5_2
        end
      end
    end
    L4_2 = A2_2.need_donate
    if L4_2 == L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2.has_advance_donate_pass
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L4_2 = false
        L5_2 = "doesnt have advance pass"
        return L4_2, L5_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L8_1.can_take_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_action_rewards
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2[A3_2]
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "titans_story action no def for reward"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.can_take_reward
  L8_2 = A1_2.exec_time
  L9_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L8_2 = A2_2.throw
    L9_2 = "titans_story action "
    L10_2 = L7_2
    L9_2 = L9_2 .. L10_2
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_taken_rewards
  L8_2, L9_2 = L8_2(L9_2)
  L10_2 = L9_2[A3_2]
  if L10_2 then
    L10_2 = A2_2.throw
    L11_2 = "titans_story action reward already taken"
    L10_2(L11_2)
  end
  L10_2 = A2_2.chests
  if not L10_2 then
    L10_2 = {}
    A2_2.chests = L10_2
  end
  L10_2 = A2_2.rewards
  if not L10_2 then
    L10_2 = {}
    A2_2.rewards = L10_2
  end
  L10_2 = A2_2.chests_rewards
  if not L10_2 then
    L10_2 = {}
    A2_2.chests_rewards = L10_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.take_one_reward
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = L5_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L10_2 = ipairs
  L11_2 = A2_2.chests_rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A2_2
    L15_2 = A2_2.add_item
    L17_2 = A1_2
    L18_2 = L14_2
    L19_2 = {}
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L10_2 = ipairs
  L11_2 = A2_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A2_2
    L15_2 = A2_2.add_item
    L17_2 = A1_2
    L18_2 = L14_2
    L19_2 = {}
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2.get_taken_rewards
  L10_2, L11_2 = L10_2(L11_2)
  L12_2 = table
  L12_2 = L12_2.insert
  L13_2 = L10_2
  L14_2 = A3_2
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.save_completed_rewards
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
end

L8_1.take_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2.type
  L5_2 = L3_1.extra_reward_type
  L5_2 = L5_2.none
  if L4_2 == L5_2 then
    L4_2 = A3_2.tag
    if L4_2 ~= "" then
      L5_2 = A0_2
      L4_2 = A0_2.take_chest
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  else
    L4_2 = A3_2.type
    L5_2 = L3_1.extra_reward_type
    L5_2 = L5_2.soul_stone_rnd
    if L4_2 == L5_2 then
      L4_2 = L5_1.drop_soul_stone_rnd
      L5_2 = A1_2
      L6_2 = A3_2
      L7_2 = A2_2.chests_rewards
      L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A2_2.chests
      L8_2 = {}
      L8_2.type = "heroes"
      L8_2.level = L5_2
      L8_2.mechanics = "titans_story"
      L8_2.rewards = L4_2
      L6_2(L7_2, L8_2)
    else
      L4_2 = A3_2.type
      L5_2 = L3_1.extra_reward_type
      L5_2 = L5_2.legend_soul_stone_rnd
      if L4_2 == L5_2 then
        L4_2 = L5_1.drop_legend_soul_stone_rnd
        L5_2 = A1_2
        L6_2 = A3_2
        L7_2 = A2_2.chests_rewards
        L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A2_2.chests
        L8_2 = {}
        L8_2.type = "legend"
        L8_2.level = L5_2
        L8_2.mechanics = "titans_story"
        L8_2.rewards = L4_2
        L6_2(L7_2, L8_2)
      else
        L4_2 = A3_2.type
        L5_2 = L3_1.extra_reward_type
        L5_2 = L5_2.titan_soul_stone_rnd
        if L4_2 == L5_2 then
          L4_2 = L5_1.drop_titan_soul_stone_rnd
          L5_2 = A1_2
          L6_2 = A3_2
          L7_2 = A2_2.chests_rewards
          L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
          L6_2 = table
          L6_2 = L6_2.insert
          L7_2 = A2_2.chests
          L8_2 = {}
          L8_2.type = "heroes"
          L8_2.level = L5_2
          L8_2.mechanics = "titans_story"
          L8_2.rewards = L4_2
          L6_2(L7_2, L8_2)
        else
          L4_2 = A3_2.type
          L5_2 = L3_1.extra_reward_type
          L5_2 = L5_2.legend_titan_soul_stone_rnd
          if L4_2 == L5_2 then
            L4_2 = L5_1.drop_legend_titan_soul_stone_rnd
            L5_2 = A1_2
            L6_2 = A3_2
            L7_2 = A2_2.chests_rewards
            L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
            L6_2 = table
            L6_2 = L6_2.insert
            L7_2 = A2_2.chests
            L8_2 = {}
            L8_2.type = "legend"
            L8_2.level = L5_2
            L8_2.mechanics = "titans_story"
            L8_2.rewards = L4_2
            L6_2(L7_2, L8_2)
          else
            L4_2 = A3_2.type
            L5_2 = L3_1.extra_reward_type
            L5_2 = L5_2.rune_rnd
            if L4_2 == L5_2 then
              L5_2 = A0_2
              L4_2 = A0_2.collect_random_runes
              L6_2 = A1_2
              L7_2 = A3_2
              L8_2 = A2_2
              L4_2(L5_2, L6_2, L7_2, L8_2)
            else
              L4_2 = table
              L4_2 = L4_2.insert
              L5_2 = A2_2.rewards
              L6_2 = {}
              L7_2 = A3_2.type
              L6_2.type = L7_2
              L7_2 = A3_2.id
              L6_2.id = L7_2
              L7_2 = A3_2.amount
              L6_2.amount = L7_2
              L7_2 = A3_2.tag
              L6_2.tag = L7_2
              L4_2(L5_2, L6_2)
            end
          end
        end
      end
    end
  end
end

L8_1.take_one_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A3_2.amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "titans_story"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.chests_rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L8_1.take_chest = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.tag
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L6_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L8_1.collect_random_runes = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = 0
    L4_2 = L2_2.free
    L5_2 = L2_2.free
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L3_2 = L4_2.progress_target
    L5_2 = L3_2
    L7_2 = A0_2
    L6_2 = A0_2.get_progress
    L6_2, L7_2 = L6_2(L7_2)
    return L5_2, L6_2, L7_2
  end
end

L8_1.get_endless_bank_progress = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_donate_pass
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.has_advance_donate_pass
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = A2_2.throw
      L7_2 = "does not have pass"
      L6_2(L7_2)
    end
  end
  L6_2 = L7_1
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_price
  L8_2 = A3_2
  L9_2 = A0_2.endless_chest_taken
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1
  L8_2 = L7_2
  L7_2 = L7_2.get_progress_endless_bank
  L9_2 = A3_2
  L10_2 = A0_2.endless_chest_taken
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L5_2 - L4_2
  L8_2 = L8_2 - L7_2
  if L6_2 <= L8_2 then
    L9_2 = A2_2.chests
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests = L9_2
    L9_2 = A2_2.rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.rewards = L9_2
    L9_2 = A2_2.chests_rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests_rewards = L9_2
    L9_2 = A0_2.endless_chest_taken
    L9_2 = L9_2 + 1
    A0_2.endless_chest_taken = L9_2
    L9_2 = 1
    L11_2 = A0_2
    L10_2 = A0_2.has_advance_donate_pass
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = L0_1.titans_story_settings
      L9_2 = L10_2.advanced_pass_endless_bank_multiplier
    end
    L10_2 = A3_2.type
    L11_2 = L3_1.extra_reward_type
    L11_2 = L11_2.titan_soul_stone_rnd
    if L10_2 == L11_2 then
      L10_2 = L5_1.drop_titan_soul_stone_rnd
      L11_2 = A1_2
      L12_2 = {}
      L13_2 = A3_2.amount
      L13_2 = L13_2 * L9_2
      L12_2.amount = L13_2
      L13_2 = A2_2.chests_rewards
      L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.chests
      L14_2 = {}
      L14_2.type = "heroes"
      L14_2.level = L11_2
      L14_2.mechanics = "endless_bank"
      L14_2.rewards = L10_2
      L12_2(L13_2, L14_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = A3_2
      L10_2(L11_2, L12_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.chests_rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
  else
    L9_2 = A2_2.throw
    L10_2 = "action max chest opened"
    L9_2(L10_2)
  end
end

L8_1.take_endless_bank_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.has_donate_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.titans_story
    L6_2 = L7_1
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_price
    L8_2 = L5_2
    L9_2 = A0_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L7_1
    L8_2 = L7_2
    L7_2 = L7_2.get_progress_endless_bank
    L9_2 = L5_2
    L10_2 = A0_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L7_2
    if L6_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L8_1.endless_bank_ready = L9_1
return L8_1
