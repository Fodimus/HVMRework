local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.start_at
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L2_1.check_season_includes = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L0_1.season_battle_weeks
  L1_2 = L1_2.by_id
  L2_2 = A0_2.state
  L2_2 = L2_2.current_week_id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L0_1.season_battle_weeks
  L2_2 = L2_2.by_season_id
  L3_2 = L1_2.season_id
  L2_2 = L2_2[L3_2]
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L3_2 = L3_2.next
  L4_2 = {}
  L5_2 = L2_2[1]
  L5_2 = L5_2.start_at
  L4_2.start_at = L5_2
  L5_2 = L3_2 or L5_2
  if L3_2 then
    L5_2 = L3_2.start_at
  end
  L4_2.end_at = L5_2
  L4_2.weeks = L2_2
  return L4_2
end

L2_1.get_season_info = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_finished
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = not L3_2
  return L3_2
end

L2_1.is_active = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2.state
    L3_2 = L3_2.current_week_id
    L3_2 = L3_2 ~= 0
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_need_week
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.season_id
  L5_2 = L2_2.season_id
  L4_2 = L4_2 ~= L5_2
  return L4_2
end

L2_1.is_finished = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.season_battle_weeks
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.start_at
  end
  return L2_2
end

L2_1.get_week_end = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.season_battle_weeks
  L1_2 = L1_2.by_id
  L2_2 = A0_2.state
  L2_2 = L2_2.current_week_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L2_1.current_week = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = L0_1.season_battle_weeks
    L3_2 = L3_2.by_id_sorted
    L2_2 = L3_2[1]
  end
  L3_2 = L2_2.start_at
  if A1_2 < L3_2 then
    L3_2 = nil
    return L3_2
  end
  while true do
    L3_2 = L2_2.next
    if not L3_2 then
      break
    end
    L3_2 = L2_2.next
    L3_2 = L3_2.start_at
    if A1_2 < L3_2 then
      break
    end
    L2_2 = L2_2.next
  end
  return L2_2
end

L2_1.get_need_week = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_2
  L1_2 = L1_2.clear
  L1_2(L2_2)
  L1_2 = A0_2.bank
  L2_2 = L1_2
  L1_2 = L1_2.clear
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.season_rewards
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.perks
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.season_static_quests
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.season_daily_quests
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
  L1_2 = A0_2.offer
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
end

L2_1.reset = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_need_week
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = tonumber
  L5_2 = A0_2.state
  L5_2 = L5_2.current_week_id
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 == 0
  L6_2 = A0_2
  L5_2 = A0_2.reset
  L5_2(L6_2)
  if L4_2 then
    L5_2 = A0_2.offer
    L6_2 = L5_2
    L5_2 = L5_2.check_low_start
    L7_2 = A1_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L3_2.season
  L5_2 = L5_2.first_week
  L7_2 = A0_2
  L6_2 = A0_2.accept_weeks
  L8_2 = L5_2
  L9_2 = L3_2
  L10_2 = A1_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = true
  return L6_2
end

L2_1.start_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_finish_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L2_2 = true
  return L2_2
end

L2_1.finish_season = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.current_week
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.season
    L2_2 = L2_2.season_levels
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = {}
  ::lbl_10::
  return L2_2
end

L2_1.get_battle_pass_donate_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.by_level
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.donate
  return L4_2
end

L2_1.get_battle_pass_donate = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_battle_pass_donate_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.by_level
  L4_2 = L4_2[A2_2]
  L5_2 = L3_2.ds
  L5_2 = L5_2.donate
  L6_2 = L4_2.donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = L3_2.ds
  L6_2 = L6_2.donate
  L7_2 = L4_2.advanced_donate_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  if 0 < L5_2 then
    L7_2 = L2_1.check_season_includes
    L8_2 = A1_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
  end
  L7_2 = L2_1.check_season_includes
  L8_2 = A1_2
  L9_2 = L6_2
  L7_2 = L7_2 or 0 < L6_2 and L7_2
  return L7_2
end

