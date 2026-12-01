local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.action_take_reward_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L4_1.name = "depths_chaos_event"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.depths_chaos
    L3_2 = L2_2
    L2_2 = L2_2.get_last_active_def
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
  end
  L2_2 = A1_2 or L2_2
  if A1_2 then
    L2_2 = A1_2.event_type
  end
  if not L2_2 or L2_2 == "" then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L1_1.depths_chaos_events
  L3_2 = L3_2.by_name
  L3_2 = L3_2[L2_2]
  return L3_2
end

L4_1.get_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.check_level
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
    L3_2 = A0_2.name
    L2_2.name = L3_2
    L2_2.active = false
    L3_2 = L2_1.challenge_action_state
    L3_2 = L3_2.disabled
    L2_2.state = L3_2
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current_season
  if not L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.depths_chaos
    L4_2 = L3_2
    L3_2 = L3_2.get_last_active_def
    L3_2 = L3_2(L4_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = L2_1.challenge_action_state
  L7_2 = L7_2.disabled
  L8_2 = L1_1.depths_chaos_seasons
  L8_2 = L8_2.by_id_sorted
  L8_2 = #L8_2
  L9_2 = 1
  L10_2 = -1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L1_1.depths_chaos_seasons
    L12_2 = L12_2.by_id_sorted
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.to
    if A1_2 >= L13_2 then
      L14_2 = A0_2
      L13_2 = A0_2.get_def
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = L12_2.to
        L14_2 = L1_1.depths_chaos_event_settings
        L14_2 = L14_2.collect_reward_state
        L6_2 = L13_2 + L14_2
        if A1_2 <= L6_2 then
          L5_2 = L12_2
          L13_2 = L2_1.challenge_action_state
          L7_2 = L13_2.finished
        end
        break
      end
    end
  end
  L8_2 = L2_2.active
  L8_2 = L8_2 and L4_2 ~= nil
  L9_2 = L1_1
  L10_2 = L9_2
  L9_2 = L9_2.get_event_season
  L11_2 = A1_2
  L12_2 = "depths_chaos"
  L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
  if L10_2 then
    L12_2 = A0_2
    L11_2 = A0_2.get_def
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L2_1.challenge_action_state
      L7_2 = L11_2.active
      L5_2 = nil
      L6_2 = nil
    end
  end
  L11_2 = {}
  L12_2 = A0_2.name
  L11_2.name = L12_2
  L11_2.def = L4_2
  L11_2.current_season = L3_2
  L11_2.active = L8_2
  L11_2.state = L7_2
  if L4_2 then
    L12_2 = L3_2.from
    if L12_2 then
      goto lbl_98
    end
  end
  L12_2 = nil
  ::lbl_98::
  L11_2.start_at = L12_2
  if L4_2 then
    L12_2 = L3_2.to
    if L12_2 then
      goto lbl_105
    end
  end
  L12_2 = nil
  ::lbl_105::
  L11_2.end_at = L12_2
  L11_2.prev_def = L5_2
  L11_2.collect_reward_end = L6_2
  return L11_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.active
  return L2_2
end

L4_1.is_active = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.depths_chaos
  L2_2 = L1_2
  L1_2 = L1_2.get_last_active_def
  return L1_2(L2_2)
end

L4_1.get_last_active_def = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.state
    L4_2 = L3_2
    L3_2 = L3_2.clear
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.depths_chaos_souls
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.spend_depths_chaos_souls
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.on_season_start = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.collect_road_rewards
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.depths_chaos_souls
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.spend_depths_chaos_souls
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.on_season_complete = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L3_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.active
  if L4_2 then
    L4_2 = L3_2.ds
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.add_depths_chaos_souls
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A2_2.depths_chaos_souls
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L4_2 + A1_2
    A2_2.depths_chaos_souls = L4_2
  end
end

L4_1.add_souls = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.depths_chaos_souls
  return L1_2
end

L4_1.get_souls = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.depths_chaos_event_settings
  L2_2 = L2_2.attack_price
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = A1_2 or L3_2
    if not A1_2 then
      L3_2 = 1
    end
    L3_2 = L2_2 * L3_2
  end
  return L3_2
end

L4_1.get_attack_price = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "depths_chaos event is not active"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_last_active_def
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_join_time
  L6_2 = L4_2.from
  if L5_2 > L6_2 then
    L5_2 = A2_2.throw
    L6_2 = "late_join"
    L5_2(L6_2)
  end
  if A3_2 then
    L5_2 = L1_1.depths_chaos_event_settings
    L5_2 = L5_2.multi_attack_count
    if L5_2 then
      goto lbl_28
    end
  end
  L5_2 = 1
  ::lbl_28::
  L7_2 = A0_2
  L6_2 = A0_2.get_attack_price
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "depths_chaos event attack price is not configured"
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_souls
  L7_2 = L7_2(L8_2)
  if L6_2 > L7_2 then
    L7_2 = A2_2.throw
    L8_2 = "not enough souls"
    L7_2(L8_2)
  end
  L7_2 = L1_1.depths_chaos_event_settings
  L7_2 = L7_2.damage_per_attack
  L7_2 = L7_2 * L5_2
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.spend_depths_chaos_souls
  L10_2 = L6_2
  L11_2 = A2_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L4_2.id
  L9_2 = A0_2.state
  L10_2 = A0_2.state
  L10_2 = L10_2.damage
  L10_2 = L10_2 + L7_2
  L9_2.damage = L10_2
  L9_2 = A0_2.state
  L9_2.participation_id = L8_2
  A2_2.depths_chaos_event_damage = L7_2
  A2_2.depths_chaos_souls_spent = L6_2
  A2_2.season_id = L8_2
end

L4_1.attack = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.road
    if L2_2 then
      L2_2 = L1_2.road
      L2_2 = L2_2.list
    end
  end
  return L2_2
end

L4_1.get_rewards = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  if L2_2 then
    L4_2 = L2_2.by_id_sorted
    if L4_2 then
      goto lbl_11
    end
  end
  L4_2 = {}
  ::lbl_11::
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.is_reward_taken
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = A0_2.state
      L8_2 = L8_2.damage
      L9_2 = L7_2.progress_target
      if L8_2 >= L9_2 then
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

L4_1.get_unclaimed_road_rewards = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L3_2 = A0_2.get_unclaimed_road_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = {}
  L5_2 = A2_2.rewards
  L4_2.rewards = L5_2
  L5_2 = A2_2.chests
  L4_2.chests = L5_2
  L5_2 = A2_2.chests_rewards
  L4_2.chests_rewards = L5_2
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.take_reward_from_list
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = L3_2
  L10_2 = A0_2.name
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.state
    L10_2 = L10_2.rewards
    L11_2 = A0_2.state
    if L10_2 == 0 then
      L12_2 = tostring
      L13_2 = L9_2.id
      L12_2 = L12_2(L13_2)
      if L12_2 then
        goto lbl_41
      end
    end
    L12_2 = tostring
    L13_2 = L10_2
    L12_2 = L12_2(L13_2)
    L13_2 = ";"
    L14_2 = L9_2.id
    L12_2 = L12_2 .. L13_2 .. L14_2
    ::lbl_41::
    L11_2.rewards = L12_2
  end
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A2_2[L8_2]
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
end

L4_1.collect_road_rewards = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.state
  L4_2 = L2_1.challenge_action_state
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
    L4_2 = A0_2.state
    L4_2 = L4_2.participation_id
    if L3_2 == L4_2 then
      goto lbl_24
    end
  end
  L3_2 = false
  L4_2 = "wrong season"
  do return L3_2, L4_2 end
  ::lbl_24::
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.guild_join_time
  L4_2 = L2_2.prev_def
  L4_2 = L4_2.from
  if L3_2 > L4_2 then
    L3_2 = false
    L4_2 = "late_join"
    return L3_2, L4_2
  end
  L3_2 = A0_2.state
  L3_2 = L3_2.damage
  L4_2 = L1_1.depths_chaos_event_settings
  L4_2 = L4_2.min_damage
  if L3_2 < L4_2 then
    L3_2 = false
    L4_2 = "low damage"
    return L3_2, L4_2
  end
  L3_2 = true
  return L3_2
end

L4_1.can_take_savings = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.participation_id = 0
end

L4_1.on_take_savings = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.participation_id = 0
end

L4_1.on_guild_leave = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.state
  L4_2 = L4_2.rewards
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

L4_1.is_reward_taken = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "depths_chaos event is not active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
  end
  if not L4_2 then
    L5_2 = false
    L6_2 = "reward not found"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_reward_taken
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = false
    L6_2 = "reward already taken"
    return L5_2, L6_2
  end
  L5_2 = A0_2.state
  L5_2 = L5_2.damage
  L6_2 = L4_2.progress_target
  if L5_2 < L6_2 then
    L5_2 = false
    L6_2 = "not enough damage"
    return L5_2, L6_2
  end
  L5_2 = true
  return L5_2
end

L4_1.is_reward_available = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.is_reward_available
  L6_2 = A3_2
  L7_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L6_2 = A2_2.throw
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_rewards
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A3_2]
  L7_2 = L3_1
  L8_2 = L7_2
  L7_2 = L7_2.take_reward_from_list
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = {}
  L12_2 = L6_2
  L11_2[1] = L12_2
  L12_2 = A0_2.name
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A0_2.state
  L7_2 = L7_2.rewards
  L8_2 = A0_2.state
  if L7_2 == 0 then
    L9_2 = tostring
    L10_2 = A3_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      goto lbl_39
    end
  end
  L9_2 = tostring
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  L10_2 = ";"
  L11_2 = A3_2
  L9_2 = L9_2 .. L10_2 .. L11_2
  ::lbl_39::
  L8_2.rewards = L9_2
end

L4_1.take_reward = L5_1
return L4_1
