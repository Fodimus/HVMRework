local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 86400

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.settings
  L1_2 = L1_2.campaign_battle_pass
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L0_1.settings
  L1_2 = L1_2.campaign_bp_stage
  if A0_2 ~= L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = true
  return L1_2
end

L2_1.is_available = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.info
  L2_2.started_at = A1_2
  L2_2 = A0_2.info
  L3_2 = L0_1.settings
  L3_2 = L3_2.campaign_version
  L2_2.version = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.info
  L4_2 = L2_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.rand32
  L4_2 = L4_2(L5_2)
  L3_2.seed = L4_2
end

L2_1.start = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.started_at
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.is_started = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_finish
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = not L2_2
  end
  return L2_2
end

L2_1.is_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.info
    L2_2 = L2_2.started_at
    L3_2 = L0_1.settings
    L3_2 = L3_2.campaign_bp_life_time
    L2_2 = L2_2 + L3_2
    L2_2 = A1_2 > L2_2
  end
  return L2_2
end

L2_1.is_finish = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.started_at
  return L1_2
end

L2_1.get_start_time = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L1_2 = L1_2.started_at
  L2_2 = L0_1.settings
  L2_2 = L2_2.campaign_bp_life_time
  L1_2 = L1_2 + L2_2
  return L1_2
end

L2_1.get_end_time = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.version
  if L1_2 ~= 2 then
    L1_2 = A0_2.info
    L1_2 = L1_2.version
    if L1_2 ~= 3 then
      L1_2 = A0_2.info
      L1_2 = L1_2.version
      if L1_2 ~= 4 then
        goto lbl_16
      end
    end
  end
  L1_2 = L0_1.settings
  L1_2 = L1_2.campaign_bp_v2_donate_id
  do return L1_2 end
  ::lbl_16::
  L1_2 = L0_1.settings
  L1_2 = L1_2.campaign_bp_donate_id
  return L1_2
end

L2_1.get_donate_id = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_donate_id
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.campaign_bp_rewards
  L2_2 = L2_2.by_donate_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = {}
  end
  return L2_2
end

L2_1.get_rewards = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2.rewards
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L7_2 = A0_2[L7_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_taken
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = false
      return L8_2
    end
  end
  L2_2 = true
  return L2_2
end

L2_1.all_taken = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2.rewards
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = A0_2[L8_2]
    L10_2 = L8_2
    L9_2 = L8_2.can_be_taken
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L2_1.has_reward = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = 0
  L2_2 = A0_2.root
  L2_2 = L2_2.stages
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
    L11_2 = 0
    L12_2 = ipairs
    L13_2 = L7_2.levels
    L13_2 = L13_2.by_level_sorted
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L2_2
      L17_2 = L2_2.get_stars_progress
      L19_2 = L8_2
      L20_2 = L16_2.level
      L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2)
      L11_2 = L11_2 + L17_2
    end
    L1_2 = L1_2 + L11_2
    L13_2 = L2_2
    L12_2 = L2_2.get_chapter_stars
    L14_2 = L8_2
    L12_2 = L12_2(L13_2, L14_2)
    L1_2 = L1_2 + L12_2
  end
  return L1_2
end

L2_1.calc_all_stars = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_donate_id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2.last_purchased_at
  L3_2 = 0 < L3_2
  return L3_2
end

L2_1.have_pass = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2.rewards
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = {}
    L9_2.id = L6_2
    L9_2.def = L7_2
    L10_2 = A0_2[L6_2]
    L9_2.model = L10_2
    L1_2[L8_2] = L9_2
  end
  return L1_2
end

L2_1.dump_rewards = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.reward_mail
  L1_2 = L1_2 ~= 0
  return L1_2
end