L2_1.has_battle_pass_for = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = "golden"
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_battle_pass_donate_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.by_level
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.donate_id
  if not L4_2 then
    L4_2 = true
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_season_info
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.has_battle_pass_for
    L7_2 = L4_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
  end
  return L5_2
end

L2_1.has_battle_pass = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.level
    L8_2 = A0_2
    L7_2 = A0_2.has_battle_pass
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L1_2.by_id_sorted
      L8_2 = L5_2 + 1
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L7_2 = log
        L7_2 = L7_2.info
        L8_2 = "[season battle] can not purchase next pass, all already purchased"
        L7_2(L8_2)
        return
      else
        L7_2 = L1_2.by_id_sorted
        L8_2 = L5_2 + 1
        L7_2 = L7_2[L8_2]
        L7_2 = L7_2.level
        return L7_2
      end
    end
  end
end

L2_1.get_next_pass_level = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = next
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = "common"
    return L2_2
  end
  L2_2 = L1_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.level
    L9_2 = A0_2
    L8_2 = A0_2.has_battle_pass
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      return L7_2
    end
  end
end

L2_1.get_my_pass_level = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.progress
  return L1_2
end

L2_1.get_progress = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.progress
  L3_2 = L3_2 + A1_2
  L2_2.progress = L3_2
end

L2_1.add_progress = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = A0_2.state
  L2_2 = L2_2.progress_purchase_number
  L2_2 = L2_2 + 1
  L1_2.progress_purchase_number = L2_2
end

L2_1.add_progress_purchase = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.season_battle_settings
  L1_2 = L1_2.dynamic_progress_season_start
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.season_id
  if L1_2 > L2_2 then
    L3_2 = L0_1.season_battle_settings
    L3_2 = L3_2.reward_purchase_cost
    return L3_2
  end
  L3_2 = A0_2.state
  L3_2 = L3_2.progress_purchase_number
  L3_2 = L3_2 + 1
  L4_2 = L0_1.season_rewards_progress
  L4_2 = L4_2.by_number_sorted
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L3_2
  L7_2 = #L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2 = L5_2
  L5_2 = L4_2[L3_2]
  L5_2 = L5_2.gems
  return L5_2
end

L2_1.get_progress_price = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.rewards
  L4_2 = L4_2.by_id_sorted
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.reward_type
    L12_2 = L1_1.extra_reward_type
    L12_2 = L12_2.perk
    if L11_2 == L12_2 then
      L11_2 = L10_2.reward_id
      if L11_2 == A1_2 then
        L5_2 = L5_2 + 1
      end
    end
    if A2_2 <= L5_2 then
      L11_2 = L10_2.progress_target
      L12_2 = L10_2.level_name
      return L11_2, L12_2
    end
  end
  L6_2 = #L4_2
  L6_2 = L4_2[L6_2]
  L6_2 = L6_2.progress_target
  L7_2 = #L4_2
  L7_2 = L4_2[L7_2]
  L7_2 = L7_2.level_name
  return L6_2, L7_2
end

L2_1.find_perk_level_progress_target = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.rewards
  L3_2 = L3_2.by_id_sorted
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.reward_type
    L11_2 = L1_1.extra_reward_type
    L11_2 = L11_2.perk
    if L10_2 == L11_2 then
      L10_2 = L9_2.reward_id
      L11_2 = A1_2.reward_id
      if L10_2 == L11_2 then
        L4_2 = L4_2 + 1
      end
    end
    L10_2 = A1_2.id
    L11_2 = L9_2.id
    if L10_2 == L11_2 then
      return L4_2
    end
  end
  L5_2 = 0
  return L5_2
end

L2_1.find_perk_level_from_reward = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.season_battle_weeks
  L1_2 = L1_2.by_id
  L2_2 = A0_2.state
  L2_2 = L2_2.current_week_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.season
  end
  return L2_2
end

