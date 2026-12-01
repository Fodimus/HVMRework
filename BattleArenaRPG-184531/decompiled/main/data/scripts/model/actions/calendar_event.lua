local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "calendar_event"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L5_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L0_1.calendar_event_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_local_time
  L6_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_active_def_at
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  L8_2 = L3_2.level
  if L7_2 < L8_2 then
    L7_2 = {}
    L8_2 = L5_1.name
    L7_2.name = L8_2
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = L3_2
    end
    L7_2.def = L8_2
    L7_2.active = false
    return L7_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_next_start
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.season_id
  if 0 < L8_2 then
    if L6_2 then
      L8_2 = A0_2.season_id
      L9_2 = L6_2.id
      if L8_2 == L9_2 then
        goto lbl_53
      end
    end
    L8_2 = {}
    L9_2 = L5_1.name
    L8_2.name = L9_2
    L9_2 = L6_2 or L9_2
    if not L6_2 then
      L9_2 = L3_2
    end
    L8_2.def = L9_2
    L8_2.active = false
    L8_2.need_complete = true
    L9_2 = L7_2 or L9_2
    if L7_2 then
      L9_2 = L7_2 - L5_2
    end
    L8_2.start_at = L9_2
    return L8_2
  end
  ::lbl_53::
  if L6_2 then
    L8_2 = {}
    L9_2 = L5_1.name
    L8_2.name = L9_2
    L8_2.def = L6_2
    L9_2 = L6_2.start_at
    L9_2 = L9_2 - L5_2
    L8_2.start_at = L9_2
    L9_2 = L6_2.start_at
    L10_2 = L6_2.length
    L9_2 = L9_2 + L10_2
    L9_2 = L9_2 - L5_2
    L8_2.end_at = L9_2
    L9_2 = A0_2.season_id
    L10_2 = L6_2.id
    L9_2 = L9_2 == L10_2
    L8_2.active = L9_2
    L9_2 = A0_2.season_id
    L10_2 = L6_2.id
    L9_2 = L9_2 ~= L10_2
    L8_2.need_start = L9_2
    return L8_2
  end
  if L3_2 then
    L8_2 = {}
    L9_2 = L5_1.name
    L8_2.name = L9_2
    L8_2.def = L3_2
    L9_2 = L3_2.start_at
    L9_2 = L9_2 - L5_2
    L8_2.start_at = L9_2
    L8_2.active = false
    return L8_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.calendar_event_seasons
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

L5_1.get_active_def_at = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.calendar_event_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.calendar_event_seasons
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

L5_1.get_next_start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = "no need start calendar_event"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  A0_2.reward_progress = 0
  L4_2 = A1_2.ds
  L4_2 = L4_2.calendar_event_rewards
  L5_2 = L4_2
  L4_2 = L4_2.on_season_start
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
  L5_2 = "no need complete calendar_event"
  L4_2(L5_2)
  ::lbl_13::
  A0_2.season_id = 0
end

L5_1.complete = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.get_begin_of_local_day
    L6_2 = nil
    L7_2 = L3_2.start_at
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L4_2 = A2_2 - L4_2
    if 0 < L4_2 then
      L5_2 = math
      L5_2 = L5_2.ceil
      L6_2 = L4_2 / 86400
      return L5_2(L6_2)
    end
  end
  L4_2 = 0
  return L4_2
end

L5_1.get_reward_num = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.road
    L3_2 = L3_2.list
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L5_1.get_rewards = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2.model
  L4_2 = L4_2.calendar_event_rewards
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.taken_multiplicator
  L5_2 = L5_2 ~= 0
  return L5_2
end

L5_1.is_reward_taken = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_reward_taken
      L10_2 = A1_2
      L11_2 = L7_2.id
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L9_2 = A0_2
        L8_2 = A0_2.get_progress
        L10_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L7_2.id
        if L8_2 >= L9_2 then
          L9_2 = true
          return L9_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.has_avail_reward = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.last_reward_time
  L4_2 = A1_2
  L3_2 = A1_2.get_begin_of_local_day
  L5_2 = nil
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_begin_of_local_day
  L6_2 = nil
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2 < L4_2
  return L5_2
end

L5_1.can_today_take_reward = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.reward_progress
  L4_2 = A0_2
  L3_2 = A0_2.can_today_take_reward
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L2_2 = L2_2 + 1
  end
  return L2_2
end

