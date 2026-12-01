local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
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
L5_1 = L2_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "story_event"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = true
    L4_2 = A0_2.started_at
    L3_2.start_at = L4_2
    L4_2 = A0_2.started_at
    L5_2 = L2_2.length
    L4_2 = L4_2 + L5_2
    L3_2.end_at = L4_2
    return L3_2
  else
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = false
    L4_2 = A0_2.started_at
    L3_2.start_at = L4_2
    return L3_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.reward_mail
  L1_2 = L1_2 ~= 0
  return L1_2
end

L5_1.is_rewarded = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.story_event
  L4_2 = A0_2
  L3_2 = A0_2.is_rewarded
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.started_at
    if 0 < L3_2 then
      L3_2 = A1_2.exec_time
      L4_2 = A0_2.started_at
      L5_2 = L2_2.length
      L4_2 = L4_2 + L5_2
      if L3_2 > L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.complete
        L5_2 = A1_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L5_1.process_login = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L0_1.story_event_settings
  L1_2 = L1_2.unlock_stage_id
  if A0_2 ~= L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = true
  return L1_2
end

L5_1.is_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_all_rewards_collected
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.story_event
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.started_at
  L3_2 = 0 < L3_2
  return L3_2
end

L5_1.is_active = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_taken_rewards
  L1_2, L2_2 = L1_2(L2_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2.def_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.num
    L9_2 = L2_2[L9_2]
    if not L9_2 then
      L9_2 = false
      return L9_2
    end
  end
  L4_2 = true
  return L4_2
end

L5_1.is_all_rewards_collected = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.started_at
  if 0 < L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.story_event_settings
  L2_2 = L2_2.max_level
  if L1_2 > L2_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_stage_stars
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.story_event_settings
  L2_2 = L2_2.max_stars_count
  if L1_2 > L2_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = true
  return L1_2
end

L5_1.need_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "no need start story_event"
    L2_2(L3_2)
    return
  end
  A0_2.started_at = A1_2
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "no need complete story_event"
    L3_2(L4_2)
  end
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_taken_rewards
  L4_2, L5_2 = L4_2(L5_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_stars
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = L3_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.type
      L7_3 = A0_3.type
      if L6_3 == L7_3 then
        L6_3 = L5_3.id
        if L6_3 then
          L6_3 = L5_3.id
          L7_3 = A0_3.id
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        L6_3 = L5_3.tag
        if L6_3 then
          L6_3 = L5_3.tag
          L7_3 = A0_3.tag
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        return L5_3
      end
      ::lbl_24::
    end
    L1_3 = false
    return L1_3
  end
  
  L10_2 = A0_2
  L9_2 = A0_2.get_action_rewards
  L9_2 = L9_2(L10_2)
  L10_2 = ipairs
  L11_2 = L9_2.def_list
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.num
    L15_2 = L5_2[L15_2]
    if not L15_2 then
      L16_2 = A0_2
      L15_2 = A0_2.can_take_reward
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = L6_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      if L15_2 then
        L15_2 = L8_2
        L16_2 = L14_2
        L15_2 = L15_2(L16_2)
        L16_2 = L14_2.type
        L16_2 = L7_2[L16_2]
        if L16_2 and L15_2 then
          L16_2 = L15_2.amount
          L17_2 = L14_2.amount
          L16_2 = L16_2 + L17_2
          L15_2.amount = L16_2
        else
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L3_2
          L18_2 = {}
          L19_2 = L14_2.type
          L18_2.type = L19_2
          L19_2 = L14_2.id
          L18_2.id = L19_2
          L19_2 = L14_2.amount
          L18_2.amount = L19_2
          L19_2 = L14_2.tag
          L18_2.tag = L19_2
          L16_2(L17_2, L18_2)
          L16_2 = L14_2.type
          L7_2[L16_2] = true
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L4_2
        L18_2 = L14_2.num
        L16_2(L17_2, L18_2)
      end
    end
  end
  L10_2 = #L3_2
  if 0 < L10_2 then
    L10_2 = {}
    L11_2 = L3_1.mail_type
    L11_2 = L11_2.default
    L10_2.type = L11_2
    L10_2.title = "action.story_event.title"
    L10_2.text = "action.story_event_complete.text"
    L10_2.accept_action = "get_mail_reward"
    L11_2 = A1_2.exec_time
    L10_2.created_at = L11_2
    L11_2 = A1_2.exec_time
    L12_2 = L0_1.story_event_settings
    L12_2 = L12_2.compensation_letter_time
    L11_2 = L11_2 + L12_2
    L10_2.remove_at = L11_2
    L10_2.rewards = L3_2
    L11_2 = {}
    L11_2.is_action = "story_event"
    L10_2.text_params = L11_2
    L11_2 = A1_2.ds
    L11_2 = L11_2.inbox
    L12_2 = L11_2
    L11_2 = L11_2.add_mail
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.save_completed_rewards
    L13_2 = L4_2
    L11_2(L12_2, L13_2)
  end
  L10_2 = A1_2.exec_time
  A0_2.reward_mail = L10_2
end

L5_1.complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_stage_stars
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_action_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2.def_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.progress_target
    if L1_2 < L8_2 then
      L8_2 = L7_2.progress_target
      L8_2 = L8_2 - L1_2
      return L8_2
    end
  end
  L3_2 = 0
  return L3_2
end

L5_1.get_progress_for_next_reward = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = {}
  L1_2.free = L2_2
  L2_2 = {}
  L1_2.donate = L2_2
  L2_2 = {}
  L1_2.def_list = L2_2
  L2_2 = {}
  L1_2.def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass_donate_id
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.story_event_settings
  L4_2 = "rewards_tier_"
  L5_2 = L2_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = "rewards"
  end
  L4_2 = {}
  L5_2 = {}
  L6_2 = L0_1.story_event_rewards
  L6_2 = L6_2.by_name
  L6_2 = L6_2[L3_2]
  L7_2 = ipairs
  L8_2 = L6_2.list
  L8_2 = L8_2.by_num_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.need_donate
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L1_2.free = L4_2
  L1_2.donate = L5_2
  L7_2 = L6_2.list
  L7_2 = L7_2.by_num_sorted
  L1_2.def_list = L7_2
  L7_2 = L6_2.list
  L7_2 = L7_2.by_num
  L1_2.def = L7_2
  return L1_2
end

L5_1.get_action_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_action_rewards
    return L3_2(L4_2)
  end
  L3_2 = {}
  return L3_2
end

L5_1.get_main_rewards = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.save_completed_rewards = L6_1

function L6_1(A0_2)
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

L5_1.get_taken_rewards = L6_1

function L6_1(A0_2, A1_2, A2_2)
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

L5_1.is_trophy_reward_taken = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.has_trophy_reward = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L1_2 = L1_2.stages
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L0_1.chapters
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = A0_2.root
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.check_chapter_unlock
    L11_2 = L8_2
    L12_2 = 1
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    if not L9_2 then
      break
    end
    L11_2 = ipairs
    L12_2 = L0_1.chapters
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L8_2]
    L12_2 = L12_2.levels
    L12_2 = L12_2.by_level_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = L1_2
      L16_2 = L1_2.get_stars_progress
      L18_2 = L8_2
      L19_2 = L15_2.level
      L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
      L2_2 = L2_2 + L16_2
    end
  end
  return L2_2
end

L5_1.get_stage_stars = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L0_1.story_event_settings
  L1_2 = L1_2.pass_donate_id
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_geo_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.enabled
  if not L4_2 then
    L4_2 = L1_2
  end
  return L4_2
end

L5_1.get_pass_donate_id = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L0_1.story_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_geo_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.enabled
  if not L4_2 then
    L4_2 = L1_2
  end
  return L4_2
end

L5_1.get_advanced_pass_donate_id = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L4_2 = 0 < L3_2
  return L4_2
end

L5_1.has_donate_pass = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L4_2 = 0 < L3_2
  return L4_2
end

L5_1.has_advance_donate_pass = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.get_action_rewards
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_taken_rewards
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = ipairs
  L7_2 = L3_2.def_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.can_take_reward
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    if L11_2 then
      L11_2 = L10_2.num
      L11_2 = L5_2[L11_2]
      if not L11_2 then
        L11_2 = true
        L12_2 = L10_2.num
        return L11_2, L12_2
      end
    end
    L11_2 = L10_2.progress_target
    if A2_2 < L11_2 then
      break
    end
  end
  L6_2 = false
  return L6_2
end

L5_1.has_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.progress_target
  if A3_2 < L4_2 then
    L4_2 = false
    L5_2 = "not enough stars"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_advanced_pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2.need_donate
  if L5_2 then
    L5_2 = A2_2.need_donate
    L7_2 = A0_2
    L6_2 = A0_2.get_pass_donate_id
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = A0_2
      L5_2 = A0_2.has_donate_pass
      L7_2 = A1_2.exec_time
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.has_advance_donate_pass
        L7_2 = A1_2.exec_time
        L5_2 = L5_2(L6_2, L7_2)
        if not L5_2 then
          L5_2 = false
          L6_2 = "doesnt have pass"
          return L5_2, L6_2
        end
      end
    end
    L5_2 = A2_2.need_donate
    if L5_2 == L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.has_advance_donate_pass
      L7_2 = A1_2.exec_time
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L5_2 = false
        L6_2 = "doesnt have advance pass"
        return L5_2, L6_2
      end
    end
  end
  L5_2 = true
  return L5_2
end

L5_1.can_take_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_action_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.def
  L5_2 = L5_2[A3_2]
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "story_event action no def for reward"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.can_take_reward
  L8_2 = A1_2
  L9_2 = L5_2
  L11_2 = A0_2
  L10_2 = A0_2.get_stage_stars
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  if not L6_2 then
    L8_2 = A2_2.throw
    L9_2 = "story_event action "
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
    L11_2 = "story_event action reward already taken"
    L10_2(L11_2)
  end
  L10_2 = {}
  A2_2.chests = L10_2
  L10_2 = {}
  A2_2.rewards = L10_2
  L10_2 = L5_2.type
  L11_2 = L3_1.extra_reward_type
  L11_2 = L11_2.none
  if L10_2 == L11_2 then
    L10_2 = L5_2.tag
    if L10_2 ~= "" then
      L11_2 = A0_2
      L10_2 = A0_2.take_chest
      L12_2 = A1_2
      L13_2 = A2_2
      L14_2 = L5_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  else
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = {}
    L13_2 = L5_2.type
    L12_2.type = L13_2
    L13_2 = L5_2.id
    L12_2.id = L13_2
    L13_2 = L5_2.amount
    L12_2.amount = L13_2
    L13_2 = L5_2.tag
    L12_2.tag = L13_2
    L10_2(L11_2, L12_2)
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

L5_1.take_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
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
    L13_2.mechanics = "story"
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
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L5_1.take_chest = L6_1
return L5_1