L2_1.get_season_def = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L2_1.is_unlocked = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    L3_2 = nil
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.next
    if L3_2 then
      L4_2 = L3_2.start_at
      if A1_2 >= L4_2 then
        L4_2 = true
        return L4_2
      end
      L4_2 = false
      L5_2 = L3_2.start_at
      return L4_2, L5_2
    end
  else
    L3_2 = false
    L4_2 = nil
    return L3_2, L4_2
  end
  L3_2 = false
  L4_2 = nil
  return L3_2, L4_2
end

L2_1.need_update_week = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.state
  L5_2 = A2_2.id
  L4_2.current_week_id = L5_2
  while A1_2 do
    L4_2 = A1_2.season_id
    L5_2 = A2_2.season_id
    if L4_2 == L5_2 then
      L4_2 = A0_2.root
      L4_2 = L4_2.season_static_quests
      L5_2 = L4_2
      L4_2 = L4_2.accept_quests
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
    if A1_2 == A2_2 then
      break
    end
    A1_2 = A1_2.next
  end
  L4_2 = A2_2.start_at
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A3_2 - L4_2
  L6_2 = L6_2 / 86400
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 * 24
  L6_2 = L6_2 * 60
  L6_2 = L6_2 * 60
  L4_2 = L4_2 + L6_2
  L6_2 = A0_2.root
  L6_2 = L6_2.season_daily_quests
  L7_2 = L6_2
  L6_2 = L6_2.generate
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.state
  L6_2.daily_generated_at = L4_2
end

L2_1.accept_weeks = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "not current"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_need_week
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    L5_2 = "not next"
    return L4_2, L5_2
  end
  L4_2 = L3_2.id
  L5_2 = L2_2.id
  if L4_2 == L5_2 then
    L4_2 = false
    L5_2 = "not changed"
    return L4_2, L5_2
  end
  L4_2 = L2_2.season_id
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.season_id
  if L4_2 ~= L5_2 then
    L5_2 = false
    L6_2 = "season changed"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.accept_weeks
  L7_2 = L2_2
  L8_2 = L3_2
  L9_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = true
  return L5_2
end

L2_1.update_week = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.need_finish_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L0_1.season_battle_weeks
  L2_2 = L2_2.by_id_sorted
  L2_2 = L2_2[1]
  L3_2 = L2_2.start_at
  L3_2 = A1_2 >= L3_2
  return L3_2
end

L2_1.need_start_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_finished
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.bank
  L3_2 = L2_2
  L2_2 = L2_2.has_resources
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.season_rewards
  L4_2 = L3_2
  L3_2 = L3_2.has_available
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = L3_2
  end
  return L4_2
end

L2_1.need_finish_season = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.current_week
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_need_week
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.id
    L5_2 = L2_2.id
    if L4_2 ~= L5_2 then
      L4_2 = false
      return L4_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_daily_quests_refresh_time
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2 >= L4_2
  return L5_2
end

L2_1.need_update_daily_quests = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  L2_2 = L2_2.daily_generated_at
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2 - L2_2
  L4_2 = L4_2 / 86400
  L3_2 = L3_2(L4_2)
  if 0 < L3_2 then
    L4_2 = A0_2.state
    L4_2 = L4_2.daily_generated_at
    L5_2 = L3_2 * 24
    L5_2 = L5_2 * 60
    L5_2 = L5_2 * 60
    L4_2 = L4_2 + L5_2
    L5_2 = A0_2.root
    L5_2 = L5_2.season_daily_quests
    L6_2 = L5_2
    L5_2 = L5_2.generate
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.state
    L5_2.daily_generated_at = L4_2
  end
end

L2_1.update_daily_quests = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "season_battle:process_login"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.need_update_week
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "season_battle:need_update_week"
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_week
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_active
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.need_update_daily_quests
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.update_daily_quests
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
  L2_2 = A0_2.offer
  L3_2 = L2_2
  L2_2 = L2_2.process_login
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.process_login = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.daily_generated_at
  L1_2 = L1_2 + 86400
  return L1_2
end