L5_1.get_progress = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L5_2 = A0_2.is_reward_taken
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "reward already taken"
    L5_2(L6_2)
  end
  L5_2 = {}
  A2_2.rewards = L5_2
  L5_2 = {}
  A2_2.chests_rewards = L5_2
  L5_2 = {}
  A2_2.chests = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L5_2.by_id
    L6_2 = L6_2[A3_2]
    if L6_2 then
      L6_2 = L5_2.by_id
      L6_2 = L6_2[A3_2]
      L8_2 = A0_2
      L7_2 = A0_2.can_today_take_reward
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = A0_2
      L8_2 = A0_2.get_progress
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      if A3_2 <= L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.get_modificator
        L11_2 = A1_2.exec_time
        L9_2 = L9_2(L10_2, L11_2)
        L11_2 = A0_2
        L10_2 = A0_2.take_one_reward
        L12_2 = A1_2
        L13_2 = A2_2
        L14_2 = L6_2
        L15_2 = L9_2
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L10_2 = A1_2.ds
        L10_2 = L10_2.calendar_event_rewards
        L12_2 = L10_2
        L11_2 = L10_2.update_state
        L13_2 = A3_2
        L14_2 = L9_2
        L11_2(L12_2, L13_2, L14_2)
        if L7_2 then
          A0_2.reward_progress = L8_2
        end
        L11_2 = A1_2.exec_time
        A0_2.last_reward_time = L11_2
        L11_2 = ipairs
        L12_2 = A2_2.chests_rewards
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = A2_2.rewards
          L18_2 = L15_2
          L16_2(L17_2, L18_2)
        end
        L11_2 = ipairs
        L12_2 = A2_2.rewards
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L17_2 = A2_2
          L16_2 = A2_2.add_item
          L18_2 = A1_2
          L19_2 = L15_2
          L20_2 = {}
          L16_2(L17_2, L18_2, L19_2, L20_2)
        end
      else
        L9_2 = A2_2.throw
        L10_2 = "reward not avail"
        L9_2(L10_2)
      end
    end
  end
end

L5_1.take_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A4_2 or nil
  if not A4_2 then
    L5_2 = 1
  end
  L6_2 = A3_2.reward_type
  L7_2 = L3_1.extra_reward_type
  L7_2 = L7_2.legend_soul_stone_rnd
  if L6_2 == L7_2 then
    L6_2 = A3_2.reward_variants
    if not L6_2 then
      L6_2 = 1
    end
    L7_2 = {}
    L7_2.variants = L6_2
    L8_2 = A3_2.reward_amount
    L8_2 = L8_2 / L6_2
    L8_2 = L8_2 * L5_2
    L7_2.amount = L8_2
    L8_2 = L4_1.drop_legend_soul_stone_rnd
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A2_2.chests_rewards
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.chests
    L12_2 = {}
    L12_2.type = "legend"
    L12_2.level = L9_2
    L12_2.mechanics = "calendar_event"
    L12_2.rewards = L8_2
    L10_2(L11_2, L12_2)
  else
    L6_2 = A3_2.reward_type
    L7_2 = L3_1.extra_reward_type
    L7_2 = L7_2.soul_stone_rnd
    if L6_2 == L7_2 then
      L6_2 = A3_2.reward_variants
      if not L6_2 then
        L6_2 = 1
      end
      L7_2 = {}
      L7_2.variants = L6_2
      L8_2 = A3_2.reward_amount
      L8_2 = L8_2 / L6_2
      L8_2 = L8_2 * L5_2
      L7_2.amount = L8_2
      L8_2 = L4_1.drop_soul_stone_rnd
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = A2_2.chests_rewards
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.chests
      L12_2 = {}
      L12_2.type = "heroes"
      L12_2.level = L9_2
      L12_2.mechanics = "calendar_event"
      L12_2.rewards = L8_2
      L10_2(L11_2, L12_2)
    else
      L6_2 = A3_2.reward_type
      L7_2 = L3_1.extra_reward_type
      L7_2 = L7_2.titan_soul_stone_rnd
      if L6_2 == L7_2 then
        L6_2 = A3_2.reward_variants
        if not L6_2 then
          L6_2 = 1
        end
        L7_2 = {}
        L7_2.variants = L6_2
        L8_2 = A3_2.reward_amount
        L8_2 = L8_2 / L6_2
        L8_2 = L8_2 * L5_2
        L7_2.amount = L8_2
        L8_2 = L4_1.drop_titan_soul_stone_rnd
        L9_2 = A1_2
        L10_2 = L7_2
        L11_2 = A2_2.chests_rewards
        L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A2_2.chests
        L12_2 = {}
        L12_2.type = "heroes"
        L12_2.level = L9_2
        L12_2.mechanics = "calendar_event"
        L12_2.rewards = L8_2
        L10_2(L11_2, L12_2)
      else
        L6_2 = A3_2.reward_type
        L7_2 = L3_1.extra_reward_type
        L7_2 = L7_2.legend_titan_soul_stone_rnd
        if L6_2 == L7_2 then
          L6_2 = A3_2.reward_variants
          if not L6_2 then
            L6_2 = 1
          end
          L7_2 = {}
          L7_2.variants = L6_2
          L8_2 = A3_2.reward_amount
          L8_2 = L8_2 / L6_2
          L8_2 = L8_2 * L5_2
          L7_2.amount = L8_2
          L8_2 = L4_1.drop_legend_titan_soul_stone_rnd
          L9_2 = A1_2
          L10_2 = L7_2
          L11_2 = A2_2.chests_rewards
          L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A2_2.chests
          L12_2 = {}
          L12_2.type = "legend"
          L12_2.level = L9_2
          L12_2.mechanics = "calendar_event"
          L12_2.rewards = L8_2
          L10_2(L11_2, L12_2)
        else
          L6_2 = A3_2.reward_type
          L7_2 = L3_1.extra_reward_type
          L7_2 = L7_2.pet_soul_stone_rnd
          if L6_2 == L7_2 then
            L6_2 = A3_2.reward_variants
            if not L6_2 then
              L6_2 = 1
            end
            L7_2 = {}
            L7_2.variants = L6_2
            L8_2 = A3_2.reward_amount
            L8_2 = L8_2 / L6_2
            L8_2 = L8_2 * L5_2
            L7_2.amount = L8_2
            L8_2 = L4_1.drop_pet_soul_stone_rnd
            L9_2 = A1_2
            L10_2 = L7_2
            L11_2 = A2_2.chests_rewards
            L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A2_2.chests
            L12_2 = {}
            L12_2.type = "pets"
            L12_2.level = L9_2
            L12_2.mechanics = "calendar_event"
            L12_2.rewards = L8_2
            L10_2(L11_2, L12_2)
          else
            L6_2 = table
            L6_2 = L6_2.insert
            L7_2 = A2_2.rewards
            L8_2 = {}
            L9_2 = A3_2.reward_type
            L8_2.type = L9_2
            L9_2 = A3_2.reward_id
            L8_2.id = L9_2
            L9_2 = A3_2.reward_amount
            L9_2 = L9_2 * L5_2
            L8_2.amount = L9_2
            L9_2 = A3_2.reward_tag
            L8_2.tag = L9_2
            L6_2(L7_2, L8_2)
          end
        end
      end
    end
  end