L2_1.is_rewarded = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_rewarded
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_finish
    L4_2 = A1_2.exec_time
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.info
      L3_2 = A1_2.exec_time
      L2_2.reward_mail = L3_2
      L3_2 = A0_2
      L2_2 = A0_2.calc_all_stars
      L2_2 = L2_2(L3_2)
      L4_2 = A0_2
      L3_2 = A0_2.has_reward
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.send_reward_mail
        L5_2 = A1_2
        L6_2 = L2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L2_1.process_login = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.exec_time
  L4_2 = {}
  L5_2 = L1_1.mail_type
  L5_2 = L5_2.default
  L4_2.type = L5_2
  L4_2.title = "campaign_bp.reward_mail.title"
  L4_2.text = "campaign_bp.reward_mail.text"
  L4_2.created_at = L3_2
  L5_2 = L0_1.settings
  L5_2 = L5_2.campaign_bp_letter_time
  L5_2 = L3_2 + L5_2
  L4_2.remove_at = L5_2
  L4_2.accept_action = "get_mail_reward"
  L5_2 = {}
  L5_2.button = "take"
  L4_2.text_params = L5_2
  L5_2 = {}
  L4_2.rewards = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    L11_2 = A0_2[L11_2]
    L13_2 = L11_2
    L12_2 = L11_2.can_be_taken
    L14_2 = A2_2
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L13_2 = L11_2
      L12_2 = L11_2.collect_in_mail
      L14_2 = L4_2.rewards
      L15_2 = L3_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.add_mail
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
end

L2_1.send_reward_mail = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return A1_2
  end
  L4_2 = L0_1.settings
  L4_2 = L4_2.campaign_notification_time
  L5_2 = L0_1.settings
  L5_2 = L5_2.campaign_notification_global
  L6_2 = nil
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.get_context
  L7_2 = L7_2(L8_2)
  if L5_2 then
    L9_2 = L7_2
    L8_2 = L7_2.get_begin_of_the_day
    L10_2 = L4_2
    L11_2 = L3_1
    L11_2 = A2_2 + L11_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L6_2 = L8_2
  else
    L9_2 = L7_2
    L8_2 = L7_2.get_begin_of_local_day
    L10_2 = L4_2
    L11_2 = L3_1
    L11_2 = A2_2 + L11_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L6_2 = L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.is_active
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A1_2
    L10_2 = {}
    L10_2.name = "campaign_bp"
    L10_2.time = L6_2
    L10_2.config = A3_2
    L10_2.is_night = false
    L8_2(L9_2, L10_2)
  end
  return A1_2
end

L2_1.schedule_notifications = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2.saved_stone_id = A1_2
  L2_2 = true
  return L2_2
end

L2_1.set_hero_stone = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_donate
    if L11_2 then
      L4_2 = L9_2
      break
    end
  end
  if not L4_2 then
    return
  end
  L6_2 = A0_2.info
  L6_2 = L6_2.version
  if L6_2 == 2 then
    L6_2 = A0_2[L4_2]
    L7_2 = L6_2
    L6_2 = L6_2.take
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2.info
  L6_2 = L6_2.version
  if L6_2 == 3 then
    L6_2 = A0_2.info
    L6_2 = L6_2.saved_stone_id
    if L6_2 then
      L6_2 = A0_2[L4_2]
      L7_2 = L6_2
      L6_2 = L6_2.take
      L8_2 = A2_2
      L9_2 = A3_2
      L10_2 = A0_2.info
      L10_2 = L10_2.saved_stone_id
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
  L6_2 = A0_2.info
  L6_2 = L6_2.version
  if L6_2 == 4 then
    L6_2 = L0_1.settings
    L6_2 = L6_2.campaign_bp_v4_item_id
    if L6_2 then
      L6_2 = A0_2[L4_2]
      L7_2 = L6_2
      L6_2 = L6_2.take
      L8_2 = A2_2
      L9_2 = A3_2
      L10_2 = L0_1.settings
      L10_2 = L10_2.campaign_bp_v4_item_id
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L2_1.do_purchase = L4_1
return L2_1