L2_1.get_daily_quests_refresh_time = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_season_info
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2.weeks
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2.quests
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = A0_2
      L14_2 = A0_2.check_variant
      L16_2 = L13_2.id
      L17_2 = "daily"
      L18_2 = A1_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      if L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L2_2
        L16_2 = L0_1.season_quests
        L16_2 = L16_2.by_id
        L17_2 = L13_2.id
        L16_2 = L16_2[L17_2]
        L14_2(L15_2, L16_2)
      end
    end
  end
  return L2_2
end

L2_1.get_daily_quests_available = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L0_1.season_quests
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = ipairs
  L6_2 = L4_2.variants
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.category
    if L10_2 == A2_2 then
      L10_2 = L9_2.level_from
      if A3_2 >= L10_2 then
        L10_2 = L9_2.level_to
        if L10_2 then
          L10_2 = L9_2.level_to
          if not (A3_2 <= L10_2) then
            goto lbl_23
          end
        end
        L10_2 = true
        return L10_2
      end
    end
    ::lbl_23::
  end
  L5_2 = false
  return L5_2
end

L2_1.check_variant = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    A1_2 = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.rewards
  L3_2 = L3_2.by_id_sorted
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.reward_type
    L10_2 = L1_1.extra_reward_type
    L10_2 = L10_2.perk
    if L9_2 == L10_2 then
      L9_2 = A0_2.root
      L9_2 = L9_2.season_rewards
      L10_2 = L8_2.id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.taken_at
      if A1_2 < L10_2 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_battle_pass_donate_def
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L4_2.by_level
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.has_battle_pass
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = L9_2.donate_id
      L11_2 = L9_2.additional_features
      if L11_2 then
        L11_2 = next
        L12_2 = L9_2.additional_features
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L11_2 = A0_2.root
          L11_2 = L11_2.donate
          L11_2 = L11_2[L10_2]
          L12_2 = L11_2.last_purchased_at
          if A1_2 < L12_2 then
            L13_2 = true
            return L13_2
          end
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L2_1.has_new_perks = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    A1_2 = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.rewards
  L3_2 = L3_2.by_id_sorted
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.reward_type
    L11_2 = L1_1.extra_reward_type
    L11_2 = L11_2.perk
    if L10_2 == L11_2 then
      L10_2 = A0_2.root
      L10_2 = L10_2.season_rewards
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2.taken_at
      if A1_2 < L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L4_2
        L13_2 = L9_2.reward_id
        L11_2(L12_2, L13_2)
      end
    end
  end
  return L4_2
end

L2_1.get_new_perks_id = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_season_def
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.current_week
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L5_2.next
    end
    L6_2 = false
    while L5_2 do
      L7_2 = L5_2.season_id
      L8_2 = L4_2.id
      if L7_2 ~= L8_2 then
        break
      end
      L7_2 = L4_2.first_week
      if L5_2 ~= L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A1_2
        L9_2 = {}
        L9_2.name = "season_week"
        L10_2 = L5_2.start_at
        L9_2.time = L10_2
        L9_2.config = A3_2
        L7_2(L8_2, L9_2)
        L6_2 = true
      end
      L5_2 = L5_2.next
    end
    L7_2 = L5_2 or L7_2
    if L5_2 then
      L7_2 = L5_2.season_id
    end
    L8_2 = L7_2 or L8_2
    if L7_2 then
      L8_2 = L0_1.season_battle_seasons
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
    end
    if L8_2 then
      L9_2 = L8_2.first_week
      if L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A1_2
        L11_2 = {}
        L11_2.name = "season_start"
        L12_2 = L8_2.first_week
        L12_2 = L12_2.start_at
        L11_2.time = L12_2
        L11_2.config = A3_2
        L9_2(L10_2, L11_2)
        L9_2 = A0_2.root
        L9_2 = L9_2.season_static_quests
        L10_2 = L9_2
        L9_2 = L9_2.has_uncompleted
        L11_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 or L6_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A1_2
          L11_2 = {}
          L11_2.name = "season_end"
          L12_2 = L8_2.first_week
          L12_2 = L12_2.start_at
          L12_2 = L12_2 - 259200
          L11_2.time = L12_2
          L11_2.config = A3_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.is_unlocked
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_need_week
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = L0_1.season_battle_seasons
        L5_2 = L5_2.by_id_sorted
        L5_2 = L5_2[1]
        if L5_2 then
          L6_2 = L5_2.first_week
          if L6_2 then
            L6_2 = table
            L6_2 = L6_2.insert
            L7_2 = A1_2
            L8_2 = {}
            L8_2.name = "season_start"
            L9_2 = L5_2.first_week
            L9_2 = L9_2.start_at
            L8_2.time = L9_2
            L8_2.config = A3_2
            L6_2(L7_2, L8_2)
          end
        end
      end
    end
  end