end

L5_1.take_one_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[calendar_event] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_to_buy
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.donate_id
  L7_2 = A2_2.args
  L7_2 = L7_2.product_id
  if L6_2 ~= L7_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[calendar_event] wrong product_id, actual "
    L8_2 = L5_2.donate_id
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.collect_bank_rewards
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.add_days
  L8_2 = A1_2
  L9_2 = L5_2.days
  L6_2(L7_2, L8_2, L9_2)
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_progress
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.can_today_take_reward
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.exec_time
  if L4_2 then
    L3_2 = L3_2 - 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_info
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.active
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_reward_num
    L9_2 = A1_2
    L10_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = A2_2
    L10_2 = L7_2 - L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L3_2 + L8_2
    A0_2.reward_progress = L8_2
  end
end

L5_1.add_days = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L0_1.calendar_event_pass
    L4_2 = L4_2.by_donate_id
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = {}
    end
    return L4_2
  end
  L4_2 = {}
  return L4_2
end

L5_1.get_pass_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = ipairs
    L5_2 = L0_1.calendar_event_pass
    L5_2 = L5_2.by_donate_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L9_2 = L9_2.donate
      L10_2 = L8_2.donate_id
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.last_purchased_at
      if not (0 < L9_2) then
        break
      end
      L10_2 = L2_2.start_at
      if L9_2 > L10_2 then
        L3_2 = L8_2
      else
        break
      end
    end
  end
  return L3_2
end

L5_1.get_pass = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = ipairs
    L4_2 = L0_1.calendar_event_pass
    L4_2 = L4_2.by_donate_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.root
      L8_2 = L8_2.donate
      L9_2 = L7_2.donate_id
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.last_purchased_at
      if 0 < L8_2 then
        L9_2 = L2_2.start_at
        if L8_2 > L9_2 then
      end
      else
        L9_2 = false
        return L9_2
      end
    end
  end
  L3_2 = true
  return L3_2
end

L5_1.has_all_passes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = ipairs
    L4_2 = L0_1.calendar_event_pass
    L4_2 = L4_2.by_donate_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.root
      L8_2 = L8_2.donate
      L9_2 = L7_2.donate_id
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.last_purchased_at
      L9_2 = L2_2.start_at
      if L8_2 < L9_2 then
        return L7_2
      end
    end
  end
end

L5_1.get_pass_to_buy = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L2_2.multiplicator
    return L3_2
  end
end

L5_1.get_modificator = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.calendar_event_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_last_active_def = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_pass_to_buy
    L6_2 = A1_2.exec_time
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = ipairs
    L6_2 = L3_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A1_2.ds
      L10_2 = L10_2.calendar_event_rewards
      L11_2 = L10_2
      L10_2 = L10_2.get
      L12_2 = L9_2.id
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2.taken_multiplicator
      if L11_2 ~= 0 then
        L11_2 = L10_2.taken_multiplicator
        L12_2 = L4_2.multiplicator
        if L11_2 ~= L12_2 then
          L11_2 = L4_2.multiplicator
          L13_2 = A0_2
          L12_2 = A0_2.take_one_reward
          L14_2 = A1_2
          L15_2 = A2_2
          L16_2 = L9_2
          L17_2 = L11_2
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
          L12_2 = L4_2.multiplicator
          L10_2.taken_multiplicator = L12_2
        end
      end
    end
  end
  L4_2 = ipairs
  L5_2 = A2_2.chests_rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.in_chest = true
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L5_1.collect_bank_rewards = L6_1
return L5_1
