local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L8_1 = "model.drop"
L7_1 = L7_1(L8_1)
L8_1 = L2_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "festive_event"
L9_1 = 86400

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L8_1.get_local_time = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L8_1.is_active = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.festive_event
  L2_2 = L2_2.by_id_sorted
  L4_2 = A0_2
  L3_2 = A0_2.get_next_event
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = #L2_2
    L3_2 = L2_2[L3_2]
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_active_def_at
  L6_2 = A1_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_1.challenge_action_state
  L5_2 = L5_2.disabled
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L7_2 = L3_2.level
  if L6_2 < L7_2 then
    L6_2 = {}
    L7_2 = L8_1.name
    L6_2.name = L7_2
    L7_2 = L4_2 or L7_2
    if not L4_2 then
      L7_2 = L3_2
    end
    L6_2.def = L7_2
    L6_2.active = false
    L6_2.state = L5_2
    return L6_2
  end
  L6_2 = A0_2.season_id
  if 0 < L6_2 then
    if L4_2 then
      L6_2 = A0_2.season_id
      L7_2 = L4_2.id
      if L6_2 == L7_2 then
        goto lbl_68
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.get_last_active_def
    L6_2 = L6_2(L7_2)
    L7_2 = false
    if L6_2 then
      L9_2 = A0_2
      L8_2 = A0_2.has_avail_trophy_reward
      L10_2 = L6_2.start_at
      L10_2 = L10_2 + 1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L8_2
    end
    L8_2 = {}
    L9_2 = L8_1.name
    L8_2.name = L9_2
    L9_2 = L4_2 or L9_2
    if not L4_2 then
      L9_2 = L3_2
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
    L8_2.state = L5_2
    return L8_2
  end
  ::lbl_68::
  if L4_2 then
    L6_2 = L3_1.challenge_action_state
    L5_2 = L6_2.active
    L6_2 = {}
    L7_2 = L8_1.name
    L6_2.name = L7_2
    L6_2.def = L4_2
    L7_2 = L4_2.start_at
    L6_2.start_at = L7_2
    L7_2 = L4_2.start_at
    L8_2 = L4_2.length
    L7_2 = L7_2 + L8_2
    L6_2.end_at = L7_2
    L7_2 = A0_2.season_id
    L8_2 = L4_2.id
    L7_2 = L7_2 == L8_2
    L6_2.active = L7_2
    L7_2 = A0_2.season_id
    L8_2 = L4_2.id
    L7_2 = L7_2 ~= L8_2
    L6_2.need_start = L7_2
    L6_2.state = L5_2
    return L6_2
  end
  if L3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_prev_event
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L3_2.start_at
    L8_2 = L3_2.announcement
    L7_2 = L7_2 - L8_2
    L8_2 = nil
    L9_2 = L3_2.start_at
    if A1_2 < L9_2 and A1_2 >= L7_2 then
      L9_2 = L3_1.challenge_action_state
      L5_2 = L9_2.anonce
    elseif L6_2 then
      L9_2 = L6_2.end_at
      L10_2 = L0_1.festive_event_settings
      L10_2 = L10_2.collect_reward_state
      L8_2 = L9_2 + L10_2
      if A1_2 <= L8_2 then
        L9_2 = L3_1.challenge_action_state
        L5_2 = L9_2.finished
      end
    end
    L9_2 = {}
    L10_2 = L8_1.name
    L9_2.name = L10_2
    L9_2.def = L3_2
    L9_2.prev_def = L6_2
    L10_2 = L3_2.start_at
    L9_2.start_at = L10_2
    L9_2.active = false
    L9_2.state = L5_2
    L9_2.collect_reward_end = L8_2
    return L9_2
  end
end

L8_1.get_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.festive_event
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.festive_event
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

L8_1.get_next_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.festive_event
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.festive_event
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2
    else
      break
    end
  end
  return L2_2
end

L8_1.get_next_event = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L0_1.festive_event
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.end_at
    if A1_2 >= L8_2 then
      L2_2 = L7_2
    else
      break
    end
  end
  return L2_2
end