end

L2_1.schedule_notifications = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = nil
  L5_2 = L0_1.season_battle_weeks
  L5_2 = L5_2.by_id
  L6_2 = A0_2.state
  L6_2 = L6_2.current_week_id
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[season_battle] do_purchase error: not found week for id "
    L8_2 = A0_2.state
    L8_2 = L8_2.current_week_id
    L6_2(L7_2, L8_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_battle_pass_donate_def
  L6_2 = L6_2(L7_2)
  L7_2 = pairs
  L8_2 = L6_2.by_id
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.donate_id
    if L12_2 then
      L12_2 = L11_2.donate_id
      L12_2 = L12_2 == A3_2
    end
    L13_2 = L11_2.advanced_donate_id
    if L13_2 then
      L13_2 = L11_2.advanced_donate_id
      L13_2 = L13_2 == A3_2
    end
    if L12_2 or L13_2 then
      L4_2 = L11_2.level
      break
    end
  end
  if not L4_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[season_battle] do_purchase error: not found pass for "
    L9_2 = A3_2
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = L5_2.season
  L7_2 = L7_2.first_week
  while L7_2 do
    L8_2 = L7_2.season_id
    L9_2 = L5_2.season_id
    if L8_2 == L9_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.season_static_quests
      L9_2 = L8_2
      L8_2 = L8_2.accept_quests
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    if L7_2 == L5_2 then
      break
    end
    L7_2 = L7_2.next
  end
  L8_2 = A0_2.offer
  L9_2 = L8_2
  L8_2 = L8_2.is_active
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = A0_2.offer
    L9_2 = L8_2
    L8_2 = L8_2.get_bonus
    L8_2 = L8_2(L9_2)
    L10_2 = A0_2
    L9_2 = A0_2.add_progress
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.offer
    L10_2 = L9_2
    L9_2 = L9_2.on_purchase
    L11_2 = A1_2.exec_time
    L9_2(L10_2, L11_2)
  end
  L8_2 = L0_1.battle_pass_rewards
  L8_2 = L8_2.by_donate_id
  L8_2 = L8_2[A3_2]
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = ipairs
  L10_2 = L8_2.rewards
  if not L10_2 then
    L10_2 = {}
  end
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A2_2
    L14_2 = A2_2.add_item
    L16_2 = A1_2
    L17_2 = L13_2
    L18_2 = {}
    L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = L13_2.type
    L15_2 = L1_1.extra_reward_type
    L15_2 = L15_2.season_battle_progress
    if L14_2 == L15_2 then
      L14_2 = L13_2.amount
      A2_2.season_battle_progress = L14_2
      L14_2 = A2_2.rewards
      if not L14_2 then
        L14_2 = {}
        A2_2.rewards = L14_2
      end
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A2_2.rewards
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
end

L2_1.do_purchase = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L1_2 = L1_2.season_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_max_show_progress
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle_safe
  L3_2 = L2_2
  L2_2 = L2_2.get_show_progress
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = L1_2
    L5_2 = L2_2
    return L3_2(L4_2, L5_2)
  end
  return L1_2
end

L2_1.get_show_progress = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L1_2 = L1_2.season_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_max_progress
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle_safe
  L3_2 = L2_2
  L2_2 = L2_2.get_show_progress
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = L1_2
    L5_2 = L2_2
    return L3_2(L4_2, L5_2)
  end
  return L1_2
end

L2_1.get_max_season_progress = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.current_week
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.season
  return L2_2
end

L2_1.current_season_def = L3_1
return L2_1