L8_1.get_prev_event = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L5_2 = "no need start festive_event"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.used_presale
  L6_2 = L3_2.def
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.inventory
    L5_2 = L4_2
    L4_2 = L4_2.clear_festive_items
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.reset_cache
  L4_2(L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.festive_quests
  L5_2 = L4_2
  L4_2 = L4_2.on_season_start
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_road
  L4_2(L5_2)
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "festive_offers"
  L4_2(L5_2, L6_2)
end

L8_1.start = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.drop_counter = 0
  A0_2.participation_id = 0
  A0_2.collections = 0
  A0_2.video_count = 0
  A0_2.last_by_gems = 0
  A0_2.buy_by_gems = 0
end

L8_1.reset_cache = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = "no need complete festive_event"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.card_compensation
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.clear_festive_items
  L4_2(L5_2)
  A0_2.season_id = 0
end

L8_1.complete = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[festive_event] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.get_full_pass_rewards
  L8_2 = A3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L6_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L3_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = L12_2.amount
      if 0 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L3_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = L12_2.type
      L14_2 = L3_1.extra_reward_type
      L14_2 = L14_2.festive_item
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.generate_festive_items_drop
        L15_2 = A3_2
        L16_2 = A1_2.rand
        L17_2 = L12_2.amount
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L14_2 = ipairs
        L15_2 = L13_2
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        for L17_2, L18_2 in L14_2, L15_2, L16_2 do
          L19_2 = false
          L20_2 = ipairs
          L21_2 = L7_2
          L20_2, L21_2, L22_2 = L20_2(L21_2)
          for L23_2, L24_2 in L20_2, L21_2, L22_2 do
            L25_2 = L18_2.id
            L26_2 = L24_2.id
            if L25_2 == L26_2 then
              L25_2 = L24_2.amount
              L26_2 = L18_2.amount
              L25_2 = L25_2 + L26_2
              L24_2.amount = L25_2
              L19_2 = true
            end
          end
          if not L19_2 then
            L20_2 = table
            L20_2 = L20_2.insert
            L21_2 = L7_2
            L22_2 = L18_2
            L20_2(L21_2, L22_2)
          end
        end
      else
        L13_2 = L12_2.type
        L14_2 = L3_1.extra_reward_type
        L14_2 = L14_2.titans_rune_rnd
        if L13_2 ~= L14_2 then
          L13_2 = L12_2.type
          L14_2 = L3_1.extra_reward_type
          L14_2 = L14_2.rune_rnd
          if L13_2 ~= L14_2 then
            goto lbl_114
          end
        end
        L14_2 = A0_2
        L13_2 = A0_2.collect_random_runes
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = A2_2
        L18_2 = L12_2.type
        L19_2 = L3_1.extra_reward_type
        L19_2 = L19_2.titans_rune_rnd
        L18_2 = L18_2 == L19_2
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        goto lbl_119
        ::lbl_114::
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    ::lbl_119::
  end
  L8_2 = L7_2[1]
  if L8_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    A2_2.festive_items = L7_2
  end
end

L8_1.do_purchase = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.scores = 0
  A0_2.trophy_rewards = 0
end

L8_1.reset_road = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.scores
  return L1_2
end

L8_1.get_current_progress = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_current_progress
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L2_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.progress_target
      if L3_2 < L9_2 then
        L9_2 = L8_2.progress_target
        L9_2 = L9_2 - L3_2
        return L9_2
      end
    end
  end
  L3_2 = 0
  return L3_2
end

L8_1.get_progress_for_next_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.progress_target
      return L4_2
    end
  end
  L3_2 = 0
  return L3_2
end

L8_1.get_max_trophy_progress = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.start_at
    if A1_2 >= L3_2 then
      L3_2 = L2_2.end_at
      if A1_2 <= L3_2 then
        return L2_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_active_at_time_season = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_at_time_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.road
    L3_2 = L3_2.list
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_trophy_rewards = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    return L4_2
  end
  L4_2 = nil
  return L4_2
end

L8_1.get_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_at_time_season
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L8_1.is_trophy_reward_taken = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.trophy_rewards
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

L8_1.has_trophy_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = L7_2.id
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L8_1.has_avail_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_at_time_season
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    L5_2 = "season not active"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_trophy_rewards
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_trophy_reward_taken
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = false
      L6_2 = "taken"
      return L5_2, L6_2
    end
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.is_donate
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_current_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2.progress_target
      if L6_2 >= L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.has_pass
        L8_2 = A2_2
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = L6_2
        L8_2 = "need pass"
        return L7_2, L8_2
      else
        L6_2 = false
        L7_2 = "low progress"
        return L6_2, L7_2
      end
    else
      L7_2 = A0_2
      L6_2 = A0_2.get_current_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2.progress_target
      L6_2 = L6_2 >= L7_2
      return L6_2
    end
  end
  L5_2 = false
  L6_2 = "no road"
  return L5_2, L6_2
end

L8_1.is_trophy_reward_available = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    A0_2.trophy_rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.trophy_rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.trophy_rewards = L2_2
  end
end

L8_1.set_trophy_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scores
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 + L3_2
  A0_2.scores = L2_2
end

L8_1.add_scores = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = false
    L6_2 = "season not active"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.has_trophy_reward
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "trophy reward already taken"
    L5_2(L6_2)
  end
  L5_2 = {}
  A2_2.rewards = L5_2
  L5_2 = {}
  A2_2.chests_rewards = L5_2
  L5_2 = {}
  A2_2.chests = L5_2
  L5_2 = L4_2.def
  L5_2 = L5_2.road
  L5_2 = L5_2.list
  if L5_2 then
    L6_2 = L5_2.by_id
    L6_2 = L6_2[A3_2]
    if L6_2 then
      L6_2 = L5_2.by_id
      L6_2 = L6_2[A3_2]
      L8_2 = A0_2
      L7_2 = A0_2.get_current_progress
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2.progress_target
      if L7_2 < L8_2 then
        L8_2 = A2_2.throw
        L9_2 = "not enough progress"
        L8_2(L9_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = A3_2
      L11_2 = A1_2.exec_time
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L8_2 = A2_2.throw
        L9_2 = "trophy rewards is not avail"
        L8_2(L9_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.take_one_trophy_reward
      L10_2 = A1_2
      L11_2 = A2_2
      L12_2 = L6_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = ipairs
      L9_2 = A2_2.chests_rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
      L8_2 = ipairs
      L9_2 = A2_2.rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L14_2 = A2_2
        L13_2 = A2_2.add_item
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = {}
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_trophy_reward
  L8_2 = A3_2
  L6_2(L7_2, L8_2)
end

L8_1.take_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A3_2.reward_type
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.legend_soul_stone_rnd
  if L5_2 == L6_2 then
    L5_2 = A3_2.reward_variants
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = {}
    L6_2.variants = L5_2
    L7_2 = A3_2.reward_amount
    L7_2 = L7_2 / L5_2
    L6_2.amount = L7_2
    L7_2 = L5_1.drop_legend_soul_stone_rnd
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A2_2.chests_rewards
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.chests
    L11_2 = {}
    L11_2.type = "legend"
    L11_2.level = L8_2
    L12_2 = A4_2 or L12_2
    if not A4_2 then
      L12_2 = "festive_road"
    end
    L11_2.mechanics = L12_2
    L11_2.rewards = L7_2
    L9_2(L10_2, L11_2)
  else
    L5_2 = A3_2.reward_type
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2.soul_stone_rnd
    if L5_2 == L6_2 then
      L5_2 = A3_2.reward_variants
      if not L5_2 then
        L5_2 = 1
      end
      L6_2 = {}
      L6_2.variants = L5_2
      L7_2 = A3_2.reward_amount
      L7_2 = L7_2 / L5_2
      L6_2.amount = L7_2
      L7_2 = L5_1.drop_soul_stone_rnd
      L8_2 = A1_2
      L9_2 = L6_2
      L10_2 = A2_2.chests_rewards
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.chests
      L11_2 = {}
      L11_2.type = "heroes"
      L11_2.level = L8_2
      L12_2 = A4_2 or L12_2
      if not A4_2 then
        L12_2 = "festive_road"
      end
      L11_2.mechanics = L12_2
      L11_2.rewards = L7_2
      L9_2(L10_2, L11_2)
    else
      L5_2 = A3_2.reward_type
      L6_2 = L3_1.extra_reward_type
      L6_2 = L6_2.titan_soul_stone_rnd
      if L5_2 == L6_2 then
        L5_2 = A3_2.reward_variants
        if not L5_2 then
          L5_2 = 1
        end
        L6_2 = {}
        L6_2.variants = L5_2
        L7_2 = A3_2.reward_amount
        L7_2 = L7_2 / L5_2
        L6_2.amount = L7_2
        L7_2 = L5_1.drop_titan_soul_stone_rnd
        L8_2 = A1_2
        L9_2 = L6_2
        L10_2 = A2_2.chests_rewards
        L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.chests
        L11_2 = {}
        L11_2.type = "heroes"
        L11_2.level = L8_2
        L12_2 = A4_2 or L12_2
        if not A4_2 then
          L12_2 = "festive_road"
        end
        L11_2.mechanics = L12_2
        L11_2.rewards = L7_2
        L9_2(L10_2, L11_2)
      else
        L5_2 = A3_2.reward_type
        L6_2 = L3_1.extra_reward_type
        L6_2 = L6_2.legend_titan_soul_stone_rnd
        if L5_2 == L6_2 then
          L5_2 = A3_2.reward_variants
          if not L5_2 then
            L5_2 = 1
          end
          L6_2 = {}
          L6_2.variants = L5_2
          L7_2 = A3_2.reward_amount
          L7_2 = L7_2 / L5_2
          L6_2.amount = L7_2
          L7_2 = L5_1.drop_legend_titan_soul_stone_rnd
          L8_2 = A1_2
          L9_2 = L6_2
          L10_2 = A2_2.chests_rewards
          L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.chests
          L11_2 = {}
          L11_2.type = "legend"
          L11_2.level = L8_2
          L12_2 = A4_2 or L12_2
          if not A4_2 then
            L12_2 = "festive_road"
          end
          L11_2.mechanics = L12_2
          L11_2.rewards = L7_2
          L9_2(L10_2, L11_2)
        else
          L5_2 = A3_2.reward_type
          L6_2 = L3_1.extra_reward_type
          L6_2 = L6_2.rune_rnd
          if L5_2 == L6_2 then
            L6_2 = A0_2
            L5_2 = A0_2.collect_random_runes
            L7_2 = A1_2
            L8_2 = A3_2
            L9_2 = A2_2
            L5_2(L6_2, L7_2, L8_2, L9_2)
          else
            L5_2 = A3_2.reward_type
            L6_2 = L3_1.extra_reward_type
            L6_2 = L6_2.none
            if L5_2 == L6_2 then
              L6_2 = A0_2
              L5_2 = A0_2.take_chest
              L7_2 = A1_2
              L8_2 = A2_2
              L9_2 = A3_2
              L5_2(L6_2, L7_2, L8_2, L9_2)
            else
              L5_2 = A3_2.reward_type
              L6_2 = L3_1.extra_reward_type
              L6_2 = L6_2.common_soul_stone_rnd
              if L5_2 == L6_2 then
                L6_2 = A0_2
                L5_2 = A0_2.take_common_soul_stone
                L7_2 = A1_2
                L8_2 = A2_2
                L9_2 = A3_2
                L5_2(L6_2, L7_2, L8_2, L9_2)
              else
                L5_2 = table
                L5_2 = L5_2.insert
                L6_2 = A2_2.rewards
                L7_2 = {}
                L8_2 = A3_2.reward_type
                L7_2.type = L8_2
                L8_2 = A3_2.reward_id
                L7_2.id = L8_2
                L8_2 = A3_2.reward_amount
                L7_2.amount = L8_2
                L8_2 = A3_2.reward_tag
                L7_2.tag = L8_2
                L5_2(L6_2, L7_2)
              end
            end
          end
        end
      end
    end
  end
end

L8_1.take_one_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L7_2 = {}
  L8_2 = A1_2.rand
  L7_2.rand = L8_2
  L8_2 = A1_2.exec_time
  L7_2.at = L8_2
  L8_2 = L7_1
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L11_2 = L8_2
  L10_2 = L8_2.generate_common_soul_stone_rnd
  L12_2 = L9_2
  L13_2 = A3_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A2_2.chests_rewards
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = {}
  L10_2.type = "common_soul_stone"
  L10_2.level = L5_2
  L10_2.rewards = L9_2
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = A2_2.chests
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

L8_1.take_common_soul_stone = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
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
  L8_2 = A3_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "festive_road"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.reward_tag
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

L8_1.take_chest = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.reward_tag
  if not L6_2 then
    L6_2 = A2_2.tag
  end
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L6_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    if not L9_2 then
      L9_2 = A2_2.reward_amount
    end
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_27
    end
  end
  L6_2 = L6_1.get_rnd_runes
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.amount
  if not L9_2 then
    L9_2 = A2_2.reward_amount
  end
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  ::lbl_27::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2.rewards
    L14_2 = {}
    if A4_2 then
      L15_2 = L3_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_43
      end
    end
    L15_2 = L3_1.reward_type
    L15_2 = L15_2.rune
    ::lbl_43::
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L14_2.level = 1
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L6_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L8_1.collect_random_runes = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L8_1.get_pass_donate_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L8_1.get_advanced_pass_donate_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.legend_pass_donate_id
  return L1_2
end

L8_1.get_legend_pass_donate_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_full_pass
  L5_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_certain_donate_pass
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.legend_pass_donate_id
    L6_2 = L2_2.start_at
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if not L3_2 then
      goto lbl_20
    end
  end
  L3_2 = L0_1.festive_event_settings
  L3_2 = L3_2.legend_mult
  do return L3_2 end
  goto lbl_44
  ::lbl_20::
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L0_1.festive_event_settings
  L5_2 = L5_2.advanced_pass_donate_id
  L6_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L0_1.festive_event_settings
    L3_2 = L3_2.advanced_mult
    return L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.has_certain_donate_pass
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.pass_donate_id
    L6_2 = L2_2.start_at
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = L0_1.festive_event_settings
      L3_2 = L3_2.pass_mult
      return L3_2
    else
      L3_2 = 1
      return L3_2
    end
  end
  ::lbl_44::
end

L8_1.get_modifier = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = nil
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 then
    L3_2 = L4_2.def
  else
    L6_2 = A0_2
    L5_2 = A0_2.get_active_at_time_season
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  if L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.has_full_pass
    L7_2 = L4_2.start_at
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L0_1.festive_event_settings
      L7_2 = L7_2.legend_pass_donate_id
      L8_2 = L4_2.start_at
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if not L5_2 then
        goto lbl_31
      end
    end
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.legend_pass_donate_id
    do return L5_2 end
    goto lbl_52
    ::lbl_31::
    L6_2 = A0_2
    L5_2 = A0_2.has_certain_donate_pass
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.advanced_pass_donate_id
    L8_2 = L4_2.start_at
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = L0_1.festive_event_settings
      L5_2 = L5_2.advanced_pass_donate_id
      return L5_2
    else
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L0_1.festive_event_settings
      L7_2 = L7_2.pass_donate_id
      L8_2 = L4_2.start_at
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 then
        L5_2 = L0_1.festive_event_settings
        L5_2 = L5_2.pass_donate_id
        return L5_2
      end
    end
  end
  ::lbl_52::
  L5_2 = nil
  return L5_2
end

L8_1.get_pass = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = A2_2 or L4_2
  L4_2 = 0 < L3_2 and A2_2 and A2_2 < L3_2
  return L4_2
end

L8_1.has_certain_donate_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = {}
  L4_2 = L0_1.festive_event_settings
  L4_2 = L4_2.all_pass_donate_id_mid
  L5_2 = L0_1.festive_event_settings
  L5_2 = L5_2.all_pass_donate_id_cheap
  L6_2 = L0_1.festive_event_settings
  L6_2 = L6_2.all_pass_donate_id_full
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.has_certain_donate_pass
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L8_1.has_full_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_certain_donate_pass
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.pass_donate_id
    L6_2 = L2_2.start_at
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.has_certain_donate_pass
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.advanced_pass_donate_id
    L7_2 = L2_2.start_at
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.has_certain_donate_pass
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.legend_pass_donate_id
    L8_2 = L2_2.start_at
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.has_full_pass
    L8_2 = L2_2.start_at
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L3_2 or L7_2
    L7_2 = L4_2 or L7_2
    L7_2 = L5_2 or L7_2
    if not L3_2 and not L4_2 and not L5_2 then
      L7_2 = L6_2
    end
    return L7_2
  else
    L3_2 = false
    return L3_2
  end
end

L8_1.has_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_certain_donate_pass
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.pass_donate_id
    L6_2 = L2_2.start_at
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.has_certain_donate_pass
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.advanced_pass_donate_id
    L7_2 = L2_2.start_at
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.has_certain_donate_pass
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.legend_pass_donate_id
    L8_2 = L2_2.start_at
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.has_full_pass
    L8_2 = L2_2.start_at
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2 or L7_2
    if not (L3_2 and L4_2) or not L5_2 then
      L7_2 = L6_2
    end
    return L7_2
  else
    L3_2 = false
    return L3_2
  end
end

L8_1.has_all_passes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L0_1.festive_event_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L0_1.festive_event_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L0_1.festive_event_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = false
  L7_2 = L0_1.festive_event_settings
  L7_2 = L7_2.pass_donate_id
  if A1_2 == L7_2 then
    L6_2 = L4_2 or L6_2
    if L4_2 then
      L6_2 = L5_2
    end
  else
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.advanced_pass_donate_id
    if A1_2 == L7_2 then
      L6_2 = L3_2 or L6_2
      if L3_2 then
        L6_2 = L5_2
      end
    else
      L7_2 = L0_1.festive_event_settings
      L7_2 = L7_2.legend_pass_donate_id
      L6_2 = L3_2 or L6_2
      if A1_2 == L7_2 and L3_2 then
        L6_2 = L4_2
      end
    end
  end
  return L6_2
end

L8_1.is_last_pass_purchase = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = {}
  L4_2 = {}
  L3_2.rewards = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L0_1.festive_event_settings
    L5_2 = L5_2.all_pass_donate_id_full
    if A2_2 ~= L5_2 then
      L5_2 = L0_1.festive_event_settings
      L5_2 = L5_2.all_pass_donate_id_cheap
      if A2_2 ~= L5_2 then
        L5_2 = L0_1.festive_event_settings
        L5_2 = L5_2.all_pass_donate_id_mid
        if A2_2 ~= L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2.is_last_pass_purchase
          L7_2 = A2_2
          L8_2 = L4_2.start_at
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          if not L5_2 then
            goto lbl_84
          end
        end
      end
    end
    L5_2 = ipairs
    L6_2 = {}
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.pass_donate_id
    L8_2 = L0_1.festive_event_settings
    L8_2 = L8_2.advanced_pass_donate_id
    L9_2 = L0_1.festive_event_settings
    L9_2 = L9_2.legend_pass_donate_id
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.has_certain_donate_pass
      L12_2 = L9_2
      L13_2 = L4_2.start_at
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if not L10_2 then
        L10_2 = L0_1.festive_event_pass
        L10_2 = L10_2.by_donate_id
        L10_2 = L10_2[L9_2]
        L11_2 = ipairs
        L12_2 = L10_2.rewards
        if not L12_2 then
          L12_2 = {}
        end
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L3_2.rewards
          L18_2 = L15_2
          L16_2(L17_2, L18_2)
        end
      end
    end
    L5_2 = L0_1.festive_event_pass
    L5_2 = L5_2.by_donate_id
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.all_pass_donate_id_full
    L5_2 = L5_2[L6_2]
    L6_2 = ipairs
    L7_2 = L5_2.rewards
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    goto lbl_101
    ::lbl_84::
    L5_2 = L0_1.festive_event_pass
    L5_2 = L5_2.by_donate_id
    L5_2 = L5_2[A2_2]
    L6_2 = ipairs
    L7_2 = L5_2.rewards
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  ::lbl_101::
  return L3_2
end

L8_1.get_full_pass_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L0_1.festive_event_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L0_1.festive_event_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_2.start_at
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L0_1.festive_event_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = L2_2.start_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L3_2 and not L4_2 and not L5_2 then
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.all_pass_donate_id_full
    return L6_2
  elseif not L3_2 and not L4_2 and L5_2 then
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.all_pass_donate_id_cheap
    return L6_2
  elseif (not (not L3_2 or L4_2) or not L3_2 and L4_2) and not L5_2 then
    L6_2 = L0_1.festive_event_settings
    L6_2 = L6_2.all_pass_donate_id_mid
    return L6_2
  else
    L6_2 = nil
    return L6_2
  end
end

L8_1.get_full_reward_price_id = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_full_pass
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_14
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_14::
  L3_2 = true
  return L3_2
end

L8_1.is_single_pass_available = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.festive_event
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L8_1.get_last_active_def = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.start_at
  L4_2 = L4_2 + 1
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_rewards
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = ipairs
    L7_2 = L5_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A0_2
      L11_2 = A0_2.is_trophy_reward_available
      L13_2 = L10_2.id
      L14_2 = L4_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.take_one_trophy_reward
        L13_2 = A1_2
        L14_2 = A2_2
        L15_2 = L10_2
        L11_2(L12_2, L13_2, L14_2, L15_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A2_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.in_chest = true
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A2_2
    L11_2 = A2_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L8_1.collect_road_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.inventory
  L2_2 = L2_2.festive_items
  L2_2 = L2_2[A1_2]
  return L2_2
end

L8_1.get_element_count = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2.root
  L3_2 = L3_2.inventory
  L3_2 = L3_2.festive_items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L1_2 = L1_2 + L6_2
  end
  return L1_2
end

L8_1.get_all_elements_count = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_active_at_time_season
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 or A3_2 then
    L6_2 = 1
    L7_2 = L0_1.festive_event_settings
    L7_2 = L7_2.festive_elements
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = {}
      L12_2.id = L9_2
      L13_2 = A0_2.root
      L13_2 = L13_2.inventory
      L14_2 = L13_2
      L13_2 = L13_2.get_festive_item_count
      L15_2 = L9_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.count = L13_2
      L14_2 = A2_2
      L13_2 = A2_2.rand
      L13_2 = L13_2(L14_2)
      L12_2.rnd = L13_2
      L10_2(L11_2, L12_2)
    end
  end
  return L4_2
end

L8_1.get_all_active_elements = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = {}
  L6_2 = nil
  L8_2 = A0_2
  L7_2 = A0_2.get_all_active_elements
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = #L7_2
  if 0 < L8_2 then
    if A3_2 >= L8_2 then
      L9_2 = 1
      L10_2 = L9_2 * L8_2
      L10_2 = A3_2 - L10_2
      L11_2 = ipairs
      L12_2 = L7_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L5_2
        L18_2 = {}
        L19_2 = L3_1.reward_type
        L19_2 = L19_2.festive_item
        L18_2.type = L19_2
        L19_2 = L15_2.id
        L18_2.id = L19_2
        L18_2.amount = L9_2
        L16_2(L17_2, L18_2)
      end
      L11_2 = 1
      L12_2 = L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L16_2 = A2_2
        L15_2 = A2_2.random
        L17_2 = 1
        L18_2 = L8_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = L5_2[L15_2]
        L17_2 = L5_2[L15_2]
        L17_2 = L17_2.amount
        L17_2 = L17_2 + 1
        L16_2.amount = L17_2
      end
    else
      L10_2 = A0_2
      L9_2 = A0_2.generate_random_elements
      L11_2 = L7_2
      L12_2 = A2_2
      L13_2 = A3_2
      L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L6_2 = L10_2
      L5_2 = L9_2
    end
    if L6_2 then
      A0_2.drop_counter = L6_2
    end
  end
  return L5_2
end

L8_1.generate_festive_items_drop = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = {}
  L6_2 = nil
  L7_2 = A0_2.drop_counter
  if 0 < A3_2 then
    if not A4_2 then
      L8_2 = A0_2.drop_counter
      L8_2 = L8_2 + A3_2
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = L0_1.festive_event_settings
      L10_2 = L10_2.special_drop_count
      L10_2 = L8_2 / L10_2
      L9_2 = L9_2(L10_2)
      L6_2 = L9_2
      L9_2 = L0_1.festive_event_settings
      L9_2 = L9_2.special_drop_count
      L7_2 = L8_2 % L9_2
    else
      L6_2 = A4_2
    end
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = L6_2
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
    if 0 < L6_2 then
      L8_2 = table
      L8_2 = L8_2.sort
      L9_2 = A1_2
      
      function L10_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.count
        L3_3 = A1_3.count
        if L2_3 == L3_3 then
          L2_3 = A0_3.rnd
          L3_3 = A1_3.rnd
          L2_3 = L2_3 < L3_3
          return L2_3
        else
          L2_3 = A0_3.count
          L3_3 = A1_3.count
          L2_3 = L2_3 < L3_3
          return L2_3
        end
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = 1
      L9_2 = L6_2
      L10_2 = 1
      for L11_2 = L8_2, L9_2, L10_2 do
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = {}
        L15_2 = L3_1.reward_type
        L15_2 = L15_2.festive_item
        L14_2.type = L15_2
        L15_2 = A1_2[1]
        L15_2 = L15_2.id
        L14_2.id = L15_2
        L14_2.amount = 1
        L12_2(L13_2, L14_2)
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = A1_2
        L14_2 = 1
        L12_2(L13_2, L14_2)
      end
    end
    L8_2 = A3_2 - L6_2
    L9_2 = 1
    L10_2 = L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = A2_2
      L13_2 = A2_2.random
      L15_2 = 1
      L16_2 = #A1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = {}
      L17_2 = L3_1.reward_type
      L17_2 = L17_2.festive_item
      L16_2.type = L17_2
      L17_2 = A1_2[L13_2]
      L17_2 = L17_2.id
      L16_2.id = L17_2
      L16_2.amount = 1
      L14_2(L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = A1_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = L5_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L8_1.generate_random_elements = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L0_1.festive_event_settings
  L4_2 = L4_2.shop_elements_special_count
  L6_2 = A0_2
  L5_2 = A0_2.get_all_active_elements
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.generate_random_elements
  L8_2 = L5_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = L4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L8_1.generate_shop_elements = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = L0_1.festive_event_settings
  L3_2 = L3_2.festive_elements
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    if A1_2 and A1_2 == L5_2 then
    else
      L7_2 = A0_2
      L6_2 = A0_2.get_element_count
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 == 0 then
        L6_2 = false
        return L6_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L8_1.collection_is_ready = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = L0_1.festive_event_settings
  L3_2 = L3_2.festive_elements
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L6_2 = L6_2.inventory
    L7_2 = L6_2
    L6_2 = L6_2.subtract_festive_item
    L8_2 = L5_2
    L9_2 = 1
    L6_2(L7_2, L8_2, L9_2)
  end
  A0_2.participation_id = A1_2
  L2_2 = A0_2.collections
  L2_2 = L2_2 + 1
  A0_2.collections = L2_2
end

L8_1.complete_collection = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.collections
  L1_2 = 0 < L1_2
  return L1_2
end

L8_1.collections_completed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.min_points
  L2_2 = A0_2.collections
  L1_2 = L1_2 - L2_2
  return L1_2
end

L8_1.calc_participant = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.state
  L4_2 = L3_1.challenge_action_state
  L4_2 = L4_2.finished
  if L3_2 ~= L4_2 then
    L3_2 = false
    L4_2 = "wrong state"
    return L3_2, L4_2
  end
  L3_2 = L2_2.prev_def
  if L3_2 then
    L3_2 = L2_2.prev_def
    L3_2 = L3_2.id
    L4_2 = A0_2.participation_id
    if L3_2 == L4_2 then
      goto lbl_23
    end
  end
  L3_2 = false
  L4_2 = "wrong season"
  do return L3_2, L4_2 end
  ::lbl_23::
  L4_2 = A0_2
  L3_2 = A0_2.calc_participant
  L3_2 = L3_2(L4_2)
  if 0 < L3_2 then
    L4_2 = false
    L5_2 = "low points"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

L8_1.can_take_savings = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.participation_id = 0
end

L8_1.on_take_savings = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.participation_id = 0
end

L8_1.on_guild_leave = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.collections_completed
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_element_count
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 == A2_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L8_1.is_new_collection_element = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.is_new_collection_element
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L4_2 = "red"
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_element_count
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 == A3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.collection_is_ready
    L8_2 = A2_2 or L8_2
    if A3_2 ~= 0 or not A2_2 then
      L8_2 = nil
    end
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L4_2 = "green"
    elseif not L4_2 then
      L4_2 = "blue"
    end
  end
  return L4_2
end

L8_1.get_element_state = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.last_by_gems
  if A1_2 >= L2_2 then
    L3_2 = 0
    return L3_2
  else
    L3_2 = A0_2.buy_by_gems
    return L3_2
  end
end

L8_1.get_gems_buy_count = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_gems_buy_count
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 + 1
  L4_2 = L0_1.festive_shop_gems
  L4_2 = L4_2.by_number
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = L0_1.festive_shop_gems
    L5_2 = L5_2.by_number
    L6_2 = L0_1.festive_shop_gems
    L6_2 = L6_2.by_number_sorted
    L6_2 = #L6_2
    L4_2 = L5_2[L6_2]
  end
  return L4_2
end

L8_1.get_gems_price_def = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_gems_buy_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 + 1
  A0_2.buy_by_gems = L4_2
  L4_2 = A0_2.last_by_gems
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_the_day
  L7_2 = 0
  L8_2 = L9_1
  L8_2 = A2_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L4_2 < L5_2 then
    A0_2.last_by_gems = L5_2
  end
end

L8_1.on_gems_buy = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.video_count
  L3_2 = A0_2
  L2_2 = A0_2.get_def_video_views_count
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L8_1.video_elements_ready = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.min
  L2_2 = A0_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 - L3_2
  L3_2 = 0
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.video_count = L1_2
end

L8_1.substrate_video_views_count = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.video_count
  L2_2 = L2_2 + A1_2
  A0_2.video_count = L2_2
end

L8_1.add_video_views_count = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.video_count
  return L1_2
end

L8_1.get_video_views_count = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.video_ad_count
  return L1_2
end

L8_1.get_def_video_views_count = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_all_elements_count
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.festive_event_settings
  L4_2 = L4_2.card_compensation
  L4_2 = L3_2 * L4_2
  if 0 < L4_2 then
    L5_2 = {}
    L6_2 = L3_1.mail_type
    L6_2 = L6_2.default
    L5_2.type = L6_2
    L6_2 = "action.festive_event_"
    L7_2 = L2_2.reskin
    L8_2 = ".title"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.title = L6_2
    L6_2 = "action.festive_event_complete."
    L7_2 = L2_2.reskin
    L8_2 = ".text"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.text = L6_2
    L5_2.accept_action = "get_mail_reward"
    L6_2 = A1_2.exec_time
    L5_2.created_at = L6_2
    L6_2 = {}
    L7_2 = {}
    L8_2 = L3_1.reward_type
    L8_2 = L8_2.money
    L7_2.type = L8_2
    L7_2.id = 0
    L7_2.amount = L4_2
    L6_2[1] = L7_2
    L5_2.rewards = L6_2
    L6_2 = {}
    L6_2.is_action = "festive_event"
    L7_2 = L2_2.id
    L6_2.season_id = L7_2
    L5_2.text_params = L6_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.add_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L8_1.card_compensation = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_at_time_season
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = pairs
    L6_2 = L4_2.road
    L6_2 = L6_2.list
    L6_2 = L6_2.by_id
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.reward_type
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.skin
      if L10_2 == L11_2 then
        L10_2 = L9_2.reward_id
        if L10_2 == A2_2 then
          L10_2 = "road"
          L11_2 = L4_2.end_at
          return L10_2, L11_2
        end
      end
    end
    if A3_2 then
      L5_2 = L4_2.top_rewards
      L5_2 = L5_2.leagues
      L5_2 = L5_2[A3_2]
      if L5_2 then
        L6_2 = L5_2.places
        if L6_2 then
          L6_2 = ipairs
          L7_2 = L5_2.places
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          for L9_2, L10_2 in L6_2, L7_2, L8_2 do
            L11_2 = ipairs
            L12_2 = L10_2.rewards
            if not L12_2 then
              L12_2 = {}
            end
            L11_2, L12_2, L13_2 = L11_2(L12_2)
            for L14_2, L15_2 in L11_2, L12_2, L13_2 do
              L16_2 = L15_2.type
              L17_2 = L3_1.reward_type
              L17_2 = L17_2.skin
              if L16_2 == L17_2 then
                L16_2 = L15_2.id
                if L16_2 == A2_2 then
                  L16_2 = "top"
                  L17_2 = L4_2.end_at
                  return L16_2, L17_2
                end
              end
            end
          end
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L8_1.is_skin_in_action_available = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.hack_season
  L2_2 = L0_1.festive_event_settings
  L2_2 = L2_2.hack_season_id
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.hack_rewarded = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.festive_event_settings
  L1_2 = L1_2.hack_season_id
  A0_2.hack_season = L1_2
end

L8_1.set_hack_rewarded = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.festive_presale
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_used
  return L3_2(L4_2)
end

L8_1.used_presale = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.festive_presale
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.can_buy
  return L3_2(L4_2)
end

L8_1.can_buy_presale = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.festive_presale
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.can_take_free
  return L3_2(L4_2)
end

L8_1.can_take_free = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L2_2.name = "festive_presale"
  L3_2 = {}
  L3_2.window = "actions"
  L2_2.def = L3_2
  L2_2.active = false
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L5_2 = L2_2.def
  L6_2 = L4_2.level
  L5_2.level = L6_2
  L5_2 = L4_2.id
  L2_2.season_id = L5_2
  L5_2 = L2_2.season_id
  if L5_2 then
    L5_2 = L3_2.need_complete
    if not L5_2 then
      goto lbl_23
    end
  end
  do return L2_2 end
  ::lbl_23::
  L5_2 = A0_2.root
  L5_2 = L5_2.festive_presale
  L6_2 = L4_2.id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_presale_tier
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.festive_event_presale
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L2_2.action_data = L7_2
  L7_2 = L3_2.active
  if not L7_2 then
    L7_2 = L3_2.start_at
    if L7_2 then
      L7_2 = L3_2.need_start
      if not L7_2 then
        goto lbl_43
      end
    end
  end
  do return L2_2 end
  ::lbl_43::
  L7_2 = L3_2.start_at
  if A1_2 > L7_2 then
    return L2_2
  end
  L7_2 = L4_2.presale_timer
  if not L7_2 or L7_2 == 0 then
    return L2_2
  end
  L8_2 = L2_2.action_data
  if not L8_2 then
    return L2_2
  end
  L8_2 = L2_2.def
  L9_2 = L4_2.reskin
  L8_2.reskin = L9_2
  L8_2 = L3_2.start_at
  L8_2 = L8_2 - L7_2
  L2_2.start_at = L8_2
  L9_2 = L3_2.start_at
  L9_2 = L9_2 - 1
  L2_2.end_at = L9_2
  L9_2 = A1_2 >= L8_2
  L2_2.active = L9_2
  L9_2 = L3_2.start_at
  L2_2.event_start_at = L9_2
  return L2_2
end

L8_1.get_presale_info = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_presale_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.season_id
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[festive_event] wrong data"
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.can_buy_presale
  L7_2 = L4_2.season_id
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[festive_event] cant buy presale"
    L5_2(L6_2)
    return
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.festive_presale
  L6_2 = L4_2.season_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_used
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A1_2.ds
    L6_2 = L6_2.inventory
    L7_2 = L6_2
    L6_2 = L6_2.clear_festive_items
    L6_2(L7_2)
    L6_2 = A0_2.root
    L6_2 = L6_2.festive_presale
    L7_2 = L6_2
    L6_2 = L6_2.clear
    L6_2(L7_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.on_presale_purchase
  L6_2(L7_2)
  L6_2 = L4_2.action_data
  if not L6_2 then
    L6_2 = {}
  end
  L6_2 = L6_2.rewards
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[festive_event] no find presale donate pack_def"
    L7_2(L8_2)
    return
  end
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L6_2.by_num_sorted
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L3_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = L12_2.amount
      if 0 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L3_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = L12_2.type
      L14_2 = L3_1.extra_reward_type
      L14_2 = L14_2.festive_item
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.generate_festive_items_drop
        L15_2 = A3_2
        L16_2 = A1_2.rand
        L17_2 = L12_2.amount
        L18_2 = true
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        L7_2 = L13_2
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = L7_2[1]
  if L8_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    A2_2.festive_items = L7_2
  end
end

L8_1.do_presale_purchase = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L3_2 = A0_2.get_presale_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.season_id
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "[festive_event] wrong data"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.can_take_free
  L6_2 = L3_2.season_id
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "[festive_event] cant take_free"
    L4_2(L5_2)
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.festive_presale
  L5_2 = L3_2.season_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.on_take_free
  L5_2(L6_2)
  L5_2 = L3_2.action_data
  if not L5_2 then
    L5_2 = {}
  end
  L5_2 = L5_2.rewards
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "[festive_event] no find presale free pack_def"
    L6_2(L7_2)
  end
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2.by_num_sorted
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L3_1.extra_reward_type
    L13_2 = L13_2.gems
    if L12_2 == L13_2 then
      L12_2 = L11_2.amount
      if 0 < L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = {}
        L15_2 = L3_1.extra_reward_type
        L15_2 = L15_2.gems
        L14_2.type = L15_2
        L15_2 = A1_2.ds
        L15_2 = L15_2.user
        L16_2 = L15_2
        L15_2 = L15_2.get_vip_bonus_gems
        L17_2 = L11_2.amount
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.amount = L15_2
        L12_2(L13_2, L14_2)
    end
    else
      L12_2 = L11_2.type
      L13_2 = L3_1.extra_reward_type
      L13_2 = L13_2.festive_item
      if L12_2 == L13_2 then
        L13_2 = A0_2
        L12_2 = A0_2.generate_festive_items_drop
        L14_2 = A1_2.exec_time
        L15_2 = A1_2.rand
        L16_2 = L11_2.amount
        L17_2 = true
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
        L6_2 = L12_2
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L7_2 = L6_2[1]
  if L7_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
    A2_2.festive_items = L6_2
  end
end

L8_1.take_presale_free_reward = L10_1
return L8_1
